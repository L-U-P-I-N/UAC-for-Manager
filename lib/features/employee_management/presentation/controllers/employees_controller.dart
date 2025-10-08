import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:united_accredited_company_manager_app/core/services/controller/user_controller.dart';
// import 'package:united_accredited_company_manager_app/core/services/controller/user_controller.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/domain/entities/employee_entity.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/domain/repositories/employee_repository.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/repositories/employee-supabase-repository.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/domain/enums/employee_role.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class EmployeesController extends GetxController {
  late EmployeeRepository _repository;
  final RxList<EmployeeEntity> _allEmployees = <EmployeeEntity>[].obs;
  final RxList<EmployeeEntity> driversList = <EmployeeEntity>[].obs;
  final RxList<EmployeeEntity> supervisorsList = <EmployeeEntity>[].obs;
  final RxList<EmployeeEntity> filteredEmployees = <EmployeeEntity>[].obs;
  
  final RxBool isLoading = false.obs;
  final RxBool isSearching = false.obs;
  final RxString searchQuery = ''.obs;
  final Rx<EmployeeRole?> selectedRole = Rx<EmployeeRole?>(null);
  final searchController = TextEditingController();
  final SupabaseClient _supabase = Supabase.instance.client;

  // Getters for cleaner access
  List<EmployeeEntity> get allEmployees => _allEmployees;
  bool get hasActiveFilters => searchQuery.value.isNotEmpty || selectedRole.value != null;

@override
void onInit() async {
  super.onInit();
  _repository = EmployeeSupabaseRepository();
  _setupSearchDebounce();
  await loadEmployees();
  loadDrivers();
  loadSupervisors();
}

void _setupSearchDebounce() {
  debounce(
    searchQuery,
    (_) => _applyFilters(),
    time: Duration(milliseconds: 500),
  );
}

  Future<void> loadEmployees() async {
    try {
      isLoading.value = true;
      final employees = await _repository.getAllEmployees();
      _allEmployees.assignAll(employees);
      _applyFilters();
    } catch (e) {
      print('فشل في تحميل الموظفين: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadDrivers() async {
    try {
      isLoading.value = true;
      final drivers = await _repository.getDrivers();
      driversList.assignAll(drivers);
    } catch (e) {
      print('فشل في تحميل السائقين: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadSupervisors() async {
    try {
      isLoading.value = true;
      final supervisors = await _repository.getSupervisors();
      supervisorsList.assignAll(supervisors);
    } catch (e) {
      print('فشل في تحميل المشرفين: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<List<Map<String, dynamic>>> getAvailableSupervisors() async {
    try {
      final response = await _supabase
          .from('supervisors')
          .select('''
            id, 
            user_id,
            users:user_id(id, full_name, email)
          ''');

      return response.map((sup) {
        final user = sup['users'] as Map<String, dynamic>? ?? {};
        return {
          'id': sup['id'] as int,
          'userId': sup['user_id'] as int,
          'fullName': user['full_name'] as String? ?? 'مشرف بدون اسم',
          'email': user['email'] as String? ?? '',
        };
      }).toList();
    } catch (e) {
      print('Error getting supervisors: $e');
      return [];
    }
  }

  Future<bool> updateEmployee(EmployeeEntity employee) async {
  try {
    isLoading.value = true;

    final client = Supabase.instance.client;

    // 1. نجيب الدور السابق من جدول users
    final previous = await client
        .from('users')
        .select('role_id')
        .eq('id', employee.id!)
        .single();

    final previousRoleId = previous['role_id'].toString();
    final newRoleId = employee.roleId;

    // 2. لو الدور تغيّر
    if (previousRoleId != newRoleId) {
      // حذف من جدول الدور السابق
      if (previousRoleId == '3') {
        await client.from('drivers').delete().eq('user_id', int.parse(employee.id!));
      } else if (previousRoleId == '2') {
        await client.from('supervisors').delete().eq('user_id', int.parse(employee.id!));
      }

      // إضافة إلى جدول الدور الجديد
      if (newRoleId == '3') {
        // لازم رقم الرخصة
        if (employee.licenseNumber == null || employee.licenseNumber!.isEmpty) {
          throw 'رقم الرخصة مطلوب للسائق';
        }

        await client.from('drivers').insert({
          'user_id': int.parse(employee.id!),
          'licenseNumber': employee.licenseNumber,
          'nationality': employee.nationality ?? '',
          'supervisor_id': employee.supervisorId,
          'status': employee.status ?? 'نشط',
        });
      } else if (newRoleId == '2') {
        final userController = Get.find<UserController>();
        await client.from('supervisors').insert({
          'user_id': int.parse(employee.id!),
          'manager_id': userController.user.value!.id,
          'departement': '',
          'status': employee.status ?? 'نشط',
        });
      }
    }

    // 3. تحديث بيانات المستخدم في جدول users
    final success = await _repository.updateEmployee(employee);

    if (success) {
      await loadEmployees();
      if (newRoleId == '3') {
        await loadDrivers();
      } else if (newRoleId == '2') {
        await loadSupervisors();
      }
      return true;
    }

    return false;
  } catch (e) {
    print('خطأ في تحديث الموظف: $e');
    return false;
  } finally {
    isLoading.value = false;
  }
}



  Future<void> addEmployeeWithAuth({
    required String fullName,
    required int roleId,
    required String email,
    required String password,
    required String phone,
    String? licenseNumber,
    int? supervisorId,
    String? nationality,
  }) async {
    try {
      final existingUser = await _supabase
          .from('users')
          .select()
          .eq('email', email)
          .maybeSingle();
      
      if (existingUser != null) {
        throw 'البريد الإلكتروني مسجل مسبقاً';
      }

      final authResponse = await _supabase.auth.signUp(
        email: email,
        password: password,
      );

      if (authResponse.user == null) {
        throw 'فشل في إنشاء حساب المصادقة';
      }

      final nextId = await getNextEmployeeId();

      final employee = EmployeeEntity(
        id: nextId,
        fullName: fullName,
        roleId: roleId.toString(),
        authUserId: authResponse.user!.id,
        email: email,
        phone: phone,
      );

      await _repository.addEmployee(employee);
      
      if (roleId == 3) {
        if (licenseNumber == null || licenseNumber.isEmpty) {
          throw 'يجب إدخال رقم الرخصة';
        }
        
        await _supabase.from('drivers').insert({
          'user_id': int.parse(employee.id ?? '0'),
          'licenseNumber': licenseNumber,
          'nationality': nationality ?? '',
          'supervisor_id': supervisorId,
        });
      }

      // تحديث القوائم بعد الإضافة
      await loadEmployees();
      if (roleId == 3) {
        await loadDrivers();
      } else if (roleId == 2) {
        await loadSupervisors();
      }
    } catch (e) {
      print(e.toString());
      rethrow;
    }
  }


  Future<String> getNextEmployeeId() async {
    return await _repository.getNextEmployeeId();
  }


  Future<bool> deleteEmployee(String id) async {
    try {
      isLoading.value = true;
      final success = await _repository.deleteEmployee(id);
      if (success) {
        await loadEmployees();
        await loadDrivers();
        await loadSupervisors();
        return true;
      }
      return false;
    } catch (e) {
      print('فشل في حذف الموظف: $e');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Search employees by name with debouncing
  void searchEmployees(String query) {
    searchQuery.value = query;
    // The debounce is handled in _setupSearchDebounce()
  }

  /// Filter employees by role
  void filterByRole(EmployeeRole? role) {
    selectedRole.value = role;
    _applyFilters();
  }

  /// Clear all filters and search
  void clearFilters() {
    searchQuery.value = '';
    selectedRole.value = null;
    searchController.clear();
    _applyFilters();
  }

  /// Apply search and filter criteria to employee list
  void _applyFilters() {
    try {
      List<EmployeeEntity> filtered = List.from(_allEmployees);

      // Apply search filter (case-insensitive)
      if (searchQuery.value.isNotEmpty) {
        final query = searchQuery.value.toLowerCase().trim();
        filtered = filtered.where((employee) {
          return employee.fullName.toLowerCase().contains(query) ||
                 employee.email.toLowerCase().contains(query) ||
                 employee.phone.contains(query) ||
                 (employee.roleName?.toLowerCase().contains(query) ?? false);
        }).toList();
      }

      // Apply role filter
      if (selectedRole.value != null) {
        final roleId = selectedRole.value == EmployeeRole.driver ? '3' : '2';
        filtered = filtered.where((employee) => 
            employee.roleId == roleId).toList();
      }

      filteredEmployees.assignAll(filtered);
    } catch (e) {
      print('Error applying filters: $e');
    }
  }

  /// Refresh employees list (for pull-to-refresh)
  Future<void> refreshEmployees() async {
    await loadEmployees();
  }

  EmployeeEntity? getEmployeeById(String id) {
    try {
      return _allEmployees.firstWhere((employee) => employee.id == id);
    } catch (e) {
      print(e.toString());
      return null;
    }
  }


  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}


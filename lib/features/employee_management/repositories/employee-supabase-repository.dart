import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/domain/entities/employee_entity.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/domain/enums/employee_role.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/domain/repositories/employee_repository.dart';

class EmployeeSupabaseRepository implements EmployeeRepository {
  final SupabaseClient _supabase = Supabase.instance.client;

 @override
Future<List<EmployeeEntity>> getAllEmployees() async {
  try {
    final response = await _supabase
    .from('users')
    .select('''
      id, 
      full_name, 
      role_id, 
      auth_user_id, 
      email, 
      phone, 
      roles ( name ),
      supervisors ( status ),
      drivers ( status )
    ''')
    .eq('is_active', true)
    .neq('role_id', 1);

    // تحويل الاستجابة إلى List<Map<String, dynamic>> بشكل صحيح
    final List<Map<String, dynamic>> employeesList = (response as List).cast<Map<String, dynamic>>();
    
    return employeesList.map((e) {
      // تحديد الحالة بناءً على دور الموظف
      String status = 'نشط'; // القيمة الافتراضية
      
      if (e['role_id']?.toString() == '2') { // مشرف
        final supervisors = e['supervisors'] as List?;
        if (supervisors != null && supervisors.isNotEmpty) {
          status = (supervisors.first as Map<String, dynamic>)['status']?.toString() ?? 'نشط';
        }
      } else if (e['role_id']?.toString() == '3') { // سائق
        final drivers = e['drivers'] as List?;
        if (drivers != null && drivers.isNotEmpty) {
          status = (drivers.first as Map<String, dynamic>)['status']?.toString() ?? 'نشط';
        }
      }
      
      final roleData = e['roles'] as Map<String, dynamic>?;
      
      return EmployeeEntity(
        id: e['id']?.toString() ?? '',
        fullName: e['full_name']?.toString() ?? '',
        roleId: e['role_id']?.toString() ?? '',
        authUserId: e['auth_user_id']?.toString() ?? '',
        email: e['email']?.toString() ?? '',
        phone: e['phone']?.toString() ?? '',
        roleName: roleData?['name']?.toString() ?? 'غير محدد',
        status: status,
      );
    }).toList();
  } catch (e) {
    print('Error getting all employees: $e');
    return [];
  }
}

@override
Future<List<EmployeeEntity>> getDrivers() async {
  try {
    final response = await _supabase
        .from('users')
        .select('''
          id, 
          full_name, 
          role_id, 
          auth_user_id, 
          email, 
          phone, 
          roles ( name ),
          drivers ( status, licenseNumber, nationality, supervisor_id )
        ''')
        .eq('role_id', '3');

    final List<Map<String, dynamic>> driversList = (response as List).cast<Map<String, dynamic>>();

    return driversList.map((e) {
      final driversData = e['drivers'] as List?;
      final driverInfo = driversData != null && driversData.isNotEmpty 
          ? driversData.first as Map<String, dynamic> 
          : null;

      final roleData = e['roles'] as Map<String, dynamic>?;

      return EmployeeEntity(
        id: e['id']?.toString() ?? '',
        fullName: e['full_name']?.toString() ?? '',
        roleId: e['role_id']?.toString() ?? '',
        authUserId: e['auth_user_id']?.toString() ?? '',
        email: e['email']?.toString() ?? '',
        phone: e['phone']?.toString() ?? '',
        roleName: roleData?['name']?.toString() ?? 'غير محدد',
        status: driverInfo?['status']?.toString() ?? 'نشط',
        licenseNumber: driverInfo?['licenseNumber']?.toString(),
        nationality: driverInfo?['nationality']?.toString(),
        supervisorId: driverInfo?['supervisor_id'] as int?,
      );
    }).toList();
  } catch (e) {
    print('Error getting drivers: $e');
    return [];
  }
}

@override
Future<List<EmployeeEntity>> getSupervisors() async {
  try {
    final response = await _supabase
        .from('users')
        .select('''
          id, 
          full_name, 
          role_id, 
          auth_user_id, 
          email, 
          phone, 
          roles ( name ),
          supervisors ( status )
        ''')
        .eq('role_id', '2');

    final List<Map<String, dynamic>> supervisorsList = (response as List).cast<Map<String, dynamic>>();

    return supervisorsList.map((e) {
      final supervisorsData = e['supervisors'] as List?;
      final supervisorInfo = supervisorsData != null && supervisorsData.isNotEmpty 
          ? supervisorsData.first as Map<String, dynamic> 
          : null;

      final roleData = e['roles'] as Map<String, dynamic>?;

      return EmployeeEntity(
        id: e['id']?.toString() ?? '',
        fullName: e['full_name']?.toString() ?? '',
        roleId: e['role_id']?.toString() ?? '',
        authUserId: e['auth_user_id']?.toString() ?? '',
        email: e['email']?.toString() ?? '',
        phone: e['phone']?.toString() ?? '',
        roleName: roleData?['name']?.toString() ?? 'غير محدد',
        status: supervisorInfo?['status']?.toString() ?? 'نشط',
      );
    }).toList();
  } catch (e) {
    print('Error getting supervisors: $e');
    return [];
  }
}

@override
Future<EmployeeEntity?> getEmployeeById(String id) async {
  try {
    final response = await _supabase
        .from('users')
        .select('''
          id, 
          full_name, 
          role_id, 
          auth_user_id, 
          email, 
          phone, 
          roles ( name ),
          supervisors ( status ),
          drivers ( status, licenseNumber, nationality, supervisor_id )
        ''')
        .eq('id', id)
        .single();
    
    String status = 'نشط';
    int? supervisorId;
    String? licenseNumber;
    String? nationality;
    
    if (response['role_id']?.toString() == '3') { // سائق
      final driversData = response['drivers'] as List?;
      if (driversData != null && driversData.isNotEmpty) {
        final driverInfo = driversData.first as Map<String, dynamic>;
        status = driverInfo['status']?.toString() ?? 'نشط';
        supervisorId = driverInfo['supervisor_id'] as int?;
        licenseNumber = driverInfo['licenseNumber']?.toString();
        nationality = driverInfo['nationality']?.toString();
      }
    } else if (response['role_id']?.toString() == '2') { // مشرف
      final supervisorsData = response['supervisors'] as List?;
      if (supervisorsData != null && supervisorsData.isNotEmpty) {
        final supervisorInfo = supervisorsData.first as Map<String, dynamic>;
        status = supervisorInfo['status']?.toString() ?? 'نشط';
      }
    }
    
    final roleData = response['roles'] as Map<String, dynamic>?;
    
    return EmployeeEntity(
      id: response['id']?.toString() ?? '',
      fullName: response['full_name']?.toString() ?? '',
      roleId: response['role_id']?.toString() ?? '',
      authUserId: response['auth_user_id']?.toString() ?? '',
      email: response['email']?.toString() ?? '',
      phone: response['phone']?.toString() ?? '',
      roleName: roleData?['name']?.toString() ?? 'غير محدد',
      status: status,
      supervisorId: supervisorId,
      licenseNumber: licenseNumber,
      nationality: nationality,
    );
  } catch (e) {
    print('Error getting employee by ID: $e');
    return null;
  }
}

  String? _toString(dynamic value) {
    if (value == null) return null;
    return value.toString();
  }

  @override
  Future<bool> addEmployee(EmployeeEntity employee) async {
    try {
      await _supabase.from('users').insert({
        'full_name': employee.fullName,
        'role_id': employee.roleId,
        'auth_user_id': employee.authUserId,
        'email': employee.email
      });
      return true;
    } catch (e) {
      print('Error adding employee: $e');
      return false;
    }
  }

  @override
    Future<bool> updateEmployee(EmployeeEntity employee) async {
    try {
      await _supabase.from('users').update({
        'full_name': employee.fullName,
        'role_id': employee.roleId,
        'phone': employee.phone,
      }).eq('id', employee.id ?? '');
      return true;
    } catch (e) {
      print('Error updating employee: $e');
      return false;
    }
  }

  
 @override
Future<bool> deleteEmployee(String id) async {
  try {
    // تحديث is_active بدلاً من الحذف الفعلي
    await _supabase.from('users').update({
      'is_active': false,
    }).eq('id', id);
    return true;
  } catch (e) {
    print('Error deleting (soft) employee: $e');
    return false;
  }
}

  @override
  Future<List<EmployeeEntity>> searchEmployees(String query) async {
    try {
      final response = await _supabase
          .from('users')
          .select('id, full_name, role_id, auth_user_id, email, roles ( name )')
          .ilike('full_name', '%$query%');
      return (response as List).map((e) => EmployeeEntity(
        id: _toString(e['id']) ?? '',
        fullName: _toString(e['full_name']) ?? '',
        roleId: _toString(e['role_id']) ?? '',
        authUserId: _toString(e['auth_user_id']) ?? '',
        email: _toString(e['email']) ?? '',
        phone: _toString(e['phone']) ?? '',
        roleName: _toString(e['roles']?['name']) ?? 'غير محدد',
      )).toList();
      
    } catch (e) {
      print('Error searching employees: $e');
      return [];
    }
  }

  @override
  Future<List<EmployeeEntity>> filterEmployeesByRole(EmployeeRole role) async {
    try {
      final roleString = role.toString().split('.').last;
      final response = await _supabase
          .from('users')
          .select('id, full_name, role_id, auth_user_id, email, phone, roles ( name )')
          .eq('role_id', roleString);
      
      return (response as List).map((e) => EmployeeEntity(
        id: _toString(e['id']) ?? '',
        fullName: _toString(e['full_name']) ?? '',
        roleId: _toString(e['role_id']) ?? '',
        authUserId: _toString(e['auth_user_id']) ?? '',
        email: _toString(e['email']) ?? '',
        phone: _toString(e['phone']) ?? '',
        roleName: _toString(e['roles']?['name']) ?? 'غير محدد',
      )).toList();
    } catch (e) {
      print('Error filtering employees by role: $e');
      return [];
    }
  }

  @override
  Future<List<EmployeeEntity>> filterEmployeesByStatus(String status) async {
    return [];
  }

  @override
  Future<int> getEmployeesCount() async {
    try {
      final response = await _supabase
          .from('users')
          .select('id')
          ;

      return response.length;
    } catch (e) {
      print('Error getting employees count: $e');
      return 0;
    }
  }

  @override
  Future<List<EmployeeEntity>> getEmployeesByIds(List<String> ids) async {
    try {
      final response = await _supabase
          .from('users')
          .select('id, full_name, role_id, auth_user_id, email, phone, roles ( name )')
          .inFilter('id', ids);
      
      return (response as List).map((e) => EmployeeEntity(
        id: _toString(e['id']) ?? '',
        fullName: _toString(e['full_name']) ?? '',
        roleId: _toString(e['role_id']) ?? '',
        authUserId: _toString(e['auth_user_id']) ?? '',
        email: _toString(e['email']) ?? '',
        phone: _toString(e['phone']) ?? '',
        roleName: _toString(e['roles']?['name']) ?? 'غير محدد',
      )).toList();
    } catch (e) {
      print('Error getting employees by IDs: $e');
      return [];
    }
  }

  @override
  Future<String> getNextEmployeeId() async {
    try {
      final response = await _supabase
          .from('users')
          .select('id')
          .order('id', ascending: false)
          .limit(1)
          .single();
      
      if (response != null && response['id'] != null) {
        return (int.parse(response['id'].toString()) + 1).toString();
      }
      return '1';
    } catch (e) {
      print('Error getting next employee ID: $e');
      return '1';
    }
  }

  @override
  Future<List<EmployeeEntity>> getActiveEmployees() async {
    return getAllEmployees();
  }

}
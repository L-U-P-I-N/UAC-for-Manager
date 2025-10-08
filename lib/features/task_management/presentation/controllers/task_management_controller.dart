import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:united_accredited_company_manager_app/core/services/controller/user_controller.dart';
import 'package:united_accredited_company_manager_app/core/services/firebase/send_notification.dart';
import 'package:united_accredited_company_manager_app/features/task_management/data/location_supbase_model.dart';
import 'package:united_accredited_company_manager_app/features/task_management/data/supervioser.dart';
import 'package:united_accredited_company_manager_app/features/task_management/data/tasks_supabase_model.dart';
import 'package:united_accredited_company_manager_app/features/task_management/data/vehicle.dart';

// Import only the delete confirmation dialog for the confirmDeleteTask method
import '../dialogs/show_success_task_deleted.dart';
import '../dialogs/task_delete_confirmation.dart';

class TaskManagementController extends GetxController {
  final _supabase = Supabase.instance.client;
  final RxList<Task> _allTasks = <Task>[].obs;
  final RxList<Task> tasks = <Task>[].obs;
  final RxList<Location> locations = <Location>[].obs;
  final RxBool isLoading = false.obs;
  DateTime? selectedDueDate;

  // Search and Filter functionality
  final RxString searchQuery = ''.obs;
  final RxString selectedStatus = 'all'.obs;
  final searchController = TextEditingController();

  // Vehicle selection
  final RxList<Vehicle> availableVehicles = <Vehicle>[].obs;
  Vehicle? selectedVehicle;

  List<Task> get allTasks => _allTasks;
  bool get hasActiveFilters =>
      searchQuery.value.isNotEmpty || selectedStatus.value != 'all';

  // Controllers for new task
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  Location? selectedPickupLocation;
  Location? selectedDropoffLocation;
  LatLng? newPickupLocation;
  LatLng? newDropoffLocation;
  String newLocationName = '';
  final RxList<Supervisor> supervisors = <Supervisor>[].obs;
  Supervisor? selectedSupervisor;
  Task? taskBeingEdited;

  @override
  void onInit() {
    super.onInit();
    fetchTasks();
    fetchLocations();
    fetchAvailableVehicles();
    _setupSearchDebounce();
    Timer.periodic(const Duration(seconds: 60), (timer) {
      if (!isLoading.value) fetchTasks();
    });
  }

  Future<void> fetchAvailableVehicles() async {
    try {
      isLoading.value = true;
      availableVehicles.clear();

      final response = await _supabase
          .from('vehicle_assignments')
          .select('''
          id, vehicle_id, driver_id, is_active,
          vehicles:vehicle_id(id, plate_number, model, status),
          drivers:driver_id(id, user_id, status)
        ''')
          .eq('is_active', true)
          .eq('drivers.status', 'active'); // التأكد من أن السائق نشط

      if (response != null) {
        availableVehicles.assignAll(
          response.where((a) => a['driver_id'] != null).map((assignment) {
            final vehicle = assignment['vehicles'] as Map<String, dynamic>;
            return Vehicle(
              id: vehicle['id'] as int,
              plateNumber: vehicle['plate_number'] as String,
              model: vehicle['model'] as String,
              status: vehicle['status'] as String,
              assignmentId: assignment['id'] as int,
              driverId: assignment['driver_id'] as int,
              driverName: 'السائق ${assignment['driver_id']}',
            );
          }).toList(),
        );
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل في جلب المركبات المتاحة');
      print('Error fetching vehicles: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<int?> getDriverForVehicle(int assignmentId) async {
    try {
      final response =
          await _supabase
              .from('vehicle_assignments')
              .select('driver_id')
              .eq('id', assignmentId)
              .eq('is_active', true)
              .maybeSingle();

      return response?['driver_id'] as int?;
    } catch (e) {
      print('Error getting driver for vehicle $assignmentId: $e');
      return null;
    }
  }

  void _setupSearchDebounce() {
    debounce(
      searchQuery,
      (_) => _applyFilters(),
      time: const Duration(milliseconds: 500),
    );
  }

  Future<void> fetchSupervisors() async {
    try {
      // جلب بيانات المشرفين مع معلومات المستخدم من جدول users
      final response = await _supabase.from('supervisors').select('''
          id,
          users:user_id (id, full_name)
        '''); // يمكنك إضافة شروط حسب الحاجة

      if (response != null && response.isNotEmpty) {
        // تحويل البيانات إلى قائمة من كائنات Supervisor
        final List<Supervisor> supervisorsList =
            response.map<Supervisor>((sup) {
              final userData = sup['users'] as Map<String, dynamic>?;

              return Supervisor(
                id: sup['id']?.toString() ?? '', // ID من جدول supervisors
                userId: userData?['id']?.toString() ?? '', // ID من جدول users
                fullName: userData?['full_name'] ?? 'بدون اسم',
              );
            }).toList();

        supervisors.assignAll(supervisorsList);
      } else {
        Get.snackbar('تحذير', 'لا يوجد مشرفين متاحين');
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل في تحميل قائمة المشرفين: ${e.toString()}');
      print('تفاصيل الخطأ: $e');
    }
  }

  Future<void> fetchTasks() async {
    try {
      isLoading.value = true;
      final response = await _supabase
          .from('tasks')
          .select('''
            id, title, description, status, due_date,
            supervisor_data:assigned_by!left(id, user_id, users!left(full_name)),
            driver_data:assigned_to!left(id, user_id, users!left(full_name)),
            pickup_location:pickup_location_id(*),
            dropoff_location:dropoff_location_id(*)
          ''')
          .order('created_at', ascending: false);
      print('تم جلب ${response.length} مهمة');
      _allTasks.assignAll(
        response.map((task) {
          // معالجة الحالة عندما يكون السائق غير محدد
          if (task['driver_data'] == null) {
            task['driver_data'] = {
              'users': {'full_name': 'لم يتم تحديده'},
            };
          }

          return Task.fromMap(task);
        }).toList(),
      );
      _applyFilters();
    } catch (e) {
      Get.snackbar('خطأ', 'فشل في تحميل المهام');
      print(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchLocations() async {
    try {
      final response = await _supabase.from('locations').select('*');
      locations.assignAll(
        response.map((loc) => Location.fromMap(loc)).toList(),
      );
    } catch (e) {
      Get.snackbar('خطأ', 'فشل في تحميل المواقع');
    }
  }

  Future<Location?> addNewLocation(String name, LatLng position) async {
    try {
      final response =
          await _supabase.from('locations').insert({
            'name': name,
            'latitude': position.latitude,
            'longitude': position.longitude,
          }).select();

      if (response.isNotEmpty) {
        final newLoc = Location.fromMap(response.first);
        locations.add(newLoc);
        Get.snackbar('نجاح', 'تمت إضافة الموقع بنجاح');
        return newLoc;
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل في إضافة الموقع');
    }
    return null;
  }

  Future<bool> createTask() async {
    if (titleController.text.isEmpty ||
        descriptionController.text.isEmpty ||
        selectedPickupLocation == null ||
        selectedDropoffLocation == null ||
        selectedDueDate == null ||
        selectedVehicle == null) {
      Get.snackbar(
        'خطأ',
        'الرجاء إدخال جميع البيانات المطلوبة بما في ذلك اختيار المركبة',
      );
      return false;
    }

    try {
      isLoading.value = true;
      final userController = Get.find<UserController>();

      // جلب السائق المعين للمركبة المختارة
      final driverId = await getDriverForVehicle(selectedVehicle!.assignmentId);
      // print('============================================== ${selectedVehicle!.driverId}');
      if (driverId == null) {
        Get.snackbar('خطأ', 'لا يوجد سائق معين للمركبة المختارة');
        return false;
      }
        final driverResponses = await _supabase
        .from('drivers')
        .select('supervisor_id')
        .eq('id', driverId)
        .single();

    final supervisorId = driverResponses['supervisor_id'];


      // إنشاء المهمة مع السائق المعين
      await _supabase.from('tasks').insert({
        'title': titleController.text,
        'description': descriptionController.text,
        'status': 'pending',
        'pickup_location_id': selectedPickupLocation!.id,
        'dropoff_location_id': selectedDropoffLocation!.id,
        'assigned_by': supervisorId,
        'assigned_to': driverId, // السائق المعين تلقائياً
        'due_date': selectedDueDate!.toIso8601String(),
        'created_by_manager_id': userController.user.value!.id,
      });
      // print('jskdsjkdksjdkjskdj');

      // إرسال إشعار للسائق
      final driverResponse =
          await _supabase
              .from('drivers')
              .select('user_id')
              .eq('id', driverId)
              .single();

      final driverUserId = driverResponse['user_id'];
      final tokensResponse = await _supabase
          .from('device_tokens')
          .select('token')
          .eq('user_id', driverUserId);

      final tokens =
          (tokensResponse as List).map((e) => e['token'] as String).toList();

      if (tokens.isNotEmpty) {
        sendFCMv1Notification(
          targetToken: tokens.first,
          title: titleController.text,
          body:
              '${descriptionController.text} اخر تاريخ للمهمة ${selectedDueDate}',
        );
      }

      final supervisorUserResponse = await _supabase.from('supervisors').select('user_id').eq('id', selectedSupervisor!.id).single();
      final supervisorUserId = supervisorUserResponse['user_id'];
      if (supervisorUserId != null) {
        final tokensResponse = await _supabase
            .from('device_tokens')
            .select('token')
            .eq('user_id', supervisorUserId);
        final tokens =
            (tokensResponse as List)
                .map((e) => e['token'] as String)
                .toList();
        print(tokens);
        if (tokens.isNotEmpty) {
          print('تم ارسال المهمة');

          // Replace the parameter names below with the actual names expected by sendFCMv1Notification
          sendFCMv1Notification(
            targetToken: tokens.first,
            title: 'تم تعيين مهمة جديدة لسائقك',
        body: 'تم تعيين مهمة لسائق تحت إشرافك:\n${titleController.text}\nآخر تاريخ: ${selectedDueDate}',
          );
        }
      }
          

      // مسح النموذج
      titleController.clear();
      descriptionController.clear();
      selectedSupervisor = null;
      selectedPickupLocation = null;
      selectedDropoffLocation = null;
      selectedVehicle = null;

      // تحديث البيانات
      await fetchTasks();
      await fetchAvailableVehicles();

      return true;
    } catch (e) {
      print('خطأ في إنشاء المهمة: $e');
      Get.snackbar('خطأ', 'فشل في إنشاء المهمة');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  void loadTaskForEditing(Task task) {
    taskBeingEdited = task;
    titleController.text = task.title;
    descriptionController.text = task.description;
    selectedDueDate = task.dueDate;

    // تحميل المشرف الحالي
    selectedSupervisor = supervisors.firstWhereOrNull(
      (sup) => sup.id == task.supervisorId?.toString(),
    );

    // تحميل مواقع الاستلام والتسليم
    selectedPickupLocation = locations.firstWhereOrNull(
      (loc) => loc.id == task.pickupLocation?.id,
    );

    selectedDropoffLocation = locations.firstWhereOrNull(
      (loc) => loc.id == task.dropoffLocation?.id,
    );
  }

  // دالة لمسح بيانات التعديل
  void clearEditingState() {
    taskBeingEdited = null;
    titleController.clear();
    descriptionController.clear();
    selectedSupervisor = null;
    selectedPickupLocation = null;
    selectedDropoffLocation = null;
    selectedDueDate = null;
  }

  // دالة لتحديث المهمة
  Future<bool> updateTask() async {
  if (taskBeingEdited == null) return false;

  if (titleController.text.isEmpty ||
      descriptionController.text.isEmpty ||
      selectedPickupLocation == null ||
      selectedDropoffLocation == null ||
      selectedDueDate == null) {
    Get.snackbar('خطأ', 'الرجاء إدخال جميع البيانات المطلوبة');
    return false;
  }

  try {
    isLoading.value = true;

    // تحقق من تاريخ الانتهاء
    if (selectedDueDate == null) {
      Get.snackbar('خطأ', 'الرجاء تحديد تاريخ الانتهاء');
      return false;
    }

    final dueDateString = selectedDueDate!.toUtc().toIso8601String();

    // تحديث المهمة بدون حقل assigned_by (المشرف)
    await _supabase
        .from('tasks')
        .update({
          'title': titleController.text,
          'description': descriptionController.text,
          'pickup_location_id': selectedPickupLocation!.id,
          'dropoff_location_id': selectedDropoffLocation!.id,
          'due_date': dueDateString,
        })
        .eq('id', taskBeingEdited!.id);

    // تحديث القائمة المحلية
    final index = tasks.indexWhere((t) => t.id == taskBeingEdited!.id);
    if (index != -1) {
      tasks[index] = Task(
        id: taskBeingEdited!.id,
        title: titleController.text,
        description: descriptionController.text,
        status: taskBeingEdited!.status,
        dueDate: selectedDueDate,
        driverName: taskBeingEdited!.driverName,
        pickupLocation: selectedPickupLocation,
        dropoffLocation: selectedDropoffLocation,
      );
    }

    // إرسال إشعار للسائق (إذا كان معيناً)
   
    await fetchTasks();
    clearEditingState();
    return true;
  } catch (e) {
    print('خطأ في تحديث المهمة: ${e.toString()}');
    Get.snackbar('خطأ', 'فشل في تحديث المهمة: ${e.toString()}');
    return false;
  } finally {
    isLoading.value = false;
  }
}

  Future<void> deleteTask(int taskId) async {
    try {
      isLoading.value = true;

      // جلب المهمة من قاعدة البيانات للتحقق من قيمة assigned_to
      final response =
          await _supabase
              .from('tasks')
              .select('assigned_to')
              .eq('id', taskId)
              .single();

      final assignedTo = response['assigned_to'];

      if (assignedTo != null) {
        // المهمة مسندة لسائق، لا يمكن حذفها
        Get.snackbar(
          'غير ممكن',
          'لا يمكن حذف المهمة لأنها مسندة إلى سائق.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      // المهمة غير مسندة، يمكن حذفها
      await _supabase.from('tasks').delete().eq('id', taskId);

      // عرض نجاح الحذف
      if (Get.context != null) {
        showSuccessTaskDeleted(Get.context!);
      }

      // إزالة المهمة من القائمة المحلية
      tasks.removeWhere((task) => task.id == taskId);
    } catch (e) {
      print('خطأ في حذف المهمة: ${e.toString()}');
      Get.snackbar('خطأ', 'فشل في حذف المهمة');
    } finally {
      isLoading.value = false;
    }
  }

  // دالة لحذف المهمة مع تأكيد
  void confirmDeleteTask(Task task) {
    if (Get.context != null) {
      showTaskDeleteConfirmation(Get.context!, task.title, () async {
        await deleteTask(task.id);
      });
    }
  }

  /// Search tasks by title, description, or supervisor name with debouncing
  void searchTasks(String query) {
    searchQuery.value = query;
    // The debounce is handled in _setupSearchDebounce()
  }

  /// Filter tasks by status
  void filterByStatus(String status) {
    selectedStatus.value = status;
    _applyFilters();
  }

  /// Clear all filters and search
  void clearFilters() {
    searchQuery.value = '';
    selectedStatus.value = 'all';
    searchController.clear();
    _applyFilters();
  }

  /// Apply search and filter criteria to task list
  void _applyFilters() {
    try {
      List<Task> filtered = List.from(_allTasks);

      // Apply search filter (case-insensitive)
      if (searchQuery.value.isNotEmpty) {
        final query = searchQuery.value.toLowerCase().trim();
        filtered =
            filtered.where((task) {
              return task.title.toLowerCase().contains(query) ||
                  task.description.toLowerCase().contains(query) ||
                  (task.supervisorName?.toLowerCase().contains(query) ?? false);
            }).toList();
      }

      // Apply status filter
      if (selectedStatus.value != 'all') {
        filtered =
            filtered
                .where((task) => task.status == selectedStatus.value)
                .toList();
      }

      tasks.assignAll(filtered);
    } catch (e) {
      print('Error applying filters: $e');
    }
  }

  /// Refresh tasks list (for pull-to-refresh)
  Future<void> refreshTasks() async {
    await fetchTasks();
  }
}

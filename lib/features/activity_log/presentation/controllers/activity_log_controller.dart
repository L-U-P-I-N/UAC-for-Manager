import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:united_accredited_company_manager_app/features/activity_log/data/datasources/activity_log_local_datasource.dart';
import 'package:united_accredited_company_manager_app/features/activity_log/data/models/active_model_su.dart';

class ActivityLogController extends GetxController {
  final ActivityLogSupabaseDataSource _dataSource = ActivityLogSupabaseDataSource();
  final RxList<ActivityLog> allActivities = <ActivityLog>[].obs;
  final RxList<ActivityLog> filteredActivities = <ActivityLog>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxString searchQuery = ''.obs;
  final Rx<DateTimeRange?> selectedDateRange = Rx<DateTimeRange?>(null);
  final RxString selectedEmployee = ''.obs;
  final RxList<String> employeeNames = <String>[].obs;
  final RxList<String> employeeRoles = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadActivities();
    
    // استخدم debounce للبحث لتجنب إعادة التحميل المتكرر
    debounce(searchQuery, (_) => applyFilters(), time: 300.milliseconds);
    ever(selectedDateRange, (_) => applyFilters());
    ever(selectedEmployee, (_) => applyFilters());
  }

  Future<void> loadActivities() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final activities = await _dataSource.getAllActivities();
      allActivities.assignAll(activities);
      
      final names = activities
          .where((activity) => activity.userName != null && activity.userName!.isNotEmpty)
          .map((activity) => activity.userName!)
          .toSet()
          .toList()
        ..sort();
      
      final roles = activities
          .where((activity) => activity.role != null && activity.role!.isNotEmpty)
          .map((activity) => activity.role!)
          .toSet()
          .toList()
        ..sort();
      
      employeeNames.assignAll(names);
      employeeRoles.assignAll(roles);
    } catch (e) {
      errorMessage.value = 'فشل في تحميل سجل الأنشطة: $e';
    } finally {
      isLoading.value = false;
      applyFilters();
    }
  }

  void applyFilters() {
    List<ActivityLog> filtered = [...allActivities];
    
    // البحث فقط في اسم النشاط ووصفه
    if (searchQuery.value.isNotEmpty) {
      final query = searchQuery.value.toLowerCase();
      filtered = filtered.where((activity) {
        return activity.action.toLowerCase().contains(query) ||
               activity.description.toLowerCase().contains(query);
      }).toList();
    }
    
    if (selectedDateRange.value != null) {
      final range = selectedDateRange.value!;
      filtered = filtered.where((activity) {
        return activity.createdAt.isAfter(range.start) &&
               activity.createdAt.isBefore(range.end.add(const Duration(days: 1)));
      }).toList();
    }
    
    if (selectedEmployee.value.isNotEmpty) {
      filtered = filtered.where((activity) {
        return activity.userName == selectedEmployee.value;
      }).toList();
    }
    
    filteredActivities.assignAll(filtered);
  }

  void searchActivities(String query) {
    searchQuery.value = query;
  }

  void filterByDateRange(DateTimeRange? range) {
    selectedDateRange.value = range;
  }

  void filterByEmployee(String employee) {
    selectedEmployee.value = employee;
  }

  void clearFilters() {
    searchQuery.value = '';
    selectedDateRange.value = null;
    selectedEmployee.value = '';
  }
}
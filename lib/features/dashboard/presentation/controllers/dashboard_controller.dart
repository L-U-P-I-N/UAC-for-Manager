import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DashboardController extends GetxController {
  final SupabaseClient supabase = Supabase.instance.client;
  final RxBool isLoading = false.obs;
  final RxBool isRefreshing = false.obs;
  
  // User information
  final RxString managerName = 'مدير النظام'.obs;
  final RxString managerRole = 'مدير عام'.obs;
  final RxString currentDate = ''.obs;
  
  // Key Performance Indicators
  final RxInt totalTasks = 0.obs;
  final RxInt completedTasks = 0.obs;
  final RxInt inProgressTasks = 0.obs;
  final RxInt overdueTasks = 0.obs;
  final RxInt totalEmployees = 0.obs;
  final RxInt activeEmployees = 0.obs;
  final RxInt totalVehicles = 0.obs;
  final RxInt availableVehicles = 0.obs;
  final RxInt maintenanceAlerts = 0.obs;
  
  // Performance metrics
  final RxDouble taskCompletionRate = 0.0.obs;
  final RxDouble employeeEfficiency = 0.0.obs;
  final RxDouble vehicleUtilization = 0.0.obs;
  final RxDouble overallPerformance = 0.0.obs;
  
  // Real-time alerts and notifications
  final RxList<Map<String, dynamic>> criticalAlerts = <Map<String, dynamic>>[].obs;
  
  // Quick actions
  final RxList<Map<String, dynamic>> quickActions = <Map<String, dynamic>>[].obs;
  //tasks
   final RxList<Map<String, dynamic>> completedTasksList = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    _initializeData();
    _loadDashboardData();
  }

  /// Initialize default data
  void _initializeData() {
    _updateCurrentDate();
    _initializeQuickActions();
  }

  /// Update current date in Arabic format
  void _updateCurrentDate() {
    final now = DateTime.now();
    final arabicMonths = [
      'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
      'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'
    ];
    final arabicDays = [
      'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد'
    ];
    
    final dayName = arabicDays[now.weekday - 1];
    final monthName = arabicMonths[now.month - 1];
    
    currentDate.value = '$dayName، ${now.day} $monthName ${now.year}';
  }

  /// Initialize critical alerts for real-time monitoring
  void _initializeCriticalAlerts() {
    criticalAlerts.value = [
      if (overdueTasks.value > 0)
        {
          'title': 'مهام متأخرة تحتاج متابعة',
          'count': overdueTasks.value,
          'type': 'overdue_tasks',
          'priority': 'high',
          'icon': Icons.schedule_rounded,
          'color': 0xFFFF5722,
          'action': 'view_tasks',
        },
      if (maintenanceAlerts.value > 0)
        {
          'title': 'مركبات تحتاج صيانة',
          'count': maintenanceAlerts.value,
          'type': 'maintenance',
          'priority': 'medium',
          'icon': Icons.build_rounded,
          'color': 0xFFFF9800,
          'action': 'view_maintenance',
        },
      if (activeEmployees.value < totalEmployees.value * 0.8)
        {
          'title': 'انخفاض في عدد الموظفين النشطين',
          'count': totalEmployees.value - activeEmployees.value,
          'type': 'employee_shortage',
          'priority': 'medium',
          'icon': Icons.people_outline_rounded,
          'color': 0xFF2196F3,
          'action': 'view_employees',
        },
    ];
  }

  /// Initialize quick actions
  void _initializeQuickActions() {
    quickActions.value = [
      {
        'title': 'إضافة مهمة جديدة',
        'subtitle': 'إنشاء مهمة عمل جديدة',
        'icon': Icons.add_task_rounded,
        'color': 0xFF4CAF50,
        'route': 'add_task',
      },
      {
        'title': 'إدارة الموظفين',
        'subtitle': 'عرض وإدارة الموظفين',
        'icon': Icons.people_rounded,
        'color': 0xFF2196F3,
        'route': 'employee_management',
      },
      {
        'title': 'إدارة المركبات',
        'subtitle': 'متابعة حالة المركبات',
        'icon': Icons.directions_car_rounded,
        'color': 0xFFFF9800,
        'route': 'vehicle_management',
      },
      
    ];
  }

  /// Load dashboard data from Supabase
  Future<void> _loadDashboardData() async {
    isLoading.value = true;
    
    try {
      // جلب بيانات المدير
      final userResponse = await supabase.auth.getUser();
      final userId = userResponse.user?.id;
      
      if (userId != null) {
        final managerData = await supabase
            .from('users')
            .select()
            .eq('auth_user_id', userId)
            .single();
        
        managerName.value = managerData['full_name'] ?? 'مدير النظام';
        
        // جلب دور المدير من جدول الأدوار
        if (managerData['role_id'] != null) {
          final roleData = await supabase
              .from('roles')
              .select('name')
              .eq('id', managerData['role_id'])
              .single();
          
          managerRole.value = roleData['name'] ?? 'مدير عام';
        } else {
          managerRole.value = 'مدير عام';
        }
      }

      // جلب الموظفين (استبعاد المديرين)
      final employeesResponse = await supabase
          .from('users')
          .select('id, role_id, created_at')
          .neq('role_id', 1); // استبعاد المديرين

      totalEmployees.value = employeesResponse.length;
      activeEmployees.value = employeesResponse.length; // لا يوجد حقل status

      // جلب إحصائيات المركبات
      final vehiclesResponse = await supabase
          .from('vehicles')
          .select('id, status');
      
      totalVehicles.value = vehiclesResponse.length;
      availableVehicles.value = vehiclesResponse
          .where((vehicle) => vehicle['status'] == 'active') // تعديل الحالة إلى 'active'
          .length;
      
      // جلب قائمة المهام المكتملة
      final completedTasksResponse = await supabase
          .from('tasks')
          .select('id, description, status')
          .eq('status', 'completed');
      
      completedTasksList.value = completedTasksResponse;
      completedTasks.value = completedTasksResponse.length;

      // جلب إحصائيات المهام المتبقية
      final allTasksResponse = await supabase
          .from('tasks')
          .select('id, status, due_date');
      
      totalTasks.value = allTasksResponse.length;
      
      inProgressTasks.value = allTasksResponse
          .where((task) => task['status'] == 'pending' || task['status'] == 'assigned')
          .length;
      
      // حساب المهام المتأخرة
      final now = DateTime.now();
      overdueTasks.value = allTasksResponse
          .where((task) {
            if (task['due_date'] == null) return false;
            final dueDate = DateTime.parse(task['due_date']);
            return dueDate.isBefore(now) && task['status'] != 'completed';
          })
          .length;

      // حساب معدلات الأداء
      _updateMetrics();
      
    } catch (e) {
      print('Error loading dashboard data: $e');
      Get.snackbar(
        'خطأ',
        'حدث خطأ أثناء تحميل بيانات لوحة التحكم: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.1),
        colorText: Colors.red,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Update metrics with dynamic data
  void _updateMetrics() {
    taskCompletionRate.value = totalTasks.value == 0 ? 0 : 
        (completedTasks.value / totalTasks.value) * 100;
    
    employeeEfficiency.value = totalEmployees.value == 0 ? 0 : 
        (activeEmployees.value / totalEmployees.value) * 100;
    
    vehicleUtilization.value = totalVehicles.value == 0 ? 0 : 
        (availableVehicles.value / totalVehicles.value) * 100;
    
    overallPerformance.value = (taskCompletionRate.value + 
        employeeEfficiency.value + 
        vehicleUtilization.value) / 3;
    
    _initializeCriticalAlerts();
  }

  /// Refresh dashboard data
  Future<void> refreshDashboard() async {
    isRefreshing.value = true;
    
    try {
      await _loadDashboardData();
      _updateCurrentDate();
      
      Get.snackbar(
        'تم التحديث',
        'تم تحديث بيانات لوحة التحكم بنجاح',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.withOpacity(0.1),
        colorText: Colors.green,
        duration: const Duration(seconds: 2),
      );
    } finally {
      isRefreshing.value = false;
    }
  }

  /// Calculate completion percentage
  double get completionPercentage {
    if (totalTasks.value == 0) return 0.0;
    return (completedTasks.value / totalTasks.value) * 100;
  }

  /// Calculate overdue percentage
  double get overduePercentage {
    if (totalTasks.value == 0) return 0.0;
    return (overdueTasks.value / totalTasks.value) * 100;
  }

  /// Calculate active employee percentage
  double get activeEmployeePercentage {
    if (totalEmployees.value == 0) return 0.0;
    return (activeEmployees.value / totalEmployees.value) * 100;
  }

  /// Calculate available vehicle percentage
  double get availableVehiclePercentage {
    if (totalVehicles.value == 0) return 0.0;
    return (availableVehicles.value / totalVehicles.value) * 100;
  }

  /// Get priority level for maintenance alerts
  String get maintenanceAlertLevel {
    if (maintenanceAlerts.value >= 5) return 'عالي';
    if (maintenanceAlerts.value >= 3) return 'متوسط';
    return 'منخفض';
  }

  /// Get maintenance alert color
  Color get maintenanceAlertColor {
    if (maintenanceAlerts.value >= 5) return Colors.red;
    if (maintenanceAlerts.value >= 3) return Colors.orange;
    return Colors.green;
  }

  /// Handle quick action navigation
  void handleQuickAction(String route) {
    switch (route) {
      case 'add_task':
        _showAddTaskDialog();
        break;
      case 'employee_management':
        Get.toNamed('/employee-management');
        break;
      case 'vehicle_management':
        Get.toNamed('/vehicle-management');
        break;
      case 'reports':
        Get.toNamed('/reports');
        break;
      case 'maintenance':
        _showMaintenanceDialog();
        break;
      case 'settings':
        _showSettingsDialog();
        break;
      default:
        Get.snackbar('قريباً', 'سيتم إضافة هذه الميزة قريباً');
    }
  }

  /// Show add task dialog
  void _showAddTaskDialog() {
    Get.snackbar(
      'إضافة مهمة',
      'سيتم إضافة نموذج إضافة المهام قريباً',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.withOpacity(0.1),
      colorText: Colors.green,
    );
  }

  /// Show maintenance dialog
  void _showMaintenanceDialog() {
    Get.snackbar(
      'مركز الصيانة',
      'سيتم إضافة مركز الصيانة قريباً',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.orange.withOpacity(0.1),
      colorText: Colors.orange,
    );
  }

  /// Show settings dialog
  void _showSettingsDialog() {
    Get.snackbar(
      'الإعدادات',
      'سيتم إضافة صفحة الإعدادات قريباً',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.blue.withOpacity(0.1),
      colorText: Colors.blue,
    );
  }
}
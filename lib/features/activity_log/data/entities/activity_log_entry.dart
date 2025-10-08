/// Activity Log Entry Entity
/// Represents a single activity entry in the system
class ActivityLogEntry {
  final String id;
  final String userId; // إضافة معرف المستخدم
  final String title;
  final String subtitle;
  final DateTime timestamp;
  final String employeeName;
  final ActivityType type;
  final ActivityPriority? priority;
  final Map<String, dynamic>? metadata;
  final String? relatedEntityId;
  final String? userEmail; // إضافة بريد المستخدم
  final String? userRole; // إضافة دور المستخدم

   const ActivityLogEntry({
    required this.id,
    required this.userId, // إضافة
    required this.title,
    required this.subtitle,
    required this.timestamp,
    required this.employeeName,
    required this.type,
    this.priority,
    this.metadata,
    this.relatedEntityId,
    this.userEmail, // إضافة
    this.userRole, // إضافة
  });

  /// Copy with method for immutable updates
   ActivityLogEntry copyWith({
    String? id,
    String? userId, // إضافة
    String? title,
    String? subtitle,
    DateTime? timestamp,
    String? employeeName,
    ActivityType? type,
    ActivityPriority? priority,
    Map<String, dynamic>? metadata,
    String? relatedEntityId,
    String? userEmail, // إضافة
    String? userRole, // إضافة
  }) {
    return ActivityLogEntry(
      id: id ?? this.id,
      userId: userId ?? this.userId, // إضافة
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      timestamp: timestamp ?? this.timestamp,
      employeeName: employeeName ?? this.employeeName,
      type: type ?? this.type,
      priority: priority ?? this.priority,
      metadata: metadata ?? this.metadata,
      relatedEntityId: relatedEntityId ?? this.relatedEntityId,
      userEmail: userEmail ?? this.userEmail, // إضافة
      userRole: userRole ?? this.userRole, // إضافة
    );
  }
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ActivityLogEntry && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'ActivityLogEntry(id: $id, title: $title, type: $type, timestamp: $timestamp)';
  }
}

/// Activity Type Enumeration
enum ActivityType {
  taskCompleted('task_completed', 'مهمة مكتملة', 0xFF4CAF50),
  taskCreated('task_created', 'مهمة جديدة', 0xFF2196F3),
  taskUpdated('task_updated', 'تحديث مهمة', 0xFF607D8B),
  taskAssigned('task_assigned', 'تعيين مهمة', 0xFF9C27B0),
  
  employeeAdded('employee_added', 'موظف جديد', 0xFF2196F3),
  employeeUpdated('employee_updated', 'تحديث موظف', 0xFF607D8B),
  employeeLogin('employee_login', 'تسجيل دخول', 0xFF4CAF50),
  employeeLogout('employee_logout', 'تسجيل خروج', 0xFF9E9E9E),
  
  vehicleAdded('vehicle_added', 'مركبة جديدة', 0xFF2196F3),
  vehicleUpdated('vehicle_updated', 'تحديث مركبة', 0xFFFF9800),
  vehicleMaintenanceScheduled('vehicle_maintenance_scheduled', 'صيانة مجدولة', 0xFFFF5722),
  vehicleMaintenanceCompleted('vehicle_maintenance_completed', 'صيانة مكتملة', 0xFF4CAF50),
  
  reportGenerated('report_generated', 'تقرير جديد', 0xFF9C27B0),
  reportExported('report_exported', 'تصدير تقرير', 0xFF673AB7),
  
  systemAlert('system_alert', 'تنبيه النظام', 0xFFFF5722),
  systemMaintenance('system_maintenance', 'صيانة النظام', 0xFF607D8B),
  
  userAuthentication('user_authentication', 'مصادقة المستخدم', 0xFF4CAF50),
  dataBackup('data_backup', 'نسخ احتياطي', 0xFF795548);

  const ActivityType(this.code, this.arabicLabel, this.colorValue);

  final String code;
  final String arabicLabel;
  final int colorValue;

  /// Get color from color value
  int get color => colorValue;

  /// Get activity type from code
  static ActivityType fromCode(String code) {
    return ActivityType.values.firstWhere(
      (type) => type.code == code,
      orElse: () => ActivityType.systemAlert, // Default to systemAlert instead of other
    );
  }

  /// Get all task-related activity types
  static List<ActivityType> get taskTypes => [
    ActivityType.taskCompleted,
    ActivityType.taskCreated,
    ActivityType.taskUpdated,
    ActivityType.taskAssigned,
  ];

  /// Get all employee-related activity types
  static List<ActivityType> get employeeTypes => [
    ActivityType.employeeAdded,
    ActivityType.employeeUpdated,
    ActivityType.employeeLogin,
    ActivityType.employeeLogout,
  ];

  /// Get all vehicle-related activity types
  static List<ActivityType> get vehicleTypes => [
    ActivityType.vehicleAdded,
    ActivityType.vehicleUpdated,
    ActivityType.vehicleMaintenanceScheduled,
    ActivityType.vehicleMaintenanceCompleted,
  ];

  /// Get all system-related activity types
  static List<ActivityType> get systemTypes => [
    ActivityType.systemAlert,
    ActivityType.systemMaintenance,
    ActivityType.userAuthentication,
    ActivityType.dataBackup,
  ];

  /// Get all report-related activity types
  static List<ActivityType> get reportTypes => [
    ActivityType.reportGenerated,
    ActivityType.reportExported,
  ];
}

/// Activity Priority Enumeration
enum ActivityPriority {
  low('low', 'منخفض', 0xFF4CAF50),
  medium('medium', 'متوسط', 0xFFFF9800),
  high('high', 'عالي', 0xFFFF5722),
  critical('critical', 'حرج', 0xFFD32F2F);

  const ActivityPriority(this.code, this.arabicLabel, this.colorValue);

  final String code;
  final String arabicLabel;
  final int colorValue;

  /// Get color from color value
  int get color => colorValue;

  /// Get priority from code
  static ActivityPriority fromCode(String code) {
    return ActivityPriority.values.firstWhere(
      (priority) => priority.code == code,
      orElse: () => ActivityPriority.low,
    );
  }
}

/// Activity Filter Options
class ActivityFilter {
  final ActivityType? type;
  final ActivityPriority? priority;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? employeeName;
  final String? searchQuery;

  const ActivityFilter({
    this.type,
    this.priority,
    this.startDate,
    this.endDate,
    this.employeeName,
    this.searchQuery,
  });

  /// Check if filter is empty
  bool get isEmpty =>
      type == null &&
      priority == null &&
      startDate == null &&
      endDate == null &&
      (employeeName == null || employeeName!.isEmpty) &&
      (searchQuery == null || searchQuery!.isEmpty);

  /// Copy with method for immutable updates
  ActivityFilter copyWith({
    ActivityType? type,
    ActivityPriority? priority,
    DateTime? startDate,
    DateTime? endDate,
    String? employeeName,
    String? searchQuery,
  }) {
    return ActivityFilter(
      type: type ?? this.type,
      priority: priority ?? this.priority,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      employeeName: employeeName ?? this.employeeName,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  /// Clear all filters
  ActivityFilter clear() {
    return const ActivityFilter();
  }
}

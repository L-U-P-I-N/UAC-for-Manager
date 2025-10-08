/// Task status enumeration for the domain layer
/// Represents the current state of a task
enum TaskStatus {
  active('active', 'نشط'),
  completed('completed', 'مكتمل'),
  pending('pending', 'معلق'),
  cancelled('cancelled', 'ملغي');

  const TaskStatus(this.apiName, this.displayName);

  /// API name for serialization
  final String apiName;
  
  /// Display name in Arabic
  final String displayName;

  /// Create TaskStatus from API name
  static TaskStatus fromApiName(String apiName) {
    return TaskStatus.values.firstWhere(
      (status) => status.apiName == apiName,
      orElse: () => TaskStatus.active,
    );
  }

  /// Get all task statuses as a list
  static List<TaskStatus> get allStatuses => TaskStatus.values;

  /// Check if task is active
  bool get isActive => this == TaskStatus.active;

  /// Check if task is completed
  bool get isCompleted => this == TaskStatus.completed;

  /// Check if task is pending
  bool get isPending => this == TaskStatus.pending;

  /// Check if task is cancelled
  bool get isCancelled => this == TaskStatus.cancelled;
}
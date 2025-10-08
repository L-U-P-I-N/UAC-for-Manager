class ActivityLog {
  final int id;
  final int userId;
  final String action;
  final String description;
  final DateTime createdAt;
  final String? userName;
  final String? role; // ✅ مضاف هنا

  ActivityLog({
    required this.id,
    required this.userId,
    required this.action,
    required this.description,
    required this.createdAt,
    this.userName,
    this.role,
  });

  factory ActivityLog.fromJson(Map<String, dynamic> json) {
    return ActivityLog(
      id: json['id'] as int,
      userId: json['user_id'] as int,
      action: json['action'] as String,
      description: json['description'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      userName: json['user_name'] as String?,
      role: json['role'] as String?, // ✅
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'action': action,
      'description': description,
      'created_at': createdAt.toIso8601String(),
      'user_name': userName,
      'role': role, // ✅
    };
  }
}

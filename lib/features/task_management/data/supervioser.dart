// import 'package:united_accredited_company_manager_app/features/task_management/presentation/controllers/task_management_controller.dart';

class Supervisor {
  final String id;
  final String userId;
  final String fullName;

  Supervisor({required this.id, required this.userId, required this.fullName});

  factory Supervisor.fromMap(Map<String, dynamic> map) {
    return Supervisor(
      id: map['id'],
      userId: map['userId'],
      fullName: map['full_name'] ?? 'بدون اسم',
    );
  }
  // In Supervisor class (supervioser.dart)
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Supervisor && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}

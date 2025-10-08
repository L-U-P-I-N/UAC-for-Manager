import 'package:united_accredited_company_manager_app/features/task_management/data/location_supbase_model.dart';
// import 'package:united_accredited_company_manager_app/features/task_management/presentation/controllers/task_management_controller.dart';

class Task {
  final int id;
  final String title;
  final String description;
  final String status;
  final String? supervisorName; // اسم المشرف
  final int? supervisorId; 
  final String? driverName; // اسم السائق
  final Location? pickupLocation; // موقع الاستلام
  final Location? dropoffLocation; // موقع التسليم
  final DateTime? dueDate;
  final DateTime? createdAt; // تاريخ الإنشاء 

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    this.supervisorName,
    this.supervisorId,
    this.driverName,
    this.pickupLocation,
    this.dropoffLocation,
    this.dueDate,
    this.createdAt,
  });

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      status: map['status'] ?? 'pending',
      supervisorName: map['supervisor_data']?['users']?['full_name']?? 'لم يتم تحديده',
      driverName: map['driver_data']?['users']?['full_name']?? 'لم يتم تحديده',
      pickupLocation: map['pickup_location'] != null 
          ? Location.fromMap(map['pickup_location'])
          : null,
      dropoffLocation: map['dropoff_location'] != null
          ? Location.fromMap(map['dropoff_location'])
          : null,
      dueDate: map['due_date'] != null 
          ? DateTime.parse(map['due_date']) 
          : null,
      createdAt: map['created_at'] != null 
          ? DateTime.parse(map['created_at']) 
          : null,
    );
  }
}
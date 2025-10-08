class Vehicle {
  final int id;
  final String plateNumber;
  final String model;
  final String status;
  final int assignmentId;
  final int driverId;
  final String driverName;

  Vehicle({
    required this.id,
    required this.plateNumber,
    required this.model,
    required this.status,
    required this.assignmentId,
    required this.driverId,
    required this.driverName,
  });

  factory Vehicle.fromMap(Map<String, dynamic> map) {
    return Vehicle(
      id: map['id'] as int,
      plateNumber: map['plate_number'] as String,
      model: map['model'] as String,
      status: map['status'] as String,
      assignmentId: map['assignment_id'] as int,
      driverId: map['driver_id'] as int,
      driverName: map['driver_name'] as String,
    );
  }
}
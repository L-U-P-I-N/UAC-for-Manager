import 'package:united_accredited_company_manager_app/features/vehicle_management/domain/enums/vehicle_status.dart';
import 'package:united_accredited_company_manager_app/features/vehicle_management/presentation/controllers/vehicle_controller.dart';

class VehicleEntity {
  final String id;
  final String model;
  final String plateNumber;
  final VehicleStatus vehicleStatus;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  VehicleEntity({
    required this.id,
    required this.model,
    required this.plateNumber,
    required this.vehicleStatus,
     this.createdAt,
     this.updatedAt,
  });

 factory VehicleEntity.fromMap(Map<String, dynamic> map) {
  return VehicleEntity(
    id: map['id'].toString(),
    model: map['model'] ?? '',
    plateNumber: map['plate_number'] ?? '',
    vehicleStatus: VehicleStatusExtension.fromString(map['status']),
  );
}

}
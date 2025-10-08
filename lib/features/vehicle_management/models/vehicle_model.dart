// import '../../domain/entities/vehicle_entity.dart';
// import '../../domain/enums/vehicle_status.dart';

// /// Vehicle model for data layer
// /// Handles JSON serialization/deserialization
// class VehicleModel extends VehicleEntity {
//   const VehicleModel({
//     required super.id,
//     required super.name,
//     required super.plateNumber,
//     required super.vehicleStatus,
//     required super.createdAt,
//     required super.updatedAt,
//   });

//   /// Create VehicleModel from VehicleEntity
//   factory VehicleModel.fromEntity(VehicleEntity entity) {
//     return VehicleModel(
//       id: entity.id,
//       name: entity.name,
//       plateNumber: entity.plateNumber,
//       vehicleStatus: entity.vehicleStatus,
//       createdAt: entity.createdAt,
//       updatedAt: entity.updatedAt,
//     );
//   }

//   /// Create VehicleModel from JSON
//   factory VehicleModel.fromJson(Map<String, dynamic> json) {
//     return VehicleModel(
//       id: json['id'] as String,
//       name: json['name'] as String,
//       plateNumber: json['plateNumber'] as String? ?? '',
//       vehicleStatus: VehicleStatus.fromJson(json['vehicleStatus'] as String),
//       createdAt: DateTime.parse(json['createdAt'] as String),
//       updatedAt: DateTime.parse(json['updatedAt'] as String),
//     );
//   }

//   /// Convert VehicleModel to JSON
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//       'plateNumber': plateNumber,
//       'vehicleStatus': vehicleStatus.toJson(),
//       'createdAt': createdAt.toIso8601String(),
//       'updatedAt': updatedAt.toIso8601String(),
//     };
//   }

//   /// Create a copy with updated fields
//   @override
//   VehicleModel copyWith({
//     String? id,
//     String? name,
//     String? plateNumber,
//     VehicleStatus? vehicleStatus,
//     DateTime? createdAt,
//     DateTime? updatedAt,
//   }) {
//     return VehicleModel(
//       id: id ?? this.id,
//       name: name ?? this.name,
//       plateNumber: plateNumber ?? this.plateNumber,
//       vehicleStatus: vehicleStatus ?? this.vehicleStatus,
//       createdAt: createdAt ?? this.createdAt,
//       updatedAt: updatedAt ?? this.updatedAt,
//     );
//   }

//   /// Convert to entity
//   VehicleEntity toEntity() {
//     return VehicleEntity(
//       id: id,
//       name: name,
//       plateNumber: plateNumber,
//       vehicleStatus: vehicleStatus,
//       createdAt: createdAt,
//       updatedAt: updatedAt,
//     );
//   }
// }

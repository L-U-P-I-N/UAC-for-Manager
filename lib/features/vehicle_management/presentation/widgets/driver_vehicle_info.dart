// import 'package:flutter/material.dart';
// import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import '../../domain/entities/vehicle_entity.dart';
// import '../../domain/enums/vehicle_status.dart';

// /// Driver-specific vehicle information display widget
// /// Shows vehicle information in the format requested for driver screens
// class DriverVehicleInfo extends StatelessWidget {
//   final VehicleEntity vehicle;

//   const DriverVehicleInfo({
//     super.key,
//     required this.vehicle,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(
//           color: AppColors.primary.withValues(alpha: 0.3),
//           width: 1.5,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.shadowColor.withValues(alpha: 0.1),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.end,
//         children: [
//           _buildVehicleNameAndType(),
//           const SizedBox(height: 12),
//           _buildPlateNumber(),
//           const SizedBox(height: 12),
//           _buildVehicleCondition(),
//         ],
//       ),
//     );
//   }

//   /// Build vehicle name and type in the format "Vehicle Name (Vehicle Type)"
//   Widget _buildVehicleNameAndType() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Expanded(
//           child: Text(
//             vehicle.name,
//             style: const TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: AppColors.primaryText,
//               fontFamily: 'Cairo',
//             ),
//             textAlign: TextAlign.right,
//             textDirection: TextDirection.rtl,
//           ),
//         ),
//         const Icon(
//           Icons.directions_car,
//           color: AppColors.primary,
//           size: 24,
//         ),
//       ],
//     );
//   }

//   /// Build plate number display
//   Widget _buildPlateNumber() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           vehicle.plateNumber,
//           style: const TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.w600,
//             color: AppColors.primaryText,
//             fontFamily: 'Cairo',
//           ),
//           textAlign: TextAlign.right,
//           textDirection: TextDirection.rtl,
//         ),
//         const Text(
//           'رقم اللوحة:',
//           style: TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w500,
//             color: AppColors.secondaryText,
//             fontFamily: 'Cairo',
//           ),
//           textDirection: TextDirection.rtl,
//         ),
//       ],
//     );
//   }

//   /// Build vehicle condition with color coding
//   Widget _buildVehicleCondition() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//           decoration: BoxDecoration(
//             color: _getStatusColor(vehicle.vehicleStatus).withValues(alpha: 0.1),
//             borderRadius: BorderRadius.circular(20),
//             border: Border.all(
//               color: _getStatusColor(vehicle.vehicleStatus),
//               width: 1.5,
//             ),
//           ),
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 width: 8,
//                 height: 8,
//                 decoration: BoxDecoration(
//                   color: _getStatusColor(vehicle.vehicleStatus),
//                   shape: BoxShape.circle,
//                 ),
//               ),
//               const SizedBox(width: 8),
//               Text(
//                 vehicle.vehicleStatus.displayName,
//                 style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                   color: _getStatusColor(vehicle.vehicleStatus),
//                   fontFamily: 'Cairo',
//                 ),
//                 textDirection: TextDirection.rtl,
//               ),
//             ],
//           ),
//         ),
//         const Text(
//           'حالة المركبة:',
//           style: TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w500,
//             color: AppColors.secondaryText,
//             fontFamily: 'Cairo',
//           ),
//           textDirection: TextDirection.rtl,
//         ),
//       ],
//     );
//   }

//   /// Get status color based on vehicle status
//   Color _getStatusColor(VehicleStatus status) {
//     switch (status) {
//       case VehicleStatus.inService:
//         return AppColors.success;
//       case VehicleStatus.outOfService:
//         return Colors.orange;
//     }
//   }
// }

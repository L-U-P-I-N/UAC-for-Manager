// import 'package:flutter/material.dart';
// import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
// import '../../domain/entities/vehicle_entity.dart';
// import '../../domain/enums/vehicle_status.dart';

// /// Lightweight Vehicle Card - Optimized for Intel UHD Graphics 630
// /// Minimal animations and graphics effects to prevent emulator crashes
// class LightweightVehicleCard extends StatelessWidget {
//   final VehicleEntity vehicle;
//   final VoidCallback? onEdit;
//   final VoidCallback? onDelete;
//   final VoidCallback? onInfo;

//   const LightweightVehicleCard({
//     super.key,
//     required this.vehicle,
//     this.onEdit,
//     this.onDelete,
//     this.onInfo,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final spacing = ResponsiveHelper.getValue(context, 12, 16, 20);
//     final borderRadius = ResponsiveHelper.getValue(context, 12, 14, 16);

//     return Container(
//       margin: EdgeInsets.symmetric(
//         horizontal: spacing * 0.75,
//         vertical: spacing * 0.5,
//       ),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(borderRadius),
//         border: Border.all(
//           color: AppColors.primary.withValues(alpha: 0.2),
//           width: 1.5,
//         ),
//         // Single lightweight shadow instead of multiple heavy shadows
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.08),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Material(
//         color: Colors.transparent,
//         borderRadius: BorderRadius.circular(borderRadius),
//         child: InkWell(
//           borderRadius: BorderRadius.circular(borderRadius),
//           onTap: onInfo,
//           child: Padding(
//             padding: EdgeInsets.all(spacing),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 _buildVehicleHeader(),
//                 SizedBox(height: spacing * 0.75),
//                 _buildSimpleDivider(),
//                 SizedBox(height: spacing * 0.75),
//                 _buildVehicleDetails(),
//                 SizedBox(height: spacing),
//                 _buildActionButtons(),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   /// Build vehicle header with minimal styling
//   Widget _buildVehicleHeader() {
//     return Row(
//       children: [
//         // Simple icon without gradient
//         Container(
//           width: 40,
//           height: 40,
//           decoration: BoxDecoration(
//             color: AppColors.primary,
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: const Icon(
//             Icons.directions_car_rounded,
//             size: 24,
//             color: Colors.white,
//           ),
//         ),
//         const SizedBox(width: 12),
        
//         // Vehicle info
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               Text(
//                 vehicle.name,
//                 style: const TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: AppColors.primaryText,
//                   fontFamily: 'Cairo',
//                 ),
//                 textAlign: TextAlign.right,
//                 textDirection: TextDirection.rtl,
//               ),
//               const SizedBox(height: 4),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   Text(
//                     vehicle.plateNumber,
//                     style: const TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.primary,
//                       fontFamily: 'Cairo',
//                     ),
//                     textDirection: TextDirection.rtl,
//                   ),
//                   const SizedBox(width: 8),
//                   Icon(
//                     Icons.confirmation_number_rounded,
//                     size: 16,
//                     color: AppColors.primary,
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
        
//         // Status badge
//         _buildStatusBadge(),
//       ],
//     );
//   }

//   /// Build simple status badge
//   Widget _buildStatusBadge() {
//     final statusColor = _getStatusColor(vehicle.vehicleStatus);
    
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: statusColor.withValues(alpha: 0.1),
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(
//           color: statusColor.withValues(alpha: 0.3),
//           width: 1,
//         ),
//       ),
//       child: Text(
//         vehicle.vehicleStatus.displayName,
//         style: TextStyle(
//           fontSize: 12,
//           fontWeight: FontWeight.w600,
//           color: statusColor,
//           fontFamily: 'Cairo',
//         ),
//         textDirection: TextDirection.rtl,
//       ),
//     );
//   }

//   /// Build simple divider
//   Widget _buildSimpleDivider() {
//     return Container(
//       height: 1,
//       color: AppColors.borderColor.withValues(alpha: 0.3),
//     );
//   }

//   /// Build vehicle details
//   Widget _buildVehicleDetails() {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.grey.withValues(alpha: 0.05),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(
//             Icons.settings_rounded,
//             size: 16,
//             color: _getStatusColor(vehicle.vehicleStatus),
//           ),
//           const SizedBox(width: 8),
//           Text(
//             'حالة المركبة: ${vehicle.vehicleStatus.displayName}',
//             style: TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.w500,
//               color: _getStatusColor(vehicle.vehicleStatus),
//               fontFamily: 'Cairo',
//             ),
//             textDirection: TextDirection.rtl,
//           ),
//         ],
//       ),
//     );
//   }

//   /// Build action buttons
//   Widget _buildActionButtons() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//       children: [
//         // Edit button
//         if (onEdit != null)
//           _buildActionButton(
//             icon: Icons.edit_rounded,
//             color: const Color(0xFF2196F3),
//             label: 'تعديل',
//             onPressed: onEdit!,
//           ),

//         // Info button
//         if (onInfo != null)
//           _buildActionButton(
//             icon: Icons.info_rounded,
//             color: const Color(0xFFFF9800),
//             label: 'تفاصيل',
//             onPressed: onInfo!,
//           ),

//         // Delete button
//         if (onDelete != null)
//           _buildActionButton(
//             icon: Icons.delete_rounded,
//             color: const Color(0xFFF44336),
//             label: 'حذف',
//             onPressed: onDelete!,
//           ),
//       ],
//     );
//   }

//   /// Build simple action button
//   Widget _buildActionButton({
//     required IconData icon,
//     required Color color,
//     required String label,
//     required VoidCallback onPressed,
//   }) {
//     return Expanded(
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 4),
//         child: ElevatedButton.icon(
//           onPressed: onPressed,
//           icon: Icon(icon, size: 18),
//           label: Text(
//             label,
//             style: const TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w600,
//               fontFamily: 'Cairo',
//             ),
//           ),
//           style: ElevatedButton.styleFrom(
//             backgroundColor: color,
//             foregroundColor: Colors.white,
//             padding: const EdgeInsets.symmetric(vertical: 8),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(8),
//             ),
//             elevation: 2,
//           ),
//         ),
//       ),
//     );
//   }

//   /// Get status color
//   Color _getStatusColor(VehicleStatus status) {
//     switch (status) {
//       case VehicleStatus.inService:
//         return const Color(0xFF4CAF50); // Green
//       case VehicleStatus.outOfService:
//         return const Color(0xFFF44336); // Red
//     }
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
// import '../../domain/entities/vehicle_entity.dart';
// import '../../domain/enums/vehicle_status.dart';

// /// Stunning Modern Vehicle Card - Professional Material Design 3
// /// Features: Elegant animations, gradient backgrounds, sophisticated shadows,
// /// premium typography, and seamless RTL Arabic support
// class EnhancedVehicleCard extends StatefulWidget {
//   final VehicleEntity vehicle;
//   final VoidCallback? onEdit;
//   final VoidCallback? onDelete;
//   final VoidCallback? onInfo;

//   const EnhancedVehicleCard({
//     super.key,
//     required this.vehicle,
//     this.onEdit,
//     this.onDelete,
//     this.onInfo,
//   });

//   @override
//   State<EnhancedVehicleCard> createState() => _EnhancedVehicleCardState();
// }

// class _EnhancedVehicleCardState extends State<EnhancedVehicleCard>
//     with TickerProviderStateMixin {
//   late AnimationController _animationController;
//   late AnimationController _hoverController;
//   late Animation<double> _scaleAnimation;
//   late Animation<double> _elevationAnimation;
//   late Animation<double> _shadowAnimation;

//   @override
//   void initState() {
//     super.initState();

//     // Main interaction animation
//     _animationController = AnimationController(
//       duration: const Duration(milliseconds: 200),
//       vsync: this,
//     );

//     // Hover/focus animation
//     _hoverController = AnimationController(
//       duration: const Duration(milliseconds: 300),
//       vsync: this,
//     );

//     _scaleAnimation = Tween<double>(
//       begin: 1.0,
//       end: 0.98,
//     ).animate(CurvedAnimation(
//       parent: _animationController,
//       curve: Curves.easeInOut,
//     ));

//     _elevationAnimation = Tween<double>(
//       begin: 1.0,
//       end: 1.05,
//     ).animate(CurvedAnimation(
//       parent: _hoverController,
//       curve: Curves.easeInOut,
//     ));

//     _shadowAnimation = Tween<double>(
//       begin: 0.1,
//       end: 0.25,
//     ).animate(CurvedAnimation(
//       parent: _hoverController,
//       curve: Curves.easeInOut,
//     ));
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     _hoverController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: Listenable.merge([_scaleAnimation, _elevationAnimation, _shadowAnimation]),
//       builder: (context, child) {
//         return Transform.scale(
//           scale: _scaleAnimation.value * _elevationAnimation.value,
//           child: _buildStunningCard(context),
//         );
//       },
//     );
//   }

//   /// Builds the main stunning vehicle card with premium Material Design 3 styling
//   Widget _buildStunningCard(BuildContext context) {
//     final spacing = ResponsiveHelper.getValue(context, 14, 18, 22);
//     final borderRadius = ResponsiveHelper.getValue(context, 20, 22, 24);

//     return Container(
//       margin: EdgeInsets.symmetric(
//         horizontal: spacing * 0.75,
//         vertical: spacing * 0.5,
//       ),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(borderRadius),
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             Colors.white,
//             const Color(0xFFF8FAFE),
//             const Color(0xFFF0F7FF),
//           ],
//           stops: const [0.0, 0.5, 1.0],
//         ),
//         border: Border.all(
//           color: AppColors.primary.withValues(alpha: 0.15),
//           width: 1.5,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.primary.withValues(alpha: _shadowAnimation.value),
//             blurRadius: 20,
//             offset: const Offset(0, 8),
//             spreadRadius: 2,
//           ),
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.05),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Material(
//         color: Colors.transparent,
//         borderRadius: BorderRadius.circular(borderRadius),
//         child: InkWell(
//           borderRadius: BorderRadius.circular(borderRadius),
//           onTapDown: (_) => _animationController.forward(),
//           onTapUp: (_) => _animationController.reverse(),
//           onTapCancel: () => _animationController.reverse(),
//           onHover: (hovering) {
//             if (hovering) {
//               _hoverController.forward();
//             } else {
//               _hoverController.reverse();
//             }
//           },
//           child: Padding(
//             padding: EdgeInsets.all(spacing),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 _buildVehicleHeader(),
//                 SizedBox(height: spacing * 0.75),
//                 _buildElegantDivider(),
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

//   /// Build stunning vehicle header with premium typography and status badge
//   Widget _buildVehicleHeader() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topRight,
//           end: Alignment.bottomLeft,
//           colors: [
//             AppColors.primary.withValues(alpha: 0.08),
//             AppColors.primary.withValues(alpha: 0.03),
//           ],
//         ),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(
//           color: AppColors.primary.withValues(alpha: 0.1),
//           width: 1,
//         ),
//       ),
//       child: Row(
//         children: [
//           //const SizedBox(width: 12),
//           // Vehicle icon with enhanced clarity
//           Container(
//             width: 40,
//             height: 40,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [
//                   AppColors.primary,
//                   AppColors.primary.withValues(alpha: 0.8),
//                 ],
//               ),
//               borderRadius: BorderRadius.circular(16),
//               boxShadow: [
//                 BoxShadow(
//                   color: AppColors.primary.withValues(alpha: 0.3),
//                   blurRadius: 8,
//                   offset: const Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: const Center(
//               child: Icon(
//                 Icons.directions_car_rounded,
//                 size: 26,
//                 color: Colors.white,
//                 weight: 600,
//               ),
//             ),
//           ),
//           const SizedBox(width: 12),
         
//           // Vehicle info
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 // Vehicle name with enhanced hierarchy
//                 Text(
//                   widget.vehicle.name,
//                   style: const TextStyle(
//                     fontSize: 17,
//                     fontWeight: FontWeight.w800,
//                     color: AppColors.primaryText,
//                     fontFamily: 'Cairo',
//                     height: 1.2,
//                     letterSpacing: 0.3,
//                   ),
//                   textAlign: TextAlign.right,
//                   textDirection: TextDirection.rtl,
//                   overflow: TextOverflow.ellipsis,
//                   maxLines: 1,
//                 ),
//                 const SizedBox(height: 4),
//                 // Plate number with enhanced clarity
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     Flexible(
//                       child: Text(
//                         widget.vehicle.plateNumber,
//                         style: TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w700,
//                           color: AppColors.primary,
//                           fontFamily: 'Cairo',
//                           letterSpacing: 1.2,
//                           height: 1.0,
//                         ),
//                         overflow: TextOverflow.ellipsis,
//                         maxLines: 1,
//                         textAlign: TextAlign.right,
//                         textDirection: TextDirection.rtl,
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     Container(
//                       padding: const EdgeInsets.all(6),
//                       decoration: BoxDecoration(
//                         color: AppColors.primary.withValues(alpha: 0.12),
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Icon(
//                         Icons.confirmation_number_rounded,
//                         size: 16,
//                         color: AppColors.primary,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//            // Status badge
//           _buildStatusBadge(),
//           const SizedBox(width: 12),
          
//         ],
//       ),
//     );
//   }

//   /// Build stunning status badge with enhanced clarity
//   Widget _buildStatusBadge() {
//     final statusColor = _getStatusColor(widget.vehicle.vehicleStatus);
//     final statusIcon = _getStatusIcon(widget.vehicle.vehicleStatus);

//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             statusColor.withValues(alpha: 0.15),
//             statusColor.withValues(alpha: 0.08),
//           ],
//         ),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           color: statusColor.withValues(alpha: 0.3),
//           width: 1.5,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: statusColor.withValues(alpha: 0.2),
//             blurRadius: 6,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text(
//             statusIcon,
//             style: const TextStyle(
//               fontSize: 15,
//               height: 1.0,
//             ),
//           ),
//           const SizedBox(width: 6),
//           Text(
//             widget.vehicle.vehicleStatus.displayName,
//             style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w800,
//               color: statusColor,
//               fontFamily: 'Cairo',
//               height: 1.1,
//               letterSpacing: 0.1,
//             ),
//             textDirection: TextDirection.rtl,
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }

//   /// Build elegant divider with gradient effect
//   Widget _buildElegantDivider() {
//     return Container(
//       height: 1,
//       margin: const EdgeInsets.symmetric(horizontal: 8),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.centerLeft,
//           end: Alignment.centerRight,
//           colors: [
//             Colors.transparent,
//             AppColors.primary.withValues(alpha: 0.3),
//             AppColors.primary.withValues(alpha: 0.1),
//             Colors.transparent,
//           ],
//           stops: const [0.0, 0.3, 0.7, 1.0],
//         ),
//       ),
//     );
//   }

//   /// Build vehicle details section with modern card design
//   Widget _buildVehicleDetails() {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white.withValues(alpha: 0.7),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(
//           color: AppColors.borderColor.withValues(alpha: 0.3),
//           width: 1,
//         ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           _buildDetailItem(
//             icon: Icons.settings_rounded,
//             label: 'حالة المركبة :',
//             value: widget.vehicle.vehicleStatus.displayName,
//             color: _getStatusColor(widget.vehicle.vehicleStatus),
//           ),
        
//         ],
//       ),
//     );
//   }

//   /// Build individual detail item with enhanced clarity
//   Widget _buildDetailItem({
//     required IconData icon,
//     required String label,
//     required String value,
//     required Color color,
//   }) {
//     return Expanded(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: color.withValues(alpha: 0.1),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Icon(
//               icon,
//               size: 20,
//               color: color,
//               weight: 600,
//             ),
//           ),
//           const SizedBox(height: 6),
//           Text(
//             label,
//             style: const TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w600,
//               color: AppColors.secondaryText,
//               fontFamily: 'Cairo',
//               height: 1.1,
//               letterSpacing: 0.1,
//             ),
//             textAlign: TextAlign.center,
//             textDirection: TextDirection.rtl,
//           ),
//           const SizedBox(height: 2),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 13,
//               fontWeight: FontWeight.w800,
//               color: color,
//               fontFamily: 'Cairo',
//               height: 1.0,
//               letterSpacing: 0.2,
//             ),
//             textAlign: TextAlign.center,
//             textDirection: TextDirection.rtl,
//             overflow: TextOverflow.ellipsis,
//             maxLines: 1,
//           ),
//         ],
//       ),
//     );
//   }

//   /// Build premium action buttons with enhanced animations
//   Widget _buildActionButtons() {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//           colors: [
//             Colors.white.withValues(alpha: 0.8),
//             Colors.white.withValues(alpha: 0.4),
//           ],
//         ),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(
//           color: AppColors.borderColor.withValues(alpha: 0.2),
//           width: 1,
//         ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           // Edit button - Blue
//           if (widget.onEdit != null)
//             _buildPremiumActionButton(
//               icon: Icons.edit_rounded,
//               color: const Color(0xFF2196F3),
//               tooltip: 'تعديل المركبة',
//               onPressed: widget.onEdit!,
//             ),

//           // Info button - Orange
//           if (widget.onInfo != null)
//             _buildPremiumActionButton(
//               icon: Icons.info_rounded,
//               color: const Color(0xFFFF9800),
//               tooltip: 'تفاصيل المركبة',
//               onPressed: widget.onInfo!,
//             ),

//           // Delete button - Red
//           if (widget.onDelete != null)
//             _buildPremiumActionButton(
//               icon: Icons.delete_rounded,
//               color: const Color(0xFFF44336),
//               tooltip: 'حذف المركبة',
//               onPressed: widget.onDelete!,
//             ),
//         ],
//       ),
//     );
//   }

//   /// Build premium action button with enhanced visual clarity
//   Widget _buildPremiumActionButton({
//     required IconData icon,
//     required Color color,
//     required String tooltip,
//     required VoidCallback onPressed,
//   }) {
//     return Tooltip(
//       message: tooltip,
//       textStyle: const TextStyle(
//         fontSize: 12,
//         fontFamily: 'Cairo',
//         color: Colors.white,
//         fontWeight: FontWeight.w600,
//       ),
//       decoration: BoxDecoration(
//         color: Colors.black87,
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Container(
//         width: 48,
//         height: 48,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               color.withValues(alpha: 0.15),
//               color.withValues(alpha: 0.08),
//             ],
//           ),
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(
//             color: color.withValues(alpha: 0.3),
//             width: 1.5,
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: color.withValues(alpha: 0.2),
//               blurRadius: 8,
//               offset: const Offset(0, 4),
//             ),
//             BoxShadow(
//               color: Colors.white.withValues(alpha: 0.8),
//               blurRadius: 4,
//               offset: const Offset(0, -2),
//             ),
//           ],
//         ),
//         child: Material(
//           color: Colors.transparent,
//           borderRadius: BorderRadius.circular(16),
//           child: InkWell(
//             onTap: onPressed,
//             borderRadius: BorderRadius.circular(16),
//             splashColor: color.withValues(alpha: 0.3),
//             highlightColor: color.withValues(alpha: 0.1),
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               child: Center(
//                 child: Icon(
//                   icon,
//                   color: color,
//                   size: 22,
//                   weight: 600,
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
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

//   /// Get status icon based on vehicle status
//   String _getStatusIcon(VehicleStatus status) {
//     switch (status) {
//       case VehicleStatus.inService:
//         return '✅';
//       case VehicleStatus.outOfService:
//         return '⚠️';
//     }
//   }
// }

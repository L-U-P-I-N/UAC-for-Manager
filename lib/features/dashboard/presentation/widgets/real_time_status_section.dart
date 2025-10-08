// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
// import 'package:united_accredited_company_manager_app/core/utility/responsive_text.dart';

// import '../controllers/dashboard_controller.dart';

// /// Real-time Status Section for Dashboard
// /// Lightweight KPIs focused on current status, not detailed analytics
// class RealTimeStatusSection extends StatelessWidget {
//   const RealTimeStatusSection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<DashboardController>();
//     final double titleFontSize = ResponsiveHelper.getResponsiveFontSize(
//       context,
//       18,
//     );
//     final bool isMobile = ResponsiveHelper.isMobile(context);

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // Section title
//         ResponsiveText(
//           'الحالة الحالية',
//           baseFontSize: titleFontSize,
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//             fontFamily: 'Cairo',
//           ),
//           textDirection: TextDirection.rtl,
//         ),
//         const SizedBox(height: 12),

//         // Status cards
//         Card(
//           elevation: 4,
//           shadowColor: AppColors.primary.withValues(alpha: 0.1),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 // Quick status overview
//                 Row(
//                   children: [
//                     Icon(
//                       Icons.dashboard_rounded,
//                       color: AppColors.primary,
//                       size: 20,
//                     ),
//                     const SizedBox(width: 8),
//                     const Text(
//                       'نظرة سريعة',
//                       style: TextStyle(
//                         fontWeight: FontWeight.w600,
//                         fontFamily: 'Cairo',
//                         fontSize: 14,
//                       ),
//                       textDirection: TextDirection.rtl,
//                     ),
//                     const Spacer(),
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 8,
//                         vertical: 4,
//                       ),
//                       decoration: BoxDecoration(
//                         color: AppColors.success.withValues(alpha: 0.1),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Container(
//                             width: 6,
//                             height: 6,
//                             decoration: BoxDecoration(
//                               color: AppColors.success,
//                               shape: BoxShape.circle,
//                             ),
//                           ),
//                           const SizedBox(width: 4),
//                           const Text(
//                             'مباشر',
//                             style: TextStyle(
//                               fontFamily: 'Cairo',
//                               fontSize: 10,
//                               fontWeight: FontWeight.w500,
//                               color: AppColors.success,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 16),

//                 // Status metrics grid
//                 isMobile
//                     ? _buildMobileLayout(controller)
//                     : _buildDesktopLayout(controller),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   /// Builds mobile layout (2x2 grid)
//   Widget _buildMobileLayout(DashboardController controller) {
//     return Column(
//       children: [
//         Row(
//           children: [
//             Expanded(
//               child: _buildStatusMetric(
//                 'المهام النشطة',
//                 controller.inProgressTasks.value.toString(),
//                 Icons.assignment_rounded,
//                 AppColors.primary,
//                 'قيد التنفيذ',
//               ),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: _buildStatusMetric(
//                 'الموظفين المتصلين',
//                 controller.activeEmployees.value.toString(),
//                 Icons.people_rounded,
//                 AppColors.success,
//                 'متصل الآن',
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 12),
//         Row(
//           children: [
//             Expanded(
//               child: _buildStatusMetric(
//                 'المركبات المتاحة',
//                 controller.availableVehicles.value.toString(),
//                 Icons.directions_car_rounded,
//                 AppColors.warning,
//                 'جاهزة للاستخدام',
//               ),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: _buildStatusMetric(
//                 'التنبيهات',
//                 controller.maintenanceAlerts.value.toString(),
//                 Icons.notifications_rounded,
//                 controller.maintenanceAlerts.value > 0
//                     ? AppColors.error
//                     : AppColors.success,
//                 controller.maintenanceAlerts.value > 0
//                     ? 'تحتاج انتباه'
//                     : 'لا توجد تنبيهات',
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   /// Builds desktop layout (4 columns)
//   Widget _buildDesktopLayout(DashboardController controller) {
//     return Row(
//       children: [
//         Expanded(
//           child: _buildStatusMetric(
//             'المهام النشطة',
//             controller.inProgressTasks.value.toString(),
//             Icons.assignment_rounded,
//             AppColors.primary,
//             'قيد التنفيذ',
//           ),
//         ),
//         const SizedBox(width: 16),
//         Expanded(
//           child: _buildStatusMetric(
//             'الموظفين المتصلين',
//             controller.activeEmployees.value.toString(),
//             Icons.people_rounded,
//             AppColors.success,
//             'متصل الآن',
//           ),
//         ),
//         const SizedBox(width: 16),
//         Expanded(
//           child: _buildStatusMetric(
//             'المركبات المتاحة',
//             controller.availableVehicles.value.toString(),
//             Icons.directions_car_rounded,
//             AppColors.warning,
//             'جاهزة للاستخدام',
//           ),
//         ),
//         const SizedBox(width: 16),
//         Expanded(
//           child: _buildStatusMetric(
//             'التنبيهات',
//             controller.maintenanceAlerts.value.toString(),
//             Icons.notifications_rounded,
//             controller.maintenanceAlerts.value > 0
//                 ? AppColors.error
//                 : AppColors.success,
//             controller.maintenanceAlerts.value > 0
//                 ? 'تحتاج انتباه'
//                 : 'لا توجد تنبيهات',
//           ),
//         ),
//       ],
//     );
//   }

//   /// Builds individual status metric
//   // ... الكود السابق ...

//   Widget _buildStatusMetric(
//     String title,
//     String value,
//     IconData icon,
//     Color color,
//     String status,
//   ) {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.05),
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: color.withOpacity(0.2)),
//       ),
//       child: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(6),
//             decoration: BoxDecoration(
//               color: color.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(6),
//             ),
//             child: Icon(icon, color: color, size: 18),
//           ),

//           const SizedBox(height: 8),

//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: color,
//               fontFamily: 'Cairo',
//             ),
//           ),

//           const SizedBox(height: 4),

//           Text(
//             title,
//             style: const TextStyle(
//               fontSize: 11,
//               fontWeight: FontWeight.w500,
//               fontFamily: 'Cairo',
//             ),
//             textAlign: TextAlign.center,
//             textDirection: TextDirection.rtl,
//             maxLines: 2,
//             overflow: TextOverflow.ellipsis,
//           ),

//           const SizedBox(height: 6),

//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//             decoration: BoxDecoration(
//               color: color.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Text(
//               status,
//               style: TextStyle(
//                 fontSize: 9,
//                 fontWeight: FontWeight.w500,
//                 color: color,
//                 fontFamily: 'Cairo',
//               ),
//               textAlign: TextAlign.center,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

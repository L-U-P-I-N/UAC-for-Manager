// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
// import 'package:united_accredited_company_manager_app/core/utility/responsive_text.dart';

// import '../controllers/dashboard_controller.dart';

// /// Critical Alerts Section for Dashboard
// /// Shows only urgent items that need immediate attention
// class CriticalAlertsSection extends StatelessWidget {
//   const CriticalAlertsSection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<DashboardController>();
//     final double titleFontSize = ResponsiveHelper.getResponsiveFontSize(context, 18);

//     return Obx(() {
//       if (controller.criticalAlerts.isEmpty) {
//         return _buildNoAlertsCard();
//       }

//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           ResponsiveText(
//             'تنبيهات هامة',
//             baseFontSize: titleFontSize,
//             style: const TextStyle(
//               fontWeight: FontWeight.bold,
//               fontFamily: 'Cairo',
//             ),
//             textDirection: TextDirection.rtl,
//           ),
//           const SizedBox(height: 12),

//           ...controller.criticalAlerts.map((alert) => Padding(
//             padding: const EdgeInsets.only(bottom: 8),
//             child: _buildAlertCard(alert),
//           )),
//         ],
//       );
//     });
//   }

//   Widget _buildNoAlertsCard() {
//     return Card(
//       elevation: 2,
//       shadowColor: AppColors.success.withValues(alpha: 0.1),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(12),
//           gradient: LinearGradient(
//             colors: [Colors.white, AppColors.success.withValues(alpha: 0.05)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: AppColors.success.withValues(alpha: 0.1),
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Icon(Icons.check_circle_rounded, color: AppColors.success, size: 24),
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'لا توجد تنبيهات هامة',
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontFamily: 'Cairo',
//                       fontSize: 16,
//                     ),
//                     textDirection: TextDirection.rtl,
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     'جميع الأنظمة تعمل بشكل طبيعي',
//                     style: TextStyle(
//                       color: AppColors.secondaryText,
//                       fontFamily: 'Cairo',
//                       fontSize: 12,
//                     ),
//                     textDirection: TextDirection.rtl,
//                   ),
//                 ],
//               ),
//             ),
//             Icon(Icons.sentiment_satisfied_rounded, color: AppColors.success, size: 20),
//           ],
//         ),
//       ),
//     );
//   }

//   // ... الكود السابق ...

// Widget _buildAlertCard(Map<String, dynamic> alert) {
//   final Color alertColor = Color(alert['color']);
//   final bool isHighPriority = alert['priority'] == 'high';

//   return Card(
//     elevation: isHighPriority ? 6 : 4,
//     shadowColor: alertColor.withOpacity(0.2),
//     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//     child: InkWell(
//       onTap: () => _handleAlertAction(alert),
//       borderRadius: BorderRadius.circular(12),
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(12),
//           gradient: LinearGradient(
//             colors: [Colors.white, alertColor.withOpacity(0.05)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           border: isHighPriority ? Border.all(color: alertColor.withOpacity(0.3), width: 1.5) : null,
//         ),
//         child: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(10),
//               decoration: BoxDecoration(
//                 color: alertColor.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(10),
//                 border: Border.all(color: alertColor.withOpacity(0.3)),
//               ),
//               child: Icon(alert['icon'], color: alertColor, size: 24),
//             ),
            
//             const SizedBox(width: 16),
            
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Text(
//                           alert['title'],
//                           style: const TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontFamily: 'Cairo',
//                             fontSize: 14,
//                           ),
//                           textDirection: TextDirection.rtl,
//                         ),
//                       ),
//                       Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                         decoration: BoxDecoration(
//                           color: alertColor,
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Text(
//                           alert['count'].toString(),
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 12,
//                             fontWeight: FontWeight.bold,
//                             fontFamily: 'Cairo',
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 6),
//                   Row(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                         decoration: BoxDecoration(
//                           color: alertColor.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Text(
//                           isHighPriority ? 'عاجل' : 'متوسط',
//                           style: TextStyle(
//                             fontSize: 10,
//                             fontWeight: FontWeight.w500,
//                             color: alertColor,
//                             fontFamily: 'Cairo',
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 8),
//                       Text(
//                         'انقر للتفاصيل',
//                         style: TextStyle(
//                           fontSize: 11,
//                           color: AppColors.secondaryText,
//                           fontFamily: 'Cairo',
//                         ),
//                         textDirection: TextDirection.rtl,
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
            
//             Icon(Icons.arrow_forward_ios_rounded, color: alertColor, size: 16),
//           ],
//         ),
//       ),
//     ),
//   );
// }

//   void _handleAlertAction(Map<String, dynamic> alert) {
//     final controller = Get.find<DashboardController>();
    
//     switch (alert['action']) {
//       case 'view_tasks':
//         Get.toNamed('/task-management');
//         break;
//       case 'view_maintenance':
//         controller.handleQuickAction('maintenance');
//         break;
//       case 'view_employees':
//         Get.toNamed('/employee-management');
//         break;
//       default:
//         Get.snackbar(
//           'تنبيه',
//           alert['title'],
//           snackPosition: SnackPosition.BOTTOM,
//           backgroundColor: Color(alert['color']).withValues(alpha: 0.1),
//           colorText: Color(alert['color']),
//         );
//     }
//   }
// }

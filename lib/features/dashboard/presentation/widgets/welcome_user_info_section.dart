// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
// import 'package:united_accredited_company_manager_app/core/utility/responsive_text.dart';

// import '../controllers/dashboard_controller.dart';

// /// Welcome & User Info Section for Dashboard
// class WelcomeUserInfoSection extends StatelessWidget {
//   const WelcomeUserInfoSection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<DashboardController>();
//     final double titleFontSize = ResponsiveHelper.getResponsiveFontSize(context, 24);
//     final double subtitleFontSize = ResponsiveHelper.getResponsiveFontSize(context, 16);
//     final double padding = ResponsiveHelper.getResponsivePadding(context);

//     return Card(
//       elevation: 6,
//       shadowColor: AppColors.primary.withValues(alpha: 0.2),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(16),
//           gradient: LinearGradient(
//             colors: [
//               Colors.white,
//               AppColors.primary.withValues(alpha: 0.05),
//             ],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: Padding(
//           padding: EdgeInsets.all(padding),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Main welcome section
//               Row(
//                 children: [
//                   // User avatar with enhanced styling
//                   Container(
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(
//                         color: AppColors.primary.withValues(alpha: 0.3),
//                         width: 3,
//                       ),
//                       boxShadow: [
//                         BoxShadow(
//                           color: AppColors.primary.withValues(alpha: 0.2),
//                           blurRadius: 8,
//                           offset: const Offset(0, 4),
//                         ),
//                       ],
//                     ),
//                     child: CircleAvatar(
//                       backgroundImage: const AssetImage('assets/images/logo2.png'),
//                       radius: ResponsiveHelper.getValue(context, 35, 40, 45),
//                       backgroundColor: Colors.white,
//                     ),
//                   ),
                  
//                   const SizedBox(width: 16),
                  
//                   // Welcome text and user info
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Welcome message
//                         Obx(() => ResponsiveText(
//                           'مرحباً، ${controller.managerName.value}',
//                           baseFontSize: titleFontSize,
//                           style: const TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontFamily: 'Cairo',
//                           ),
//                           textDirection: TextDirection.rtl,
//                         )),
                        
//                         const SizedBox(height: 4),
                        
//                         // User role
//                         Obx(() => ResponsiveText(
//                           controller.managerRole.value,
//                           baseFontSize: subtitleFontSize,
//                           style: TextStyle(
//                             color: AppColors.primary,
//                             fontWeight: FontWeight.w600,
//                             fontFamily: 'Cairo',
//                           ),
//                           textDirection: TextDirection.rtl,
//                         )),
                        
//                         const SizedBox(height: 8),
                        
//                         // Current date
//                         Container(
//                           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                           decoration: BoxDecoration(
//                             color: AppColors.primary.withValues(alpha: 0.1),
//                             borderRadius: BorderRadius.circular(20),
//                             border: Border.all(
//                               color: AppColors.primary.withValues(alpha: 0.3),
//                             ),
//                           ),
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Icon(
//                                 Icons.calendar_today_rounded,
//                                 size: 16,
//                                 color: AppColors.primary,
//                               ),
//                               const SizedBox(width: 6),
//                               Obx(() => ResponsiveText(
//                                 controller.currentDate.value,
//                                 baseFontSize: 12,
//                                 style: TextStyle(
//                                   color: AppColors.primary,
//                                   fontWeight: FontWeight.w500,
//                                   fontFamily: 'Cairo',
//                                 ),
//                                 textDirection: TextDirection.rtl,
//                               )),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
                  
//                   // Status indicator
//                   Container(
//                     padding: const EdgeInsets.all(12),
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: AppColors.primaryGradient,
//                       ),
//                       borderRadius: BorderRadius.circular(12),
//                       boxShadow: [
//                         BoxShadow(
//                           color: AppColors.primary.withValues(alpha: 0.3),
//                           blurRadius: 8,
//                           offset: const Offset(0, 4),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       children: [
//                         const Icon(
//                           Icons.verified_user_rounded,
//                           color: Colors.white,
//                           size: 24,
//                         ),
//                         const SizedBox(height: 4),
//                         const Text(
//                           'متصل',
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 10,
//                             fontWeight: FontWeight.bold,
//                             fontFamily: 'Cairo',
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
              
//               const SizedBox(height: 20),
              
//               // Quick stats overview
//               Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: AppColors.cardBackground,
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(
//                     color: AppColors.borderColor.withValues(alpha: 0.2),
//                   ),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Section header
//                     Row(
//                       children: [
//                         Icon(
//                           Icons.dashboard_rounded,
//                           color: AppColors.primary,
//                           size: 18,
//                         ),
//                         const SizedBox(width: 8),
//                         ResponsiveText(
//                           'نظرة سريعة',
//                           baseFontSize: 14,
//                           style: const TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontFamily: 'Cairo',
//                           ),
//                           textDirection: TextDirection.rtl,
//                         ),
//                       ],
//                     ),
                    
//                     const SizedBox(height: 12),
                    
//                     // Quick stats grid
//                     Row(
//                       children: [
//                         Expanded(
//                           child: _buildQuickStat(
//                             'المهام المكتملة',
//                             controller.completedTasks.value.toString(),
//                             '${controller.completionPercentage.toStringAsFixed(1)}%',
//                             Icons.check_circle_rounded,
//                             AppColors.success,
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: _buildQuickStat(
//                             'الموظفين النشطين',
//                             controller.activeEmployees.value.toString(),
//                             '${controller.activeEmployeePercentage.toStringAsFixed(1)}%',
//                             Icons.people_rounded,
//                             AppColors.primary,
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: _buildQuickStat(
//                             'المركبات المتاحة',
//                             controller.availableVehicles.value.toString(),
//                             '${controller.availableVehiclePercentage.toStringAsFixed(1)}%',
//                             Icons.directions_car_rounded,
//                             AppColors.warning,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   /// Builds quick stat widget
//   // ... الكود السابق ...

// Widget _buildQuickStat(
//   String label,
//   String value,
//   String percentage,
//   IconData icon,
//   Color color,
// ) {
//   return Container(
//     padding: const EdgeInsets.all(12),
//     decoration: BoxDecoration(
//       color: color.withOpacity(0.1),
//       borderRadius: BorderRadius.circular(8),
//       border: Border.all(
//         color: color.withOpacity(0.3),
//       ),
//     ),
//     child: Column(
//       children: [
//         Icon(
//           icon,
//           color: color,
//           size: 20,
//         ),
//         const SizedBox(height: 6),
//         Text(
//           value,
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//             color: color,
//             fontFamily: 'Cairo',
//           ),
//         ),
//         const SizedBox(height: 2),
//         Text(
//           label,
//           style: const TextStyle(
//             fontSize: 10,
//             fontFamily: 'Cairo',
//           ),
//           textAlign: TextAlign.center,
//           textDirection: TextDirection.rtl,
//         ),
//         const SizedBox(height: 4),
//         Text(
//           percentage,
//           style: TextStyle(
//             fontSize: 10,
//             fontWeight: FontWeight.w600,
//             color: color,
//             fontFamily: 'Cairo',
//           ),
//         ),
//       ],
//     ),
//   );
// }
// }

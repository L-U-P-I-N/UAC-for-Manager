// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
// import 'package:united_accredited_company_manager_app/core/utility/responsive_text.dart';

// import '../controllers/dashboard_controller.dart';

// /// Quick Action Shortcuts Section for Dashboard
// class QuickActionShortcutsSection extends StatelessWidget {
//   const QuickActionShortcutsSection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<DashboardController>();
//     final double titleFontSize = ResponsiveHelper.getResponsiveFontSize(context, 20);
//     final bool isMobile = ResponsiveHelper.isMobile(context);

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // Section title
//         ResponsiveText(
//           'الإجراءات السريعة',
//           baseFontSize: titleFontSize,
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//             fontFamily: 'Cairo',
//           ),
//           textDirection: TextDirection.rtl,
//         ),
//         const SizedBox(height: 16),

//         // Quick actions grid
//         Obx(() => isMobile
//             ? _buildMobileLayout(controller.quickActions)
//             : _buildDesktopLayout(controller.quickActions)),
//       ],
//     );
//   }

//   /// Builds mobile layout (2 columns)
//   Widget _buildMobileLayout(List<Map<String, dynamic>> actions) {
//     return GridView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         childAspectRatio: 1.1,
//         crossAxisSpacing: 12,
//         mainAxisSpacing: 12,
//       ),
//       itemCount: actions.length,
//       itemBuilder: (context, index) {
//         final action = actions[index];
//         return _buildQuickActionCard(
//           action['title'],
//           action['subtitle'],
//           action['icon'],
//           Color(action['color']),
//           action['route'],
//         );
//       },
//     );
//   }

//   /// Builds desktop layout (3 columns)
//   Widget _buildDesktopLayout(List<Map<String, dynamic>> actions) {
//     return GridView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: ResponsiveHelper.isTablet(Get.context!) ? 2 : 3,
//         childAspectRatio: 1.2,
//         crossAxisSpacing: 16,
//         mainAxisSpacing: 16,
//       ),
//       itemCount: actions.length,
//       itemBuilder: (context, index) {
//         final action = actions[index];
//         return _buildQuickActionCard(
//           action['title'],
//           action['subtitle'],
//           action['icon'],
//           Color(action['color']),
//           action['route'],
//         );
//       },
//     );
//   }

//   /// Builds individual quick action card
//   Widget _buildQuickActionCard(
//     String title,
//     String subtitle,
//     IconData icon,
//     Color color,
//     String route,
//   ) {
//     final controller = Get.find<DashboardController>();
    
//     return Card(
//       elevation: 6,
//       shadowColor: color.withValues(alpha: 0.2),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: InkWell(
//         onTap: () => controller.handleQuickAction(route),
//         borderRadius: BorderRadius.circular(16),
//         child: Container(
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(16),
//             gradient: LinearGradient(
//               colors: [
//                 Colors.white,
//                 color.withValues(alpha: 0.05),
//               ],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.all(20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Icon with background
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [
//                         color,
//                         color.withValues(alpha: 0.8),
//                       ],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                     borderRadius: BorderRadius.circular(12),
//                     boxShadow: [
//                       BoxShadow(
//                         color: color.withValues(alpha: 0.3),
//                         blurRadius: 8,
//                         offset: const Offset(0, 4),
//                       ),
//                     ],
//                   ),
//                   child: Icon(
//                     icon,
//                     color: Colors.white,
//                     size: 28,
//                   ),
//                 ),
                
//                 const SizedBox(height: 16),
                
//                 // Title
//                 ResponsiveText(
//                   title,
//                   baseFontSize: 16,
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontFamily: 'Cairo',
//                   ),
//                   textDirection: TextDirection.rtl,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                 ),
                
//                 const SizedBox(height: 8),
                
//                 // Subtitle
//                 Expanded(
//                   child: ResponsiveText(
//                     subtitle,
//                     baseFontSize: 12,
//                     style: TextStyle(
//                       color: AppColors.secondaryText,
//                       fontFamily: 'Cairo',
//                     ),
//                     textDirection: TextDirection.rtl,
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ),
                
//                 const SizedBox(height: 12),
                
//                 // Action indicator
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                       decoration: BoxDecoration(
//                         color: color.withValues(alpha: 0.1),
//                         borderRadius: BorderRadius.circular(12),
//                         border: Border.all(
//                           color: color.withValues(alpha: 0.3),
//                         ),
//                       ),
//                       child: Text(
//                         'انقر للوصول',
//                         style: TextStyle(
//                           fontSize: 10,
//                           fontWeight: FontWeight.w500,
//                           color: color,
//                           fontFamily: 'Cairo',
//                         ),
//                       ),
//                     ),
//                     Icon(
//                       Icons.arrow_forward_ios_rounded,
//                       color: color,
//                       size: 16,
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

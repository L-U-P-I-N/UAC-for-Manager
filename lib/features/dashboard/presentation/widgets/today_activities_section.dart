// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
// import 'package:united_accredited_company_manager_app/core/utility/responsive_text.dart';
// import 'package:united_accredited_company_manager_app/features/activity_log/presentation/controllers/activity_log_controller.dart';
// import 'package:united_accredited_company_manager_app/features/activity_log/presentation/widgets/activity_log_item.dart';

// /// Today's Activities Section for Dashboard
// /// Shows only today's activities, not full history (that's for Reports)
// class TodayActivitiesSection extends StatelessWidget {
//   const TodayActivitiesSection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final activityController = Get.put(ActivityLogController(), permanent: true);
//     final double titleFontSize = ResponsiveHelper.getResponsiveFontSize(context, 18);

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             ResponsiveText(
//               'أنشطة اليوم',
//               baseFontSize: titleFontSize,
//               style: const TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontFamily: 'Cairo',
//               ),
//               textDirection: TextDirection.rtl,
//             ),
//             const Spacer(),
//             TextButton.icon(
//               onPressed: () => Get.toNamed('/activity-log'),
//               icon: const Icon(Icons.history_edu_rounded, size: 16),
//               label: const Text(
//                 'عرض سجل الأنشطة الكامل',
//                 style: TextStyle(fontFamily: 'Cairo', fontSize: 12),
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 12),

//         Card(
//           elevation: 4,
//           shadowColor: AppColors.primary.withValues(alpha: 0.1),
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Icon(Icons.today_rounded, color: AppColors.primary, size: 20),
//                     const SizedBox(width: 8),
//                     Text(
//                       'اليوم - ${DateTime.now().day}/${DateTime.now().month}',
//                       style: const TextStyle(
//                         fontWeight: FontWeight.w600,
//                         fontFamily: 'Cairo',
//                         fontSize: 14,
//                       ),
//                       textDirection: TextDirection.rtl,
//                     ),
//                     const Spacer(),
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                       decoration: BoxDecoration(
//                         color: AppColors.info.withValues(alpha: 0.1),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Obx(() => Text(
//                         '${activityController.todayActivities.length} نشاط',
//                         style: TextStyle(
//                           fontFamily: 'Cairo',
//                           fontSize: 10,
//                           fontWeight: FontWeight.w500,
//                           color: AppColors.info,
//                         ),
//                       )),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 16),

//                 Obx(() {
//                   if (activityController.todayActivities.isEmpty) {
//                     return _buildNoActivitiesWidget();
//                   }

//                   return Column(
//                     children: activityController.todayActivities.map((activity) {
//                       final isLast = activityController.todayActivities.indexOf(activity) ==
//                           activityController.todayActivities.length - 1;
//                       return ActivityLogItem(
//                         activity: activity,
//                         isCompact: true,
//                         showTimeline: true,
//                         isLast: isLast,
//                       );
//                     }).toList(),
//                   );
//                 }),

//                 const SizedBox(height: 12),

//                 // Quick action to view full activity log
//                 SizedBox(
//                   width: double.infinity,
//                   child: OutlinedButton.icon(
//                     onPressed: () => Get.toNamed('/activity-log'),
//                     icon: const Icon(Icons.history_edu_rounded, size: 16),
//                     label: const Text(
//                       'عرض سجل الأنشطة الكامل',
//                       style: TextStyle(fontFamily: 'Cairo'),
//                     ),
//                     style: OutlinedButton.styleFrom(
//                       foregroundColor: AppColors.primary,
//                       side: BorderSide(color: AppColors.primary.withValues(alpha: 0.3)),
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildNoActivitiesWidget() {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: AppColors.cardBackground,
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: AppColors.borderColor.withValues(alpha: 0.2)),
//       ),
//       child: Column(
//         children: [
//           Icon(
//             Icons.event_available_rounded,
//             color: AppColors.secondaryText,
//             size: 32,
//           ),
//           const SizedBox(height: 8),
//           const Text(
//             'لا توجد أنشطة اليوم',
//             style: TextStyle(
//               fontFamily: 'Cairo',
//               fontWeight: FontWeight.w500,
//               fontSize: 14,
//             ),
//             textDirection: TextDirection.rtl,
//           ),
//           const SizedBox(height: 4),
//           Text(
//             'ستظهر الأنشطة هنا عند حدوثها',
//             style: TextStyle(
//               fontFamily: 'Cairo',
//               color: AppColors.secondaryText,
//               fontSize: 12,
//             ),
//             textDirection: TextDirection.rtl,
//           ),
//         ],
//       ),
//     );
//   }


// }

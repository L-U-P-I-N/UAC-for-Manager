// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import 'package:united_accredited_company_manager_app/core/theme/app_styles.dart';
// import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
// import 'package:united_accredited_company_manager_app/core/utility/responsive_layout.dart';
// import 'package:united_accredited_company_manager_app/core/utility/responsive_text.dart';

// /// Professional success dialog for employee operations following Clean Architecture
// /// Provides animated success feedback with auto-close functionality
// class EmployeeSuccessDialog extends StatefulWidget {
//   final String title;
//   final String message;
//   final IconData icon;
//   final Duration autoCloseDuration;
//   final VoidCallback? onClose;

//   const EmployeeSuccessDialog({
//     super.key,
//     required this.title,
//     required this.message,
//     this.icon = Icons.check_circle,
//     this.autoCloseDuration = const Duration(seconds: 3),
//     this.onClose,
//   });

//   @override
//   State<EmployeeSuccessDialog> createState() => _EmployeeSuccessDialogState();
// }

// class _EmployeeSuccessDialogState extends State<EmployeeSuccessDialog>
//     with TickerProviderStateMixin {
//   late AnimationController _scaleController;
//   late AnimationController _fadeController;
//   late Animation<double> _scaleAnimation;
//   late Animation<double> _fadeAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _initializeAnimations();
//     _startAnimations();
//     _scheduleAutoClose();
//   }

//   void _initializeAnimations() {
//     _scaleController = AnimationController(
//       duration: const Duration(milliseconds: 600),
//       vsync: this,
//     );

//     _fadeController = AnimationController(
//       duration: const Duration(milliseconds: 400),
//       vsync: this,
//     );

//     _scaleAnimation = Tween<double>(
//       begin: 0.0,
//       end: 1.0,
//     ).animate(CurvedAnimation(
//       parent: _scaleController,
//       curve: Curves.elasticOut,
//     ));

//     _fadeAnimation = Tween<double>(
//       begin: 0.0,
//       end: 1.0,
//     ).animate(CurvedAnimation(
//       parent: _fadeController,
//       curve: Curves.easeInOut,
//     ));
//   }

//   void _startAnimations() {
//     _fadeController.forward();
//     Future.delayed(const Duration(milliseconds: 100), () {
//       if (mounted) {
//         _scaleController.forward();
//       }
//     });
//   }

//   void _scheduleAutoClose() {
//     Future.delayed(widget.autoCloseDuration, () {
//       if (mounted) {
//         _closeDialog();
//       }
//     });
//   }

//   void _closeDialog() {
//     HapticFeedback.lightImpact();
//     Get.back();
//     widget.onClose?.call();
//   }

//   @override
//   void dispose() {
//     _scaleController.dispose();
//     _fadeController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final spacing = AppStyles.getSpacing(context);
//     final borderRadius = ResponsiveHelper.getValue(context, 20, 24, 28);

//     return Dialog(
//       backgroundColor: Colors.transparent,
//       elevation: 0,
//       child: FadeTransition(
//         opacity: _fadeAnimation,
//         child: Container(
//           constraints: BoxConstraints(
//             maxWidth: ResponsiveHelper.getValue(context, 320, 360, 400),
//           ),
//           decoration: BoxDecoration(
//             color: AppColors.white,
//             borderRadius: BorderRadius.circular(borderRadius),
//             boxShadow: [
//               BoxShadow(
//                 color: AppColors.shadowColor.withValues(alpha: 0.3),
//                 blurRadius: 20,
//                 offset: const Offset(0, 10),
//               ),
//             ],
//           ),
//           child: Padding(
//             padding: EdgeInsets.all(spacing * 2),
//             child: ResponsiveLayout.column(
//               context: context,
//               direction: ResponsiveHelper.getTextDirection(),
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // Animated Success Icon
//                 _buildAnimatedIcon(context),
                
//                 SizedBox(height: spacing * 1.5),
                
//                 // Success Title
//                 ResponsiveText(
//                   widget.title,
//                   style: AppStyles.getHeadingStyle(context).copyWith(
//                     fontWeight: FontWeight.bold,
//                     color: AppColors.success,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
                
//                 SizedBox(height: spacing),
                
//                 // Success Message
//                 ResponsiveText(
//                   widget.message,
//                   style: AppStyles.getBodyStyle(context).copyWith(
//                     color: AppColors.secondaryText,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
                
//                 SizedBox(height: spacing * 1.5),
                
//                 // Auto-close indicator
//                 _buildAutoCloseIndicator(context),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildAnimatedIcon(BuildContext context) {
//     final iconSize = ResponsiveHelper.getValue(context, 60, 70, 80);
    
//     return ScaleTransition(
//       scale: _scaleAnimation,
//       child: Container(
//         width: iconSize,
//         height: iconSize,
//         decoration: BoxDecoration(
//           color: AppColors.success.withValues(alpha: 0.1),
//           shape: BoxShape.circle,
//           border: Border.all(
//             color: AppColors.success.withValues(alpha: 0.3),
//             width: 2,
//           ),
//         ),
//         child: Icon(
//           widget.icon,
//           size: iconSize * 0.6,
//           color: AppColors.success,
//         ),
//       ),
//     );
//   }

//   Widget _buildAutoCloseIndicator(BuildContext context) {
//     final spacing = AppStyles.getSpacing(context);
    
//     return ResponsiveLayout.row(
//       context: context,
//       direction: ResponsiveHelper.getTextDirection(),
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Icon(
//           Icons.access_time,
//           size: ResponsiveHelper.getValue(context, 14, 16, 18),
//           color: AppColors.secondaryText,
//         ),
        
//         SizedBox(width: spacing * 0.5),
        
//         ResponsiveText(
//           'auto_close_in_seconds'.tr,
//           style: AppStyles.getCaptionStyle(context).copyWith(
//             color: AppColors.secondaryText,
//           ),
//         ),
//       ],
//     );
//   }
// }

// /// Helper functions for different success scenarios

// /// Show employee added success dialog
// void showEmployeeAddedSuccess({
//   required BuildContext context,
//   required String employeeName,
//   VoidCallback? onClose,
// }) {
//   HapticFeedback.mediumImpact();
//   Get.dialog(
//     EmployeeSuccessDialog(
//       title: 'employee_added'.tr,
//       message: 'employee_added_message'.trParams({'name': employeeName}),
//       icon: Icons.person_add,
//       onClose: onClose,
//     ),
//     barrierDismissible: false,
//   );
// }

// /// Show employee updated success dialog
// void showEmployeeUpdatedSuccess({
//   required BuildContext context,
//   required String employeeName,
//   VoidCallback? onClose,
// }) {
//   HapticFeedback.mediumImpact();
//   Get.dialog(
//     EmployeeSuccessDialog(
//       title: 'employee_updated'.tr,
//       message: 'employee_updated_message'.trParams({'name': employeeName}),
//       icon: Icons.edit,
//       onClose: onClose,
//     ),
//     barrierDismissible: false,
//   );
// }

// /// Show employee deleted success dialog
// void showEmployeeDeletedSuccess({
//   required BuildContext context,
//   required String employeeName,
//   VoidCallback? onClose,
// }) {
//   HapticFeedback.mediumImpact();
//   Get.dialog(
//     EmployeeSuccessDialog(
//       title: 'employee_deleted'.tr,
//       message: 'employee_deleted_message'.trParams({'name': employeeName}),
//       icon: Icons.delete,
//       onClose: onClose,
//     ),
//     barrierDismissible: false,
//   );
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import '../../../../../theme/app_colors.dart';

import '../../../../core/utility/responsive_helper.dart';
import '../../../../core/utility/responsive_padding.dart';

void showSuccessEmployeeAdded(BuildContext context) {
  // عرض رسالة النجاح مع الرسوم المتحركة المحترفة
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      return AnimatedSuccessDialog(parentContext: context);
    },
  );
}

class AnimatedSuccessDialog extends StatefulWidget {
  final BuildContext parentContext;

  const AnimatedSuccessDialog({
    super.key,
    required this.parentContext,
  });

  @override
  State<AnimatedSuccessDialog> createState() => _AnimatedSuccessDialogState();
}

class _AnimatedSuccessDialogState extends State<AnimatedSuccessDialog>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _fadeController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize animation controllers
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    // Create animations with professional curves
    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    // Start animation sequence
    _startAnimationSequence();
  }

  void _startAnimationSequence() async {
    // Provide haptic feedback for success
    HapticFeedback.mediumImpact();

    // Start fade animation first
    _fadeController.forward();

    // Delay scale animation slightly for staggered effect
    await Future.delayed(const Duration(milliseconds: 100));
    _scaleController.forward();

    // Auto-close dialog after 2.5 seconds
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) {
        _closeDialog();
      }
    });
  }

  void _closeDialog() {
    // Close current dialog only (AddEmployeeForm is already closed)
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = ResponsiveHelper.getResponsiveSpacing(context);
    final borderRadius = ResponsiveHelper.getResponsiveBorderRadius(context);

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(borderRadius),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor.withValues(alpha: 0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ResponsivePadding(
            mobilePadding: EdgeInsets.all(spacing * 1.5),
            tabletPadding: EdgeInsets.all(spacing * 2),
            desktopPadding: EdgeInsets.all(spacing * 2.5),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildAnimatedCheckmark(),
                SizedBox(height: spacing * 1.5),
                _buildSuccessMessage(context),
                SizedBox(height: spacing),
                _buildAutoCloseIndicator(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Build animated checkmark with professional scaling
  Widget _buildAnimatedCheckmark() {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: AppColors.successGradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.success.withValues(alpha: 0.3),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: const Icon(
          Icons.check_rounded,
          color: AppColors.white,
          size: 40,
        ),
      ),
    );
  }

  /// Build the success message with Arabic text
  Widget _buildSuccessMessage(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Column(
        children: [
          const Text(
            'تمت إضافة الموظف بنجاح!',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryText,
              fontFamily: 'Cairo',
            ),
            textAlign: TextAlign.center,
            textDirection: TextDirection.rtl,
          ),
          const SizedBox(height: 8),
          Text(
            'تم حفظ الموظف في قائمة الموظفين',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.secondaryText,
              fontFamily: 'Cairo',
            ),
            textAlign: TextAlign.center,
            textDirection: TextDirection.rtl,
          ),
        ],
      ),
    );
  }

  /// Build auto-close indicator
  Widget _buildAutoCloseIndicator() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.timer_outlined,
            size: 16,
            color: AppColors.secondaryText,
          ),
          const SizedBox(width: 6),
          Text(
            'سيتم الإغلاق تلقائياً',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.secondaryText,
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }
}

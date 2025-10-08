import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';

void showTaskDeleteConfirmation(BuildContext context, String taskTitle, VoidCallback onConfirm) {
  // Provide haptic feedback
  HapticFeedback.lightImpact();

  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (dialogContext) {
      return TaskDeleteConfirmationDialog(
        taskTitle: taskTitle,
        onConfirm: onConfirm,
      );
    },
  );
}

class TaskDeleteConfirmationDialog extends StatefulWidget {
  final String taskTitle;
  final VoidCallback onConfirm;

  const TaskDeleteConfirmationDialog({
    super.key,
    required this.taskTitle,
    required this.onConfirm,
  });

  @override
  State<TaskDeleteConfirmationDialog> createState() => _TaskDeleteConfirmationDialogState();
}

class _TaskDeleteConfirmationDialogState extends State<TaskDeleteConfirmationDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimation();
  }

  void _initializeAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));
  }

  void _startAnimation() {
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: Container(
            padding: const EdgeInsets.all(24),
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadowColor.withValues(alpha: 0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildWarningIcon(),
                const SizedBox(height: 20),
                _buildTitle(),
                const SizedBox(height: 12),
                _buildContent(),
                const SizedBox(height: 24),
                _buildActionButtons(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWarningIcon() {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.error.withValues(alpha: 0.1),
        border: Border.all(
          color: AppColors.error.withValues(alpha: 0.3),
          width: 2,
        ),
      ),
      child: Icon(
        Icons.warning_rounded,
        color: AppColors.error,
        size: 40,
      ),
    );
  }

  Widget _buildTitle() {
    return const Text(
      'تأكيد حذف المهمة',
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryText,
        fontFamily: 'Cairo',
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.rtl,
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        Text(
          'هل أنت متأكد من حذف المهمة التالية؟',
          style: TextStyle(
            fontSize: 16,
            color: AppColors.secondaryText,
            fontFamily: 'Cairo',
          ),
          textAlign: TextAlign.center,
          textDirection: TextDirection.rtl,
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.error.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: AppColors.error.withValues(alpha: 0.2),
              width: 1,
            ),
          ),
          child: Text(
            '"${widget.taskTitle}"',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
              fontFamily: 'Cairo',
            ),
            textAlign: TextAlign.center,
            textDirection: TextDirection.rtl,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'تحذير: لا يمكن التراجع عن هذا الإجراء',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.error,
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
          textDirection: TextDirection.rtl,
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextButton(
            onPressed: () => Navigator.of(context).pop(),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: AppColors.cancelButtonColor.withValues(alpha: 0.3),
                  width: 1.5,
                ),
              ),
            ),
            child: const Text(
              'إلغاء',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.cancelButtonColor,
                fontFamily: 'Cairo',
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              HapticFeedback.mediumImpact();
              Navigator.of(context).pop();
              widget.onConfirm();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: AppColors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              elevation: 2,
              shadowColor: AppColors.error.withValues(alpha: 0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'حذف المهمة',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo',
              ),
            ),
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';

class AppStyles {
  // أنماط النصوص المتجاوبة
  static TextStyle getHeadingStyle(BuildContext context) {
    return TextStyle(
      fontSize: ResponsiveHelper.getResponsiveFontSize(context, 24),
      fontWeight: FontWeight.bold,
      color: AppColors.primaryText,
      fontFamily: 'Cairo',
    );
  }

  static TextStyle getSubheadingStyle(BuildContext context) {
    return TextStyle(
      fontSize: ResponsiveHelper.getResponsiveFontSize(context, 18),
      fontWeight: FontWeight.w600,
      color: AppColors.primaryText,
      fontFamily: 'Cairo',
    );
  }

  static TextStyle getBodyStyle(BuildContext context) {
    return TextStyle(
      fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
      color: AppColors.primaryText,
      fontFamily: 'Cairo',
    );
  }

  static TextStyle getCaptionStyle(BuildContext context) {
    return TextStyle(
      fontSize: ResponsiveHelper.getResponsiveFontSize(context, 14),
      color: AppColors.secondaryText,
      fontFamily: 'Cairo',
    );
  }

  // أنماط الأزرار المتجاوبة
  static ButtonStyle getPrimaryButtonStyle(BuildContext context) {
    return ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.white,
      padding: EdgeInsets.symmetric(
        vertical: ResponsiveHelper.isMobile(context) ? 12 : 16,
        horizontal: ResponsiveHelper.isMobile(context) ? 24 : 32,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      textStyle: TextStyle(
        fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
        fontWeight: FontWeight.bold,
        fontFamily: 'Cairo',
      ),
    );
  }

  static ButtonStyle getSecondaryButtonStyle(BuildContext context) {
    return OutlinedButton.styleFrom(
      foregroundColor: AppColors.primary,
      side: const BorderSide(color: AppColors.primary),
      padding: EdgeInsets.symmetric(
        vertical: ResponsiveHelper.isMobile(context) ? 12 : 16,
        horizontal: ResponsiveHelper.isMobile(context) ? 24 : 32,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      textStyle: TextStyle(
        fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
        fontWeight: FontWeight.bold,
        fontFamily: 'Cairo',
      ),
    );
  }

  static ButtonStyle getTextButtonStyle(BuildContext context) {
    return TextButton.styleFrom(
      foregroundColor: AppColors.primary,
      padding: EdgeInsets.symmetric(
        vertical: ResponsiveHelper.isMobile(context) ? 8 : 10,
        horizontal: ResponsiveHelper.isMobile(context) ? 14 : 20,
      ),
      textStyle: TextStyle(
        fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
        fontWeight: FontWeight.w500,
        fontFamily: 'Cairo',
      ),
    );
  }

  // أنماط البطاقات المتجاوبة
  static BoxDecoration getCardDecoration() {
    return BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: AppColors.shadowColor,
          blurRadius: 10,
          offset: const Offset(0, 5),
        ),
      ],
      border: Border.all(
        color: AppColors.borderColor,
        width: 1,
      ),
    );
  }

  // هوامش متجاوبة
  static EdgeInsets getScreenPadding(BuildContext context) {
    if (ResponsiveHelper.isMobile(context)) {
      return const EdgeInsets.all(16.0);
    } else if (ResponsiveHelper.isTablet(context)) {
      return const EdgeInsets.all(24.0);
    } else {
      return const EdgeInsets.all(32.0);
    }
  }

  // مسافات بين العناصر متجاوبة
  static double getSpacing(BuildContext context) {
    if (ResponsiveHelper.isMobile(context)) {
      return 16.0;
    } else if (ResponsiveHelper.isTablet(context)) {
      return 24.0;
    } else {
      return 32.0;
    }
  }

  // أنماط حقول الإدخال المتجاوبة
  static InputDecoration getInputDecoration(BuildContext context, {
    String? labelText,
    String? hintText,
    Widget? prefixIcon,
    Widget? suffixIcon,
    String? errorText,
  }) {
    return InputDecoration(
      labelText: labelText,
      hintText: hintText,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      errorText: errorText,
      contentPadding: EdgeInsets.symmetric(
        vertical: ResponsiveHelper.isMobile(context) ? 12 : 16,
        horizontal: ResponsiveHelper.isMobile(context) ? 16 : 20,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(
          color: AppColors.borderColor,
          width: 1,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(
          color: AppColors.borderColor,
          width: 1,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(
          color: AppColors.primary,
          width: 2,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(
          color: AppColors.error,
          width: 1,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(
          color: AppColors.error,
          width: 2,
        ),
      ),
      labelStyle: getCaptionStyle(context).copyWith(
        color: AppColors.secondaryText,
      ),
      hintStyle: getCaptionStyle(context).copyWith(
        color: AppColors.hintText,
      ),
      errorStyle: getCaptionStyle(context).copyWith(
        color: AppColors.error,
      ),
      alignLabelWithHint: true,
      floatingLabelBehavior: FloatingLabelBehavior.auto,
    );
  }

  // أنماط الفواصل المتجاوبة
  static Divider getDivider() {
    return const Divider(
      color: AppColors.dividerColor,
      thickness: 1,
      height: 1,
    );
  }

  // أنماط الشاشات المتجاوبة
  static AppBar getAppBar(BuildContext context, {
    required String title,
    List<Widget>? actions,
    bool centerTitle = true,
    Widget? leading,
    PreferredSizeWidget? bottom,
    Color? backgroundColor,
    Color? foregroundColor,
    double? elevation,
  }) {
    return AppBar(
      title: Text(
        title,
        style: getSubheadingStyle(context).copyWith(
          color: foregroundColor ?? AppColors.primaryText,
        ),
      ),
      centerTitle: centerTitle,
      actions: actions,
      leading: leading ?? IconButton(
        icon: Icon(
          ResponsiveHelper.getBackIcon(),
          color: foregroundColor ?? AppColors.primaryText,
        ),
        onPressed: () => Navigator.of(context).pop(),
      ),
      bottom: bottom,
      backgroundColor: backgroundColor ?? AppColors.cardBackground,
      foregroundColor: foregroundColor ?? AppColors.primaryText,
      elevation: elevation ?? 0,
    );
  }
}

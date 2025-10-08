import 'package:flutter/material.dart';

class ResponsiveHelper {
  // قيم ثابتة لحدود أحجام الشاشات
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 900;

  // التحقق من نوع الجهاز
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < mobileBreakpoint;
  }

  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.width >= mobileBreakpoint && 
           MediaQuery.of(context).size.width < tabletBreakpoint;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= tabletBreakpoint;
  }

  // الحصول على عرض وارتفاع الشاشة
  static double getScreenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double getScreenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  // حجم الخط المتجاوب
  static double getResponsiveFontSize(BuildContext context, double baseFontSize) {
    double screenWidth = getScreenWidth(context);
    
    if (screenWidth < mobileBreakpoint) {
      return baseFontSize;
    } else if (screenWidth < tabletBreakpoint) {
      return baseFontSize * 1.1;
    } else {
      return baseFontSize * 1.2;
    }
  }

  // الحشو المتجاوب
  static double getResponsivePadding(BuildContext context) {
    if (isMobile(context)) {
      return 12.0;
    } else if (isTablet(context)) {
      return 16.0;
    } else {
      return 20.0;
    }
  }

  // العرض المتجاوب كنسبة من عرض الشاشة
  static double getResponsiveWidth(BuildContext context, double percentage) {
    return getScreenWidth(context) * percentage;
  }

  // الارتفاع المتجاوب كنسبة من ارتفاع الشاشة
  static double getResponsiveHeight(BuildContext context, double percentage) {
    return getScreenHeight(context) * percentage;
  }

  // دالة متجاوبة آمنة للحصول على قيمة بناءً على حجم الشاشة
  static double getValue(BuildContext context, double mobile, double tablet, double desktop) {
    if (isMobile(context)) {
      return mobile;
    } else if (isTablet(context)) {
      return tablet;
    } else {
      return desktop;
    }
  }

  // دالة للحصول على قيمة متجاوبة بناءً على حجم الشاشة
  static double getResponsiveValue(
    BuildContext context, {
    required double mobile,
    required double tablet,
    required double desktop,
  }) {
    if (isMobile(context)) {
      return mobile;
    } else if (isTablet(context)) {
      return tablet;
    } else {
      return desktop;
    }
  }

  // الحصول على اتجاه النص (دائماً RTL للعربية)
  static TextDirection getTextDirection() {
    return TextDirection.rtl;
  }

  // الحصول على محاذاة النص (دائماً يمين للعربية)
  static TextAlign getTextAlign() {
    return TextAlign.right;
  }

  // دالة للحصول على أيقونة الرجوع (دائماً للعربية)
  static IconData getBackIcon() {
    return Icons.arrow_forward_ios;
  }

  // دالة للحصول على هامش متجاوب
  static EdgeInsets getResponsiveMargin(BuildContext context) {
    double basePadding = getResponsivePadding(context);
    return EdgeInsets.all(basePadding);
  }

  // دالة للحصول على حجم الأيقونة المتجاوب
  static double getResponsiveIconSize(BuildContext context) {
    if (isMobile(context)) {
      return 25.0;
    } else if (isTablet(context)) {
      return 24.0;
    } else {
      return 28.0;
    }
  }

  // دالة للحصول على نصف قطر الحدود المتجاوب
  static double getResponsiveBorderRadius(BuildContext context) {
    if (isMobile(context)) {
      return 8.0;
    } else if (isTablet(context)) {
      return 12.0;
    } else {
      return 16.0;
    }
  }

  // دالة للحصول على ارتفاع الزر المتجاوب
  static double getResponsiveButtonHeight(BuildContext context) {
    if (isMobile(context)) {
      return 48.0;
    } else if (isTablet(context)) {
      return 56.0;
    } else {
      return 64.0;
    }
  }

  // دالة للحصول على حجم الشاشة كنسبة مئوية
  static Size getResponsiveScreenSize(BuildContext context, double widthPercent, double heightPercent) {
    final Size screenSize = MediaQuery.of(context).size;
    return Size(
      screenSize.width * widthPercent,
      screenSize.height * heightPercent,
    );
  }
  
  // دالة للحصول على قيمة للعربية (دائماً القيمة العربية)
  static T getValueBasedOnLanguage<T>({required T arValue, required T enValue}) {
    return arValue;
  }

  // دالة للحصول على محاذاة العناصر (دائماً نهاية للعربية)
  static MainAxisAlignment getMainAxisAlignmentBasedOnLanguage() {
    return MainAxisAlignment.end;
  }

  // دالة للحصول على محاذاة العناصر المعكوسة (دائماً بداية للعربية)
  static MainAxisAlignment getReversedMainAxisAlignmentBasedOnLanguage() {
    return MainAxisAlignment.start;
  }
  
  // دالة للحصول على هامش متجاوب حسب اللغة
  static EdgeInsets getResponsiveDirectionalPadding(BuildContext context, 
      {double start = 0, double end = 0, double top = 0, double bottom = 0}) {
    return EdgeInsetsDirectional.fromSTEB(start, top, end, bottom).resolve(Directionality.of(context));
  }
  
  // دالة للحصول على حجم خط متجاوب مع مراعاة حجم الشاشة والكثافة
  static double getScaledFontSize(BuildContext context, double fontSize) {
    final double scaleFactor = MediaQuery.of(context).textScaler.scale(1.0);
    return getResponsiveFontSize(context, fontSize) * scaleFactor;
  }
  
  // دالة للحصول على مسافة متجاوبة بين العناصر
  static double getResponsiveSpacing(BuildContext context) {
    if (isMobile(context)) {
      return 8.0;
    } else if (isTablet(context)) {
      return 12.0;
    } else {
      return 16.0;
    }
  }
  
  // دالة للحصول على حجم الصورة المتجاوب
  static double getResponsiveImageSize(BuildContext context) {
    if (isMobile(context)) {
      return getScreenWidth(context) * 0.3;
    } else if (isTablet(context)) {
      return getScreenWidth(context) * 0.25;
    } else {
      return getScreenWidth(context) * 0.2;
    }
  }
}

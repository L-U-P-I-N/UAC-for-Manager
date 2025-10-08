import 'package:flutter/material.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';

class ResponsivePadding extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? mobilePadding;
  final EdgeInsetsGeometry? tabletPadding;
  final EdgeInsetsGeometry? desktopPadding;
  final bool respectTextDirection;

  const ResponsivePadding({
    super.key,
    required this.child,
    this.mobilePadding,
    this.tabletPadding,
    this.desktopPadding,
    this.respectTextDirection = true,
  });

  @override
  Widget build(BuildContext context) {
    EdgeInsetsGeometry padding;

    if (ResponsiveHelper.isDesktop(context) && desktopPadding != null) {
      padding = desktopPadding!;
    } else if (ResponsiveHelper.isTablet(context) && tabletPadding != null) {
      padding = tabletPadding!;
    } else if (mobilePadding != null) {
      padding = mobilePadding!;
    } else {
      // قيمة افتراضية
      padding = EdgeInsets.all(ResponsiveHelper.getResponsivePadding(context));
    }

    // تطبيق اتجاه النص إذا كان مطلوبًا
    if (respectTextDirection) {
      // تحويل الهوامش العادية إلى هوامش اتجاهية
      if (padding is EdgeInsets) {
        final EdgeInsets p = padding;
        
        // إنشاء هوامش اتجاهية للعربية (RTL)
        padding = EdgeInsetsDirectional.fromSTEB(
          p.right, // start (يمين في RTL)
          p.top,
          p.left,  // end (يسار في RTL)
          p.bottom,
        );
      }
    }

    return Padding(
      padding: padding,
      child: child,
    );
  }
  
  // إنشاء هوامش متجاوبة متساوية من جميع الجوانب
  static ResponsivePadding all(
    BuildContext context, {
    required Widget child,
    double? mobileValue,
    double? tabletValue,
    double? desktopValue,
    bool respectTextDirection = true,
  }) {
    final double mobileSize = mobileValue ?? ResponsiveHelper.getResponsivePadding(context);
    final double tabletSize = tabletValue ?? (mobileSize * 1.5);
    final double desktopSize = desktopValue ?? (mobileSize * 2);
    
    return ResponsivePadding(
      mobilePadding: EdgeInsets.all(mobileSize),
      tabletPadding: EdgeInsets.all(tabletSize),
      desktopPadding: EdgeInsets.all(desktopSize),
      respectTextDirection: respectTextDirection,
      child: child,
    );
  }
  
  // إنشاء هوامش متجاوبة أفقية
  static ResponsivePadding horizontal(
    BuildContext context, {
    required Widget child,
    double? mobileValue,
    double? tabletValue,
    double? desktopValue,
    bool respectTextDirection = true,
  }) {
    final double mobileSize = mobileValue ?? ResponsiveHelper.getResponsivePadding(context);
    final double tabletSize = tabletValue ?? (mobileSize * 1.5);
    final double desktopSize = desktopValue ?? (mobileSize * 2);
    
    return ResponsivePadding(
      mobilePadding: EdgeInsets.symmetric(horizontal: mobileSize),
      tabletPadding: EdgeInsets.symmetric(horizontal: tabletSize),
      desktopPadding: EdgeInsets.symmetric(horizontal: desktopSize),
      respectTextDirection: respectTextDirection,
      child: child,
    );
  }
  
  // إنشاء هوامش متجاوبة رأسية
  static ResponsivePadding vertical(
    BuildContext context, {
    required Widget child,
    double? mobileValue,
    double? tabletValue,
    double? desktopValue,
    bool respectTextDirection = true,
  }) {
    final double mobileSize = mobileValue ?? ResponsiveHelper.getResponsivePadding(context);
    final double tabletSize = tabletValue ?? (mobileSize * 1.5);
    final double desktopSize = desktopValue ?? (mobileSize * 2);
    
    return ResponsivePadding(
      mobilePadding: EdgeInsets.symmetric(vertical: mobileSize),
      tabletPadding: EdgeInsets.symmetric(vertical: tabletSize),
      desktopPadding: EdgeInsets.symmetric(vertical: desktopSize),
      respectTextDirection: respectTextDirection,
      child: child,
    );
  }
  
  // إنشاء هوامش متجاوبة اتجاهية
  static ResponsivePadding directional(
    BuildContext context, {
    required Widget child,
    double? mobileStart,
    double? mobileEnd,
    double? mobileTop,
    double? mobileBottom,
    double? tabletStart,
    double? tabletEnd,
    double? tabletTop,
    double? tabletBottom,
    double? desktopStart,
    double? desktopEnd,
    double? desktopTop,
    double? desktopBottom,
    bool respectTextDirection = true,
  }) {
    final double basePadding = ResponsiveHelper.getResponsivePadding(context);
    
    return ResponsivePadding(
      mobilePadding: EdgeInsetsDirectional.fromSTEB(
        mobileStart ?? basePadding,
        mobileTop ?? basePadding,
        mobileEnd ?? basePadding,
        mobileBottom ?? basePadding,
      ),
      tabletPadding: EdgeInsetsDirectional.fromSTEB(
        tabletStart ?? (mobileStart ?? basePadding) * 1.5,
        tabletTop ?? (mobileTop ?? basePadding) * 1.5,
        tabletEnd ?? (mobileEnd ?? basePadding) * 1.5,
        tabletBottom ?? (mobileBottom ?? basePadding) * 1.5,
      ),
      desktopPadding: EdgeInsetsDirectional.fromSTEB(
        desktopStart ?? (mobileStart ?? basePadding) * 2,
        desktopTop ?? (mobileTop ?? basePadding) * 2,
        desktopEnd ?? (mobileEnd ?? basePadding) * 2,
        desktopBottom ?? (mobileBottom ?? basePadding) * 2,
      ),
      respectTextDirection: respectTextDirection,
      child: child,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;
  final bool respectTextDirection;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
    this.respectTextDirection = true,
  });

  @override
  Widget build(BuildContext context) {
    // تحديد اتجاه النص للعربية (RTL)
    final textDirection = respectTextDirection
        ? TextDirection.rtl
        : null;
    
    Widget responsiveWidget;
    
    if (ResponsiveHelper.isDesktop(context) && desktop != null) {
      responsiveWidget = desktop!;
    } else if (ResponsiveHelper.isTablet(context) && tablet != null) {
      responsiveWidget = tablet!;
    } else {
      responsiveWidget = mobile;
    }
    
    // تطبيق اتجاه النص إذا كان مطلوبًا
    if (respectTextDirection && textDirection != null) {
      return Directionality(
        textDirection: textDirection,
        child: responsiveWidget,
      );
    }
    
    return responsiveWidget;
  }
  
  // إنشاء تخطيط متجاوب مع صفوف
  static Widget row({
    required List<Widget> children,
    required BuildContext context,
    TextDirection? direction,
    MainAxisAlignment? mainAxisAlignment,
    CrossAxisAlignment? crossAxisAlignment,
    MainAxisSize? mainAxisSize,
    bool respectTextDirection = true,
  }) {
    // تحديد محاذاة العناصر بناءً على اللغة
    final MainAxisAlignment alignment = mainAxisAlignment ?? 
        (respectTextDirection 
            ? ResponsiveHelper.getMainAxisAlignmentBasedOnLanguage() 
            : MainAxisAlignment.start);
    
    return Row(
      mainAxisAlignment: alignment,
      crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.center,
      mainAxisSize: mainAxisSize ?? MainAxisSize.max,
      children: children,
    );
  }
  
  // إنشاء تخطيط متجاوب مع أعمدة
  static Widget column({
    required List<Widget> children,
    required BuildContext context,
    MainAxisAlignment? mainAxisAlignment,
    CrossAxisAlignment? crossAxisAlignment,
    MainAxisSize? mainAxisSize,
    bool respectTextDirection = true, required TextDirection direction,
  }) {
    // تحديد محاذاة العناصر للعربية (RTL)
    final CrossAxisAlignment alignment = crossAxisAlignment ??
        (respectTextDirection
            ? CrossAxisAlignment.end  // نهاية للعربية (RTL)
            : CrossAxisAlignment.start);
    
    return Column(
      mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.start,
      crossAxisAlignment: alignment,
      mainAxisSize: mainAxisSize ?? MainAxisSize.max,
      children: children,
    );
  }
  
  // إنشاء تخطيط متجاوب مع شبكة
  static Widget grid({
    required List<Widget> children,
    required BuildContext context,
    int? crossAxisCount,
    double? childAspectRatio,
    double? crossAxisSpacing,
    double? mainAxisSpacing,
    bool respectTextDirection = true,
    EdgeInsetsGeometry? padding,
    bool shrinkWrap = false,
    ScrollPhysics? physics,
  }) {
    // تحديد عدد العناصر في الصف بناءً على حجم الشاشة
    final int count = crossAxisCount ?? 
        (ResponsiveHelper.isMobile(context) 
            ? 2 
            : ResponsiveHelper.isTablet(context) 
                ? 3 
                : 4);
    
    final Widget gridView = GridView.count(
      crossAxisCount: count,
      childAspectRatio: childAspectRatio ?? 1.0,
      crossAxisSpacing: crossAxisSpacing ?? 10.0,
      mainAxisSpacing: mainAxisSpacing ?? 10.0,
      padding: padding,
      shrinkWrap: shrinkWrap,
      physics: physics,
      children: children,
    );
    
    // تطبيق اتجاه النص إذا كان مطلوبًا
    if (respectTextDirection) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: gridView,
      );
    }
    
    return gridView;
  }
  
  // إنشاء تخطيط متجاوب مع قائمة
  static Widget list({
    required List<Widget> children,
    required BuildContext context,
    bool shrinkWrap = false,
    ScrollPhysics? physics,
    EdgeInsetsGeometry? padding,
    bool respectTextDirection = true,
    bool addDividers = false,
    ScrollController? controller,
  }) {
    final listView = ListView.separated(
      shrinkWrap: shrinkWrap,
      physics: physics,
      padding: padding,
      controller: controller,
      itemCount: children.length,
      separatorBuilder: (context, index) => addDividers 
          ? const Divider() 
          : const SizedBox.shrink(),
      itemBuilder: (context, index) => children[index],
    );
    
    // تطبيق اتجاه النص إذا كان مطلوبًا
    if (respectTextDirection) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: listView,
      );
    }
    
    return listView;
  }
  
  // إنشاء تخطيط متجاوب مع عرض مرن
  static Widget wrap({
    required List<Widget> children,
    required BuildContext context,
    double? spacing,
    double? runSpacing,
    WrapAlignment? alignment,
    WrapAlignment? runAlignment,
    bool respectTextDirection = true,
  }) {
    final wrap = Wrap(
      spacing: spacing ?? 8.0,
      runSpacing: runSpacing ?? 8.0,
      alignment: alignment ?? WrapAlignment.start,
      runAlignment: runAlignment ?? WrapAlignment.start,
      children: children,
    );
    
    // تطبيق اتجاه النص إذا كان مطلوبًا
    if (respectTextDirection) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: wrap,
      );
    }
    
    return wrap;
  }
  
  // إنشاء تخطيط متجاوب مع صفحة كاملة
  static Widget scaffold({
    required BuildContext context,
    required Widget body,
    PreferredSizeWidget? appBar,
    Widget? drawer,
    Widget? endDrawer,
    Widget? bottomNavigationBar,
    Widget? floatingActionButton,
    FloatingActionButtonLocation? floatingActionButtonLocation,
    Color? backgroundColor,
    bool respectTextDirection = true,
    bool resizeToAvoidBottomInset = true,
  }) {
    final scaffold = Scaffold(
      appBar: appBar,
      drawer: drawer,
      endDrawer: endDrawer,
      body: body,
      bottomNavigationBar: bottomNavigationBar,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: floatingActionButtonLocation,
      backgroundColor: backgroundColor,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
    );
    
    // تطبيق اتجاه النص إذا كان مطلوبًا
    if (respectTextDirection) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: scaffold,
      );
    }
    
    return scaffold;
  }
}
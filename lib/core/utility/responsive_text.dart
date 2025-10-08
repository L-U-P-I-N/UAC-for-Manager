import 'package:flutter/material.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';

class ResponsiveText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final double baseFontSize;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextDirection? textDirection;
  final bool? softWrap;
  final TextScaler? textScaler;
  final StrutStyle? strutStyle;
  final TextWidthBasis? textWidthBasis;

  const ResponsiveText(
    this.text, {
    super.key,
    this.style,
    this.baseFontSize = 14.0,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.textDirection,
    this.softWrap,
    this.textScaler,
    this.strutStyle,
    this.textWidthBasis,
  });

  @override
  Widget build(BuildContext context) {
    // حساب حجم الخط المتجاوب
    final responsiveFontSize = ResponsiveHelper.getResponsiveFontSize(
      context,
      baseFontSize,
    );

    // تحديد اتجاه النص ومحاذاته للعربية إذا لم يتم تحديدهما
    final TextDirection direction = textDirection ?? TextDirection.rtl;
    final TextAlign alignment = textAlign ?? TextAlign.right;

    return Text(
      text,
      style: style?.copyWith(fontSize: responsiveFontSize) ??
          TextStyle(fontSize: responsiveFontSize),
      textAlign: alignment,
      maxLines: maxLines,
      overflow: overflow,
      textDirection: direction,
      softWrap: softWrap,
      textScaler: textScaler,
      strutStyle: strutStyle,
      textWidthBasis: textWidthBasis,
    );
  }

  // إنشاء نسخة معدلة من النص
  ResponsiveText copyWith({
    String? text,
    TextStyle? style,
    double? baseFontSize,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    TextDirection? textDirection,
    bool? softWrap,
    TextScaler? textScaler,
    StrutStyle? strutStyle,
    TextWidthBasis? textWidthBasis,
  }) {
    return ResponsiveText(
      text ?? this.text,
      style: style ?? this.style,
      baseFontSize: baseFontSize ?? this.baseFontSize,
      textAlign: textAlign ?? this.textAlign,
      maxLines: maxLines ?? this.maxLines,
      overflow: overflow ?? this.overflow,
      textDirection: textDirection ?? this.textDirection,
      softWrap: softWrap ?? this.softWrap,
      textScaler: textScaler ?? this.textScaler,
      strutStyle: strutStyle ?? this.strutStyle,
      textWidthBasis: textWidthBasis ?? this.textWidthBasis,
    );
  }

  // إنشاء نص عنوان رئيسي
  static ResponsiveText heading(
    String text, {
    BuildContext? context,
    TextStyle? style,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return ResponsiveText(
      text,
      baseFontSize: 24,
      style: style?.copyWith(
        fontWeight: FontWeight.bold,
        color: color,
      ) ??
          TextStyle(
            fontWeight: FontWeight.bold,
            color: color ?? Colors.black,
          ),
      textAlign: textAlign ?? TextAlign.right,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  // إنشاء نص عنوان فرعي
  static ResponsiveText subheading(
    String text, {
    BuildContext? context,
    TextStyle? style,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return ResponsiveText(
      text,
      baseFontSize: 18,
      style: style?.copyWith(
        fontWeight: FontWeight.w600,
        color: color,
      ) ??
          TextStyle(
            fontWeight: FontWeight.w600,
            color: color ?? Colors.black87,
          ),
      textAlign: textAlign ?? TextAlign.right,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  // إنشاء نص للمحتوى
  static ResponsiveText body(
    String text, {
    BuildContext? context,
    TextStyle? style,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return ResponsiveText(
      text,
      baseFontSize: 16,
      style: style?.copyWith(
        color: color,
      ) ??
          TextStyle(
            color: color ?? Colors.black87,
          ),
      textAlign: textAlign ?? TextAlign.right,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  // إنشاء نص صغير
  static ResponsiveText caption(
    String text, {
    BuildContext? context,
    TextStyle? style,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return ResponsiveText(
      text,
      baseFontSize: 14,
      style: style?.copyWith(
        color: color,
      ) ??
          TextStyle(
            color: color ?? Colors.black54,
          ),
      textAlign: textAlign ?? TextAlign.right,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  // إنشاء نص للأزرار
  static ResponsiveText button(
    String text, {
    BuildContext? context,
    TextStyle? style,
    TextAlign? textAlign,
    Color? color,
  }) {
    return ResponsiveText(
      text,
      baseFontSize: 16,
      style: style?.copyWith(
        fontWeight: FontWeight.w600,
        color: color,
      ) ??
          TextStyle(
            fontWeight: FontWeight.w600,
            color: color ?? Colors.white,
          ),
      textAlign: textAlign ?? TextAlign.center,
    );
  }
  

  

}

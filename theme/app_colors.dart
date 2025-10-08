import 'package:flutter/material.dart';

class AppColors {
  // الألوان الرئيسية للتطبيق
  static const Color primary = Color(0xFF64B5F6);
  static const Color secondary = Color.fromRGBO(66, 165, 245, 1);
  static const Color accent = Color(0xFF2196F3);
    final Color blueColor = const Color(0xFF0864B5);

  // ألوان النصوص
  static const Color primaryText = Color(0xFF333333);
  static const Color secondaryText = Color(0xFF757575);
  static const Color hintText = Color(0xFF757575);

  // Aliases for consistency with new components
  static const Color textPrimary = primaryText;
  static const Color textSecondary = secondaryText;
  
  // ألوان الخلفيات
  static const Color background = Color(0xFFF5F5F5);
  static const Color cardBackground = Colors.white;
  static const Color scaffoldBackground = Color(0xFFF9F9F9);
   static const Color lightGrey = Color(0xFFEEEEEE); 
  
  // ألوان الحالة
  static const Color success = Colors.green;
  static const Color error = Colors.red;
  static const Color warning = Colors.orange;
  static const Color info = Color(0xFF64B5F6);

  // Success gradient for dialogs
  static const List<Color> successGradient = [
    Color(0xFF4CAF50),
    Color(0xFF66BB6A),
  ];
  
  // ألوان حالة المهام
  static const Color completedColor = Colors.green;
  static const Color pendingColor = Colors.orange;
  static const Color delayedColor = Colors.red;
  static const Color inProgressColor = Colors.blue;
  
  // ألوان أخرى
  static const Color borderColor = Color(0xFF64B5Ff);
  static const Color dividerColor = Colors.grey;
  static const Color shadowColor = Color(0x1A000000);
  static const Color activeColor = Colors.green;
  static const Color inactiveColor = Colors.grey;
  static const Color cancelButtonColor = Colors.grey;
  
  // ألوان أساسية
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color transparent = Colors.transparent;
  
  // ألوان الأزرار
  static const Color primaryButtonColor = Color(0xFF64B5F6);
  static const Color secondaryButtonColor = Color(0xFF42A5F5);
  static const Color disabledButtonColor = Color(0xFFBDBDBD);
  
  // ألوان الأيقونات
  static const Color primaryIconColor = Color(0xFF333333);
  static const Color secondaryIconColor = Color(0xFF757575);
  static const Color activeIconColor = Color(0xFF64B5F6);
  
  // ألوان الإشعارات
  static const Color notificationColor = Color(0xFFFF5252);
  
  // ألوان الشعار
  static const Color logoColor = Color(0xFF64B5F6);
  
  // ألوان الخلفية المتدرجة
  static const List<Color> primaryGradient = [
    Color(0xFF64B5F6),
    Color(0xFF1976D2),
  ];
  
  // ألوان الحالة للموظفين
  static const Color activeEmployeeColor = Colors.green;
  static const Color inactiveEmployeeColor = Colors.grey;
  static const Color pendingEmployeeColor = Colors.orange;
  
  // ألوان حالة المركبات
  static const Color availableVehicleColor = Colors.green;
  static const Color inUseVehicleColor = Colors.blue;
  static const Color maintenanceVehicleColor = Colors.orange;
  static const Color outOfServiceVehicleColor = Colors.red;
  
  // دالة للحصول على لون حالة المهمة
  static Color getTaskStatusColor(String status) {
    switch (status) {
      case 'completed':
        return completedColor;
      case 'pending':
        return pendingColor;
      case 'delayed':
        return delayedColor;
      case 'in_progress':
        return inProgressColor;
      default:
        return inactiveColor;
    }
  }
  
  // دالة للحصول على لون حالة الموظف
  static Color getEmployeeStatusColor(String status) {
    switch (status) {
      case 'active':
        return activeEmployeeColor;
      case 'inactive':
        return inactiveEmployeeColor;
      case 'pending':
        return pendingEmployeeColor;
      default:
        return inactiveColor;
    }
  }
  
  // دالة للحصول على لون حالة المركبة
  static Color getVehicleStatusColor(String status) {
    switch (status) {
      case 'available':
        return availableVehicleColor;
      case 'in_use':
        return inUseVehicleColor;
      case 'maintenance':
        return maintenanceVehicleColor;
      case 'out_of_service':
        return outOfServiceVehicleColor;
      default:
        return inactiveColor;
    }
  }
  
  // دالة للحصول على لون بدرجة شفافية معينة
  static Color withOpacity(Color color, double opacity) {
    return color.withOpacity(opacity);
  }
  
  // دالة للحصول على لون أفتح
  static Color lighter(Color color, [double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final hslLight = hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0));
    return hslLight.toColor();
  }
  
  // دالة للحصول على لون أغمق
  static Color darker(Color color, [double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return hslDark.toColor();
  }
}

import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// Shared utility class for consistent task status handling across the app
/// Provides unified status text localization and color mapping
class TaskStatusHelper {
  /// Maps English status keys to Arabic display text
  static String getLocalizedStatusText(String englishStatus) {
    switch (englishStatus.toLowerCase()) {
      case 'completed':
        return 'مكتملة';
      case 'canceled':
      case 'cancelled':
        return 'ملغاة';
      case 'assigned':
        return 'مخصصة';
      case 'new':
        return 'جديدة';
      case 'in_progress':
      case 'in-progress':
        return 'قيد التنفيذ';
      case 'pending':
        return 'قيد الانتظار';
      case 'delayed':
        return 'متأخرة';
      default:
        return 'قيد الانتظار';
    }
  }

  /// Maps Arabic status text back to English keys (for API compatibility)
  static String getEnglishStatusKey(String arabicStatus) {
    switch (arabicStatus) {
      case 'مكتملة':
        return 'completed';
      case 'ملغاة':
      case 'ملغية':
        return 'canceled';
      case 'مخصصة':
        return 'assigned';
      case 'جديدة':
      case 'جديد':
        return 'new';
      case 'قيد التنفيذ':
        return 'in_progress';
      case 'قيد الانتظار':
        return 'pending';
      case 'متأخرة':
        return 'delayed';
      default:
        return 'pending';
    }
  }

  /// Gets the appropriate color for a task status
  /// Works with both English and Arabic status values
 static Color getTaskStatusColor(String status) {
  // تحويل الحالة إلى اللغة الإنجليزية إن كانت بالعربية
  String englishStatus = status;
  if (_isArabicStatus(status)) {
    englishStatus = getEnglishStatusKey(status);
  }

  switch (englishStatus.toLowerCase()) {
    case 'completed':
      return AppColors.successStatue; // لون أخضر لحالة مكتملة
    case 'canceled':
    case 'cancelled':
      return AppColors.errorStatue; // لون أحمر لحالة ملغاة
    case 'assigned':
      return AppColors.secondaryStatue; // لون بنفسجي/رمادي لحالة مخصصة
    case 'new':
      return AppColors.primaryStatue; // لون أزرق لحالة جديدة
    case 'in_progress':
    case 'in-progress':
      return AppColors.warningStatue; // لون أصفر لحالة قيد التنفيذ
    case 'pending':
      return AppColors.pendingColor; // لون برتقالي لحالة قيد الانتظار
    case 'delayed':
      return AppColors.delayedColorStatue; // لون بني أو أحمر داكن لحالة متأخرة
    default:
      return AppColors.neutral; // لون رمادي لحالة غير معروفة
  }
}

  /// Gets both localized text and color for a status
  /// Returns a record with both values for convenience
  static ({String text, Color color}) getStatusTextAndColor(String status) {
    String englishStatus = status;
    if (_isArabicStatus(status)) {
      englishStatus = getEnglishStatusKey(status);
    }

    return (
      text: getLocalizedStatusText(englishStatus),
      color: getTaskStatusColor(englishStatus),
    );
  }

  /// Helper method to check if a status is in Arabic
  static bool _isArabicStatus(String status) {
    const arabicStatuses = [
      'مكتملة',
      'ملغاة',
      'ملغية',
      'مخصصة',
      'جديدة',
      'جديد',
      'قيد التنفيذ',
      'قيد الانتظار',
      'متأخرة',
    ];
    return arabicStatuses.contains(status);
  }

  /// Gets all available status options in Arabic (for dropdowns, etc.)
  static List<String> getAvailableStatuses() {
    return [
      'جديدة',
      'مخصصة',
      'قيد التنفيذ',
      'قيد الانتظار',
      'مكتملة',
      'متأخرة',
      'ملغاة',
    ];
  }

  /// Gets all available status options with their English keys
  static Map<String, String> getStatusMapping() {
    return {
      'جديدة': 'new',
      'مخصصة': 'assigned',
      'قيد التنفيذ': 'in_progress',
      'قيد الانتظار': 'pending',
      'مكتملة': 'completed',
      'متأخرة': 'delayed',
      'ملغاة': 'canceled',
    };
  }
}
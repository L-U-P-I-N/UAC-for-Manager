import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:get/get.dart';
import '../../data/tasks_supabase_model.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utility/responsive_helper.dart';
import '../../data/task_status_helper.dart';

void showTaskDetailsBottomSheet(
  BuildContext context, {
  required Task task,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.transparent,
    builder: (context) {
      return Container(
        height: ResponsiveHelper.getResponsiveHeight(context, 0.85),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(ResponsiveHelper.getResponsiveBorderRadius(context)),
          ),
        ),
        child: Directionality(
          textDirection: ResponsiveHelper.getTextDirection(),
          child: Column(
            children: [
              _buildCompactHeader(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: ResponsiveHelper.getResponsivePadding(context),
                    vertical: ResponsiveHelper.getResponsiveSpacing(context),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildTaskTitleSection(context, task.title),
                      SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context)),
                      _buildDateInfoSection(context, task),
                      SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context)),
                      _buildTaskDetailsSection(context, task),
                      SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context)),
                      _buildDescriptionSection(context, task.description),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

String _formatDate(DateTime date) {
  try {
    // Use Arabic numerals for consistency
    return _formatArabicDateOnly(date);
  } catch (e) {
    // Fallback to simple formatting
    return '${date.day}/${date.month}/${date.year}';
  }
}

/// Format date only (without time) using Arabic numerals
String _formatArabicDateOnly(DateTime date) {
  final arabicNumerals = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
  
  String convertToArabicNumerals(int number) {
    return number.toString().split('').map((digit) {
      return arabicNumerals[int.parse(digit)];
    }).join('');
  }
  
  final day = convertToArabicNumerals(date.day);
  final month = convertToArabicNumerals(date.month);
  final year = convertToArabicNumerals(date.year);
  
  return '$day/$month/$year';
}

String _formatCreationDate(DateTime date) {
  try {
    final locale = Get.locale?.languageCode ?? 'ar';
    final isArabic = locale == 'ar';
    
    if (isArabic) {
      // Use safe Arabic date formatting without requiring locale initialization
      return _formatArabicDate(date);
    } else {
      // For non-Arabic locales, use basic formatting
      return DateFormat.yMMMd().add_jm().format(date);
    }
  } catch (e) {
    // Fallback to simple date formatting if locale formatting fails
    return _formatSimpleDate(date);
  }
}

/// Safe Arabic date formatting without locale dependency
String _formatArabicDate(DateTime date) {
  final arabicMonths = [
    'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
    'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'
  ];
  
  final arabicNumerals = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
  
  String convertToArabicNumerals(int number) {
    return number.toString().split('').map((digit) {
      return arabicNumerals[int.parse(digit)];
    }).join('');
  }
  
  final day = convertToArabicNumerals(date.day);
  final month = arabicMonths[date.month - 1];
  final year = convertToArabicNumerals(date.year);
  final hour = convertToArabicNumerals(date.hour > 12 ? date.hour - 12 : (date.hour == 0 ? 12 : date.hour));
  final minute = convertToArabicNumerals(date.minute);
  final period = date.hour >= 12 ? 'م' : 'ص';
  
  return '$day $month $year - $hour:$minute $period';
}

/// Simple fallback date formatting
String _formatSimpleDate(DateTime date) {
  return '${date.day}/${date.month}/${date.year} - ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
}

/// Helper function to get localized text
/// In a real app, this would connect to a localization system
String _getLocalizedText(String key) {
  switch (key) {
    case 'taskDetails':
      return 'تفاصيل المهمة';
    case 'taskName':
      return 'اسم المهمة';
    case 'creationDate':
      return 'تاريخ الإنشاء';
    case 'dueDate':
      return 'آخر موعد للتسليم';
    case 'pickupLocation':
      return 'موقع الاستلام';
    case 'dropoffLocation':
      return 'موقع التسليم';
    case 'taskStatus':
      return 'حالة المهمة';
    case 'supervisor':
      return 'المشرف';
    case 'additionalDetails':
      return 'تفاصيل إضافية';
    case 'notSpecified':
      return 'غير محدد';
    default:
      return key;
  }
}

/// Builds the compact header with minimal design and elegant close button
Widget _buildCompactHeader(BuildContext context) {
  return Container(
    decoration: BoxDecoration(
      color: AppColors.primary,
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(ResponsiveHelper.getResponsiveBorderRadius(context)),
      ),
    ),
    child: Column(
      children: [
        // Drag handle section
        Container(
          padding: EdgeInsets.only(
            top: ResponsiveHelper.getResponsiveSpacing(context) * 0.75,
            bottom: ResponsiveHelper.getResponsiveSpacing(context) * 0.5,
          ),
          child: Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
        // Title and close button section
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: ResponsiveHelper.getResponsivePadding(context),
            vertical: ResponsiveHelper.getResponsiveSpacing(context),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Close button (left side for RTL)
              Container(
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(
                    Icons.close_rounded,
                    color: AppColors.white,
                    size: ResponsiveHelper.getResponsiveIconSize(context) * 0.8,
                  ),
                  padding: EdgeInsets.all(ResponsiveHelper.getResponsiveSpacing(context) * 0.5),
                  constraints: BoxConstraints(
                    minWidth: ResponsiveHelper.getResponsiveIconSize(context) * 1.5,
                    minHeight: ResponsiveHelper.getResponsiveIconSize(context) * 1.5,
                  ),
                ),
              ),
              // Task Details title (right side for RTL)
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: ResponsiveHelper.getResponsivePadding(context),
                  ),
                  child: Text(
                    _getLocalizedText('taskDetails'),
                    style: TextStyle(
                      fontSize: ResponsiveHelper.getResponsiveFontSize(context, 20),
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                      fontFamily: 'Cairo',
                    ),
                    textAlign: ResponsiveHelper.getTextAlign(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

/// Builds the task title section with compact styling
Widget _buildTaskTitleSection(BuildContext context, String title) {
  return Container(
    padding: EdgeInsets.all(ResponsiveHelper.getResponsivePadding(context) * 0.75),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [
          AppColors.primary.withValues(alpha: 0.1),
          AppColors.secondary.withValues(alpha: 0.1),
        ],
      ),
      borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveBorderRadius(context)),
      border: Border.all(
        color: AppColors.primary.withValues(alpha: 0.3),
        width: 1,
      ),
    ),
    child: Row(
      children: [
        Container(
          padding: EdgeInsets.all(ResponsiveHelper.getResponsiveSpacing(context) * 0.75),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveBorderRadius(context) * 0.75),
          ),
          child: Icon(
            Icons.assignment_outlined,
            color: AppColors.white,
            size: ResponsiveHelper.getResponsiveIconSize(context) * 0.8,
          ),
        ),
        SizedBox(width: ResponsiveHelper.getResponsiveSpacing(context) * 0.75),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _getLocalizedText('taskName'),
                style: TextStyle(
                  fontSize: ResponsiveHelper.getResponsiveFontSize(context, 13),
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                  fontFamily: 'Cairo',
                ),
              ),
              SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context) * 0.25),
              Text(
                title,
                style: TextStyle(
                  fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryText,
                  fontFamily: 'Cairo',
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

/// Builds the date information section with compact design
Widget _buildDateInfoSection(BuildContext context, Task task) {
  return Container(
    padding: EdgeInsets.all(ResponsiveHelper.getResponsivePadding(context) * 0.75),
    decoration: BoxDecoration(
      color: AppColors.background,
      borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveBorderRadius(context)),
      border: Border.all(
        color: AppColors.shadowColor,
        width: 1,
      ),
    ),
    child: Row(
      children: [
        // Creation Date
        Expanded(
          child: _buildDateItem(
            context,
            label: _getLocalizedText('creationDate'),
            date: task.createdAt != null ? _formatCreationDate(task.createdAt!) : _getLocalizedText('notSpecified'),
            icon: Icons.calendar_today_outlined,
            color: AppColors.primary,
          ),
        ),
        SizedBox(width: ResponsiveHelper.getResponsiveSpacing(context)),
        // Due Date
        Expanded(
          child: _buildDateItem(
            context,
            label: _getLocalizedText('dueDate'),
            date: task.dueDate != null ? _formatDate(task.dueDate!) : _getLocalizedText('notSpecified'),
            icon: Icons.schedule_outlined,
            color: AppColors.warning,
          ),
        ),
      ],
    ),
  );
}

/// Builds individual date item with compact design
Widget _buildDateItem(
  BuildContext context, {
  required String label,
  required String date,
  required IconData icon,
  required Color color,
}) {
  return Column(
    children: [
      Container(
        padding: EdgeInsets.all(ResponsiveHelper.getResponsiveSpacing(context) * 0.4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveBorderRadius(context) * 0.75),
        ),
        child: Icon(
          icon,
          size: ResponsiveHelper.getResponsiveIconSize(context) * 0.7,
          color: color,
        ),
      ),
      SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context) * 0.5),
      Text(
        label,
        style: TextStyle(
          fontSize: ResponsiveHelper.getResponsiveFontSize(context, 10),
          fontWeight: FontWeight.w600,
          color: color,
          fontFamily: 'Cairo',
        ),
        textAlign: TextAlign.center,
      ),
      SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context) * 0.25),
      Text(
        date,
        style: TextStyle(
          fontSize: ResponsiveHelper.getResponsiveFontSize(context, 13),
          fontWeight: FontWeight.w500,
          color: AppColors.primaryText,
          fontFamily: 'Cairo',
        ),
        textAlign: TextAlign.center,
      ),
    ],
  );
}

/// Builds the task details section with compact design
Widget _buildTaskDetailsSection(BuildContext context, Task task) {
  return Container(
    padding: EdgeInsets.all(ResponsiveHelper.getResponsivePadding(context) * 0.75),
    decoration: BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveBorderRadius(context)),
      border: Border.all(
        color: AppColors.borderColor.withValues(alpha: 0.3),
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.shadowColor,
          blurRadius: 6,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Column(
      children: [
        _buildDetailRow(
          context,
          _getLocalizedText('pickupLocation'),
          task.pickupLocation?.name ?? _getLocalizedText('notSpecified'),
          Icons.location_on_outlined,
        ),
        SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context) * 0.75),
        _buildDetailRow(
          context,
          _getLocalizedText('dropoffLocation'),
          task.dropoffLocation?.name ?? _getLocalizedText('notSpecified'),
          Icons.location_off_outlined,
        ),
        SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context) * 0.75),
        _buildDetailRow(
          context,
          _getLocalizedText('supervisor'),
          task.supervisorName ?? _getLocalizedText('notSpecified'),
          Icons.person_outline,
        ),
        SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context) * 0.75),
        _buildDetailRow(
          context,
          _getLocalizedText('taskStatus'),
          TaskStatusHelper.getLocalizedStatusText(task.status),
          Icons.info_outline,
          statusValue: task.status,
        ),
      ],
    ),
  );
}

/// Builds individual detail row with compact icon design
Widget _buildDetailRow(
  BuildContext context,
  String title,
  String value,
  IconData icon, {
  String? statusValue,
}) {
  Color statusColor = AppColors.primary;
  if (statusValue != null) {
    statusColor = TaskStatusHelper.getTaskStatusColor(statusValue);
  }

  return Row(
    children: [
      Container(
        padding: EdgeInsets.all(ResponsiveHelper.getResponsiveSpacing(context) * 0.4),
        decoration: BoxDecoration(
          color: statusValue != null ? statusColor.withValues(alpha: 0.1) : AppColors.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveBorderRadius(context) * 0.5),
        ),
        child: Icon(
          icon,
          size: ResponsiveHelper.getResponsiveIconSize(context) * 0.65,
          color: statusValue != null ? statusColor : AppColors.primary,
        ),
      ),
      SizedBox(width: ResponsiveHelper.getResponsiveSpacing(context) * 0.75),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: ResponsiveHelper.getResponsiveFontSize(context, 11),
                fontWeight: FontWeight.w600,
                color: AppColors.secondaryText,
                fontFamily: 'Cairo',
              ),
            ),
            SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context) * 0.25),
            Text(
              value,
              style: TextStyle(
                fontSize: ResponsiveHelper.getResponsiveFontSize(context, 14),
                fontWeight: FontWeight.w500,
                color: statusValue != null ? statusColor : AppColors.primaryText,
                fontFamily: 'Cairo',
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

/// Builds the description section with compact design
Widget _buildDescriptionSection(BuildContext context, String description) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Container(
        padding: EdgeInsets.symmetric(
          horizontal: ResponsiveHelper.getResponsivePadding(context) * 0.75,
          vertical: ResponsiveHelper.getResponsiveSpacing(context) * 0.5,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.primary.withValues(alpha: 0.1),
              AppColors.secondary.withValues(alpha: 0.1),
            ],
          ),
          borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveBorderRadius(context) * 0.75),
          border: Border.all(
            color: AppColors.primary.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.description_outlined,
              color: AppColors.primary,
              size: ResponsiveHelper.getResponsiveIconSize(context) * 0.65,
            ),
            SizedBox(width: ResponsiveHelper.getResponsiveSpacing(context) * 0.4),
            Text(
              _getLocalizedText('additionalDetails'),
              style: TextStyle(
                fontSize: ResponsiveHelper.getResponsiveFontSize(context, 14),
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
                fontFamily: 'Cairo',
              ),
            ),
          ],
        ),
      ),
      SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context) * 0.75),
      Container(
        padding: EdgeInsets.all(ResponsiveHelper.getResponsivePadding(context)),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveBorderRadius(context)),
          border: Border.all(
            color: AppColors.shadowColor,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowColor,
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          description.isNotEmpty ? description : _getLocalizedText('notSpecified'),
          style: TextStyle(
            fontSize: ResponsiveHelper.getResponsiveFontSize(context, 14),
            color: AppColors.primaryText,
            fontFamily: 'Cairo',
            height: 1.6,
            letterSpacing: 0.2,
          ),
          textAlign: ResponsiveHelper.getTextAlign(),
          textDirection: ResponsiveHelper.getTextDirection(),
        ),
      ),
    ],
  );
}
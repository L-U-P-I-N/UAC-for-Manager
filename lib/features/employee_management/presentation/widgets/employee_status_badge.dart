import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_styles.dart';
// import '../../../../../theme/app_colors.dart';
// import '../../../../../theme/app_styles.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_text.dart';

/// Employee status badge widget following Clean Architecture
/// Displays employee status with appropriate colors and styling
class EmployeeStatusBadge extends StatelessWidget {
  final String status;
  final double? fontSize;
  final EdgeInsets? padding;

  const EmployeeStatusBadge({
    super.key,
    required this.status,
    this.fontSize,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final statusInfo = _getStatusInfo(status);
    final defaultFontSize = ResponsiveHelper.getValue(context, 11, 12, 13);
    final defaultPadding = EdgeInsets.symmetric(
      horizontal: ResponsiveHelper.getValue(context, 8, 10, 12),
      vertical: ResponsiveHelper.getValue(context, 4, 5, 6),
    );

    return Container(
      padding: padding ?? defaultPadding,
      decoration: BoxDecoration(
        color: statusInfo.backgroundColor,
        borderRadius: BorderRadius.circular(
          ResponsiveHelper.getValue(context, 12, 14, 16),
        ),
        border: Border.all(
          color: statusInfo.borderColor,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Status indicator dot
          Container(
            width: ResponsiveHelper.getValue(context, 6, 7, 8),
            height: ResponsiveHelper.getValue(context, 6, 7, 8),
            decoration: BoxDecoration(
              color: statusInfo.dotColor,
              shape: BoxShape.circle,
            ),
          ),
          
          SizedBox(width: ResponsiveHelper.getValue(context, 4, 5, 6)),
          
          // Status text
          ResponsiveText(
            statusInfo.displayName,
            style: AppStyles.getCaptionStyle(context).copyWith(
              fontSize: fontSize ?? defaultFontSize,
              fontWeight: FontWeight.w600,
              color: statusInfo.textColor,
            ),
          ),
        ],
      ),
    );
  }

  StatusInfo _getStatusInfo(String status) {
    switch (status.toLowerCase()) {
      case 'active':
      case 'نشط':
        return StatusInfo(
          displayName: 'active'.tr,
          backgroundColor: Colors.green.withValues(alpha: 0.1),
          borderColor: Colors.green.withValues(alpha: 0.3),
          textColor: Colors.green.shade700,
          dotColor: Colors.green,
        );
      
      case 'suspended':
      case 'معلق':
      case 'موقوف':
        return StatusInfo(
          displayName: 'suspended'.tr,
          backgroundColor: Colors.red.withValues(alpha: 0.1),
          borderColor: Colors.red.withValues(alpha: 0.3),
          textColor: Colors.red.shade700,
          dotColor: Colors.red,
        );
      
      case 'offline':
      case 'غير متصل':
      case 'غير نشط':
        return StatusInfo(
          displayName: 'offline'.tr,
          backgroundColor: Colors.grey.withValues(alpha: 0.1),
          borderColor: Colors.grey.withValues(alpha: 0.3),
          textColor: Colors.grey.shade700,
          dotColor: Colors.grey,
        );
      
      default:
        return StatusInfo(
          displayName: status,
          backgroundColor: AppColors.cardBackground,
          borderColor: AppColors.borderColor,
          textColor: AppColors.textSecondary,
          dotColor: AppColors.textSecondary,
        );
    }
  }
}

/// Status information data class
class StatusInfo {
  final String displayName;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;
  final Color dotColor;

  const StatusInfo({
    required this.displayName,
    required this.backgroundColor,
    required this.borderColor,
    required this.textColor,
    required this.dotColor,
  });
}

/// Extended status badge with icon
class EmployeeStatusBadgeWithIcon extends StatelessWidget {
  final String status;
  final double? fontSize;
  final EdgeInsets? padding;
  final bool showIcon;

  const EmployeeStatusBadgeWithIcon({
    super.key,
    required this.status,
    this.fontSize,
    this.padding,
    this.showIcon = true,
  });

  @override
  Widget build(BuildContext context) {
    final statusInfo = _getStatusInfo(status);
    final defaultFontSize = ResponsiveHelper.getValue(context, 11, 12, 13);
    final defaultPadding = EdgeInsets.symmetric(
      horizontal: ResponsiveHelper.getValue(context, 8, 10, 12),
      vertical: ResponsiveHelper.getValue(context, 4, 5, 6),
    );

    return Container(
      padding: padding ?? defaultPadding,
      decoration: BoxDecoration(
        color: statusInfo.backgroundColor,
        borderRadius: BorderRadius.circular(
          ResponsiveHelper.getValue(context, 12, 14, 16),
        ),
        border: Border.all(
          color: statusInfo.borderColor,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Status icon
          if (showIcon) ...[
            Icon(
              statusInfo.icon,
              size: ResponsiveHelper.getValue(context, 12, 14, 16),
              color: statusInfo.textColor,
            ),
            SizedBox(width: ResponsiveHelper.getValue(context, 4, 5, 6)),
          ],
          
          // Status text
          ResponsiveText(
            statusInfo.displayName,
            style: AppStyles.getCaptionStyle(context).copyWith(
              fontSize: fontSize ?? defaultFontSize,
              fontWeight: FontWeight.w600,
              color: statusInfo.textColor,
            ),
          ),
        ],
      ),
    );
  }

  StatusInfoWithIcon _getStatusInfo(String status) {
    switch (status.toLowerCase()) {
      case 'active':
      case 'نشط':
        return StatusInfoWithIcon(
          displayName: 'active'.tr,
          backgroundColor: Colors.green.withValues(alpha: 0.1),
          borderColor: Colors.green.withValues(alpha: 0.3),
          textColor: Colors.green.shade700,
          icon: Icons.check_circle,
        );
      
      case 'suspended':
      case 'معلق':
      case 'موقوف':
        return StatusInfoWithIcon(
          displayName: 'suspended'.tr,
          backgroundColor: Colors.red.withValues(alpha: 0.1),
          borderColor: Colors.red.withValues(alpha: 0.3),
          textColor: Colors.red.shade700,
          icon: Icons.block,
        );
      
      case 'offline':
      case 'غير متصل':
      case 'غير نشط':
        return StatusInfoWithIcon(
          displayName: 'offline'.tr,
          backgroundColor: Colors.grey.withValues(alpha: 0.1),
          borderColor: Colors.grey.withValues(alpha: 0.3),
          textColor: Colors.grey.shade700,
          icon: Icons.offline_bolt,
        );
      
      default:
        return StatusInfoWithIcon(
          displayName: status,
          backgroundColor: AppColors.cardBackground,
          borderColor: AppColors.borderColor,
          textColor: AppColors.textSecondary,
          icon: Icons.help_outline,
        );
    }
  }
}

/// Status information with icon data class
class StatusInfoWithIcon {
  final String displayName;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;
  final IconData icon;

  const StatusInfoWithIcon({
    required this.displayName,
    required this.backgroundColor,
    required this.borderColor,
    required this.textColor,
    required this.icon,
  });
}

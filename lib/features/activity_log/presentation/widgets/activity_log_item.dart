import 'package:flutter/material.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import '../../../../../theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_text.dart';

import '../../data/entities/activity_log_entry.dart';

/// Reusable Activity Log Item Widget
/// Used across Dashboard, Reports, and Activity Log screens
/// Enhanced with professional Material Design 3 styling matching Tasks/Employees cards
class ActivityLogItem extends StatefulWidget {
  final ActivityLogEntry activity;
  final bool isCompact;
  final bool showTimeline;
  final bool isLast;
  final VoidCallback? onTap;

  const ActivityLogItem({
    super.key,
    required this.activity,
    this.isCompact = false,
    this.showTimeline = false,
    this.isLast = false,
    this.onTap,
  });

  @override
  State<ActivityLogItem> createState() => _ActivityLogItemState();
}

class _ActivityLogItemState extends State<ActivityLogItem>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _elevationAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.98).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _elevationAnimation = Tween<double>(begin: 1.0, end: 0.5).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    setState(() {
      _isPressed = true;
    });
    _animationController.forward();
  }

  void _handleTapUp(TapUpDetails details) {
    setState(() {
      _isPressed = false;
    });
    _animationController.reverse();
  }

  void _handleTapCancel() {
    setState(() {
      _isPressed = false;
    });
    _animationController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final Color activityColor = Color(widget.activity.type.color);

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: GestureDetector(
            onTapDown: _handleTapDown,
            onTapUp: _handleTapUp,
            onTapCancel: _handleTapCancel,
            onTap: widget.onTap ?? () => _showActivityDetails(context),
            child: Container(
              margin: EdgeInsets.symmetric(
                horizontal: widget.isCompact ? 8 : 8,
                vertical: widget.isCompact ? 4 : 6,
              ),
              child: Stack(
                children: [
                  // Main card container
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFFE1E5E9),
                        width: 1,
                      ),
                      // Material Design 3 elevation with subtle shadows
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(
                            alpha: 0.08 * _elevationAnimation.value,
                          ),
                          blurRadius: 8 * _elevationAnimation.value,
                          offset: Offset(0, 2 * _elevationAnimation.value),
                          spreadRadius: 1,
                        ),
                        BoxShadow(
                          color: activityColor.withValues(
                            alpha: 0.1 * _elevationAnimation.value,
                          ),
                          blurRadius: 12 * _elevationAnimation.value,
                          offset: Offset(0, 4 * _elevationAnimation.value),
                        ),
                      ],
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        // Subtle press effect overlay
                        color:
                            _isPressed
                                ? activityColor.withValues(alpha: 0.05)
                                : Colors.transparent,
                      ),
                      child:
                          widget.showTimeline
                              ? _buildTimelineLayout(activityColor)
                              : _buildStandardLayout(activityColor),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  /// Build standard layout (for Activity Log screen and Reports)
  Widget _buildStandardLayout(Color activityColor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Activity icon
        Container(
          padding: EdgeInsets.all(widget.isCompact ? 8 : 10),
          decoration: BoxDecoration(
            color: activityColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(widget.isCompact ? 8 : 10),
            border: Border.all(
              color: activityColor.withValues(alpha: 0.3),
              width: 1.5,
            ),
          ),
          child: Icon(
            _getActivityIcon(),
            color: activityColor,
            size: widget.isCompact ? 18 : 22,
          ),
        ),

        SizedBox(width: widget.isCompact ? 12 : 16),

        // Activity content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title and priority
              Row(
                children: [
                  Expanded(
                    child: ResponsiveText(
                      widget.activity.title,
                      baseFontSize: widget.isCompact ? 15 : 20,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Cairo',
                      ),
                      textDirection: TextDirection.rtl,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                ],
              ),

              SizedBox(height: widget.isCompact ? 4 : 6),

              // Subtitle
              ResponsiveText(
                widget.activity.subtitle,
                baseFontSize: widget.isCompact ? 11 : 13,
                style: TextStyle(
                  color: AppColors.secondaryText,
                  fontFamily: 'Cairo',
                ),
                textDirection: TextDirection.rtl,
                maxLines: widget.isCompact ? 1 : 2,
                overflow: TextOverflow.ellipsis,
              ),

              SizedBox(height: widget.isCompact ? 6 : 8),

              // Employee and timestamp
              Row(
                children: [
                  Icon(
                    Icons.person_rounded,
                    size: widget.isCompact ? 12 : 14,
                    color: AppColors.secondaryText,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: ResponsiveText(
                      ' ${widget.activity.userRole ?? "بدون دور"}',
                      baseFontSize: widget.isCompact ? 12 : 14,
                      style: TextStyle(
                        color: AppColors.secondaryText,
                        fontFamily: 'Cairo',
                      ),
                      textDirection: TextDirection.rtl,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: activityColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ResponsiveText(
                      _formatTimestamp(),
                      baseFontSize: widget.isCompact ? 10 : 12,
                      style: TextStyle(
                        color: activityColor,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ),
                ],
              ),

              if (!widget.isCompact) ...[
                const SizedBox(height: 8),
                // Activity type badge
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: activityColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: activityColor.withValues(alpha: 0.3),
                        ),
                      ),
                      child: ResponsiveText(
                        widget.activity.type.arabicLabel,
                        baseFontSize: 10,
                        style: TextStyle(
                          color: activityColor,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ),
                    const Spacer(),
                    if (widget.onTap == null)
                      Icon(
                        Icons.info_outline_rounded,
                        size: 16,
                        color: AppColors.secondaryText,
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  /// Build timeline layout (for Dashboard today activities)
  Widget _buildTimelineLayout(Color activityColor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline indicator
        Column(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: activityColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: activityColor.withValues(alpha: 0.3)),
              ),
              child: Icon(_getActivityIcon(), color: activityColor, size: 14),
            ),
            if (!widget.isLast) ...[
              const SizedBox(height: 4),
              Container(
                width: 2,
                height: 30,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      activityColor.withValues(alpha: 0.3),
                      AppColors.borderColor.withValues(alpha: 0.1),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),

        const SizedBox(width: 12),

        // Activity content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: ResponsiveText(
                      widget.activity.title,
                      baseFontSize: 13,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Cairo',
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: activityColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ResponsiveText(
                      _formatTimeOnly(),
                      baseFontSize: 10,
                      style: TextStyle(
                        color: activityColor,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 4),

              ResponsiveText(
                widget.activity.subtitle,
                baseFontSize: 12,
                style: TextStyle(
                  color: AppColors.secondaryText,
                  fontFamily: 'Cairo',
                ),
                textDirection: TextDirection.rtl,
              ),

              const SizedBox(height: 4),

              Row(
                children: [
                  Icon(
                    Icons.person_rounded,
                    size: 12,
                    color: AppColors.secondaryText,
                  ),
                  const SizedBox(width: 4),
                  ResponsiveText(
                    widget.activity.employeeName,
                    baseFontSize: 11,
                    style: TextStyle(
                      color: AppColors.secondaryText,
                      fontFamily: 'Cairo',
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Get activity icon based on type
  IconData _getActivityIcon() {
    switch (widget.activity.type) {
      case ActivityType.taskCompleted:
        return Icons.check_circle_rounded;
      case ActivityType.taskCreated:
        return Icons.add_task_rounded;
      case ActivityType.taskUpdated:
        return Icons.edit_rounded;
      case ActivityType.taskAssigned:
        return Icons.assignment_rounded;
      case ActivityType.employeeAdded:
        return Icons.person_add_rounded;
      case ActivityType.employeeUpdated:
        return Icons.person_rounded;
      case ActivityType.employeeLogin:
        return Icons.login_rounded;
      case ActivityType.employeeLogout:
        return Icons.logout_rounded;
      case ActivityType.vehicleAdded:
        return Icons.add_rounded;
      case ActivityType.vehicleUpdated:
        return Icons.directions_car_rounded;
      case ActivityType.vehicleMaintenanceScheduled:
        return Icons.schedule_rounded;
      case ActivityType.vehicleMaintenanceCompleted:
        return Icons.build_rounded;
      case ActivityType.reportGenerated:
        return Icons.description_rounded;
      case ActivityType.reportExported:
        return Icons.file_download_rounded;
      case ActivityType.systemAlert:
        return Icons.warning_rounded;
      case ActivityType.systemMaintenance:
        return Icons.settings_rounded;
      case ActivityType.userAuthentication:
        return Icons.security_rounded;
      case ActivityType.dataBackup:
        return Icons.backup_rounded;
    }
  }

  /// Format timestamp for display
  String _formatTimestamp() {
    final DateTime now = DateTime.now();
    final Duration difference = now.difference(widget.activity.timestamp);

    if (difference.inMinutes < 1) {
      return 'الآن';
    } else if (difference.inMinutes < 60) {
      return 'منذ ${difference.inMinutes} دقيقة';
    } else if (difference.inHours < 24) {
      return 'منذ ${difference.inHours} ساعة';
    } else if (difference.inDays < 7) {
      return 'منذ ${difference.inDays} يوم';
    } else {
      return '${widget.activity.timestamp.day}/${widget.activity.timestamp.month}';
    }
  }

  /// Format time only (for timeline view)
  String _formatTimeOnly() {
    final int hour = widget.activity.timestamp.hour;
    final int minute = widget.activity.timestamp.minute;
    final String period = hour >= 12 ? 'م' : 'ص';
    final int displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);

    return '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
  }

  /// Show activity details dialog
  void _showActivityDetails(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Row(
              children: [
                Icon(
                  _getActivityIcon(),
                  color: Color(widget.activity.type.color),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    widget.activity.title,
                    style: const TextStyle(fontFamily: 'Cairo'),
                    textDirection: TextDirection.rtl,
                  ),
                ),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.activity.subtitle,
                  style: const TextStyle(fontFamily: 'Cairo'),
                  textDirection: TextDirection.rtl,
                ),
                const SizedBox(height: 12),
                _buildDetailRow('الموظف:', widget.activity.employeeName),
                _buildDetailRow('النوع:', widget.activity.type.arabicLabel),
                _buildDetailRow('التوقيت:', _formatFullTimestamp()),
                if (widget.activity.relatedEntityId != null)
                  _buildDetailRow(
                    'المعرف المرتبط:',
                    widget.activity.relatedEntityId!,
                  ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text(
                  'إغلاق',
                  style: TextStyle(fontFamily: 'Cairo'),
                ),
              ),
            ],
          ),
    );
  }

  /// Build detail row for dialog
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.secondaryText,
                fontFamily: 'Cairo',
              ),
              textDirection: TextDirection.rtl,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontFamily: 'Cairo'),
              textDirection: TextDirection.rtl,
            ),
          ),
        ],
      ),
    );
  }

  /// Format full timestamp for details
  String _formatFullTimestamp() {
    final List<String> arabicMonths = [
      'يناير',
      'فبراير',
      'مارس',
      'أبريل',
      'مايو',
      'يونيو',
      'يوليو',
      'أغسطس',
      'سبتمبر',
      'أكتوبر',
      'نوفمبر',
      'ديسمبر',
    ];

    final String month = arabicMonths[widget.activity.timestamp.month - 1];
    final int hour = widget.activity.timestamp.hour;
    final int minute = widget.activity.timestamp.minute;
    final String period = hour >= 12 ? 'مساءً' : 'صباحاً';
    final int displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);

    return '${widget.activity.timestamp.day} $month ${widget.activity.timestamp.year} - ${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
  }
}

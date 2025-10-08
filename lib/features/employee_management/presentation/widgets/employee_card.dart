import 'package:flutter/material.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_styles.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/domain/entities/employee_entity.dart';

class EmployeeCard extends StatelessWidget {
  final EmployeeEntity employee;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const EmployeeCard({
    Key? key,
    required this.employee,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final spacing = AppStyles.getSpacing(context);
    final avatarSize = ResponsiveHelper.getValue(context, 50, 55, 60);

    return Container(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5), // Light grey background
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primary, // Blue border
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: EdgeInsets.all(spacing),
            child: Column(
              children: [
                Row(
                  textDirection: TextDirection.rtl,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Avatar with status indicator
                    Stack(
                      children: [
                        Container(
                          width: avatarSize,
                          height: avatarSize,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,

                            color: AppColors.primary.withOpacity(0.1),
                            border: Border.all(
                              color: AppColors.primary,
                              width: 2,
                            ),
                          ),

                          child: ClipOval(
                            child: Icon(
                              Icons.person,
                              size: avatarSize * 0.6,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        // Status indicator
                        // Positioned(
                        //   bottom: 2,
                        //   right: 2,
                        //   child: Container(
                        //     width: avatarSize * 0.25,
                        //     height: avatarSize * 0.25,
                        //     decoration: BoxDecoration(
                        //       shape: BoxShape.circle,
                        //       color: _getStatusColor(employee.status ?? 'active'),
                        //       border: Border.all(
                        //         color: Colors.white,
                        //         width: 2,
                        //       ),
                        //     ),
                        //   ),
                        // ),
                      ],
                    ),
                    SizedBox(width: spacing * 1.5),
                    // Employee info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            employee.fullName,
                            style: AppStyles.getBodyStyle(context).copyWith(
                              fontSize: ResponsiveHelper.getValue(
                                context,
                                16,
                                17,
                                18,
                              ),
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF111827),
                              fontFamily: 'Cairo',
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: spacing * 0.4),
                          Text(
                            employee.roleName ?? '',
                            style: AppStyles.getCaptionStyle(context).copyWith(
                              fontSize: ResponsiveHelper.getValue(
                                context,
                                14,
                                15,
                                16,
                              ),
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF374151),
                              fontFamily: 'Cairo',
                            ),
                          ),
                          SizedBox(height: spacing * 0.5),
                          // Status badge
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: ResponsiveHelper.getValue(context, 10, 12, 14),
                              vertical: ResponsiveHelper.getValue(context, 6, 7, 8),
                            ),
                            decoration: BoxDecoration(
                              color: _getStatusColor(employee.status ?? 'active').withOpacity(0.15),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: _getStatusColor(employee.status ?? 'active').withOpacity(0.4),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              _getStatusDisplayName(employee.status ?? 'active'),
                              style: AppStyles.getCaptionStyle(context).copyWith(
                                fontSize: ResponsiveHelper.getValue(context, 12, 13, 14),
                                fontWeight: FontWeight.w600,
                                color: _getStatusColor(employee.status ?? 'active'),
                                fontFamily: 'Cairo',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: spacing),
                // Action buttons
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F9FA),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFFE1E5E9),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Edit button
                      _buildActionButton(
                        icon: Icons.edit_rounded,
                        color: const Color(0xFF2196F3),
                        tooltip: 'تعديل الموظف',
                        onPressed: onEdit,
                      ),
                      SizedBox(width: 12),
                      // Info button
                      _buildActionButton(
                        icon: Icons.info_rounded,
                        color: const Color(0xFFFF9800),
                        tooltip: 'تفاصيل إضافية',
                        onPressed: onTap,
                      ),
                      SizedBox(width: 12),
                      // Delete button
                      _buildActionButton(
                        icon: Icons.delete_rounded,
                        color: const Color(0xFFF44336),
                        tooltip: 'حذف الموظف',
                        onPressed: onDelete,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required Color color,
    required String tooltip,
    required VoidCallback onPressed,
  }) {
    return Tooltip(
      message: tooltip,
      textStyle: const TextStyle(
        fontSize: 12,
        fontFamily: 'Cairo',
        color: Colors.white,
      ),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Container(
        width: 35,
        height: 35,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.2), width: 1),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.15),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(12),
            splashColor: color.withOpacity(0.2),
            highlightColor: color.withOpacity(0.1),
            child: Center(child: Icon(icon, size: 20, color: color)),
          ),
        ),
      ),
    );
  }

  String _getStatusDisplayName(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return 'نشط';
      case 'offline':
        return 'غير متصل';
      case 'suspended':
        return 'متوقف';
      default:
        return status;
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return const Color(0xFF10B981); // Green for Active
      case 'offline':
        return const Color(0xFFF59E0B); // Orange for Offline
      case 'suspended':
        return const Color(0xFFEF4444); // Red for Suspended
      default:
        return const Color(0xFF6B7280); // Default gray
    }
  }
}

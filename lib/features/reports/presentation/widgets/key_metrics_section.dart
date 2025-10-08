import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import '../../../../../theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_text.dart';

import '../controllers/reports_controller.dart';

/// Key metrics section displaying important statistics
class KeyMetricsSection extends StatelessWidget {
  const KeyMetricsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ReportsController>();
    final double titleFontSize = ResponsiveHelper.getResponsiveFontSize(context, 20);
    final bool isMobile = ResponsiveHelper.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Enhanced section title with better emphasis
        Container(
          padding: const EdgeInsets.all(16), // MD3 16dp padding
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.2),
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.analytics_rounded,
                  color: AppColors.primary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12), // MD3 12dp spacing
              Expanded(
                child: ResponsiveText(
                  'المؤشرات الرئيسية',
                  baseFontSize: titleFontSize + 2, // Slightly larger for emphasis
                  style: const TextStyle(
                    fontWeight: FontWeight.w800, // Enhanced weight for emphasis
                    fontFamily: 'Cairo',
                    color: AppColors.primaryText,
                    letterSpacing: 0.2,
                  ),
                  textDirection: TextDirection.rtl,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24), // Enhanced spacing

        // Metrics grid
        isMobile ? _buildMobileLayout(controller) : _buildDesktopLayout(controller),
      ],
    );
  }

  /// Builds mobile layout (single column) with enhanced spacing
  Widget _buildMobileLayout(ReportsController controller) {
    return Column(
      children: [
        _buildMetricCard(
          'إجمالي المهام',
          controller.totalTasks.value.toString(),
          Icons.assignment_rounded,
          AppColors.primary,
          'مهمة',
          controller.completionPercentage,
        ),
        const SizedBox(height: 16), // Enhanced spacing for better separation
        _buildMetricCard(
          'إجمالي الموظفين',
          controller.totalEmployees.value.toString(),
          Icons.people_rounded,
          AppColors.success,
          'موظف',
          controller.activeEmployeePercentage,
        ),
        const SizedBox(height: 16), // Enhanced spacing for better separation
        _buildMetricCard(
          'إجمالي المركبات',
          controller.totalVehicles.value.toString(),
          Icons.directions_car_rounded,
          AppColors.warning,
          'مركبة',
          controller.availableVehiclePercentage,
        ),
      ],
    );
  }

  /// Builds desktop layout (grid) with enhanced spacing
  Widget _buildDesktopLayout(ReportsController controller) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: ResponsiveHelper.isTablet(Get.context!) ? 2 : 3, // Better layout on desktop
      childAspectRatio: 1.1, // Better aspect ratio for enhanced content
      crossAxisSpacing: 20, // Enhanced spacing between cards
      mainAxisSpacing: 20, // Enhanced spacing between rows
      children: [
        _buildMetricCard(
          'إجمالي المهام',
          controller.totalTasks.value.toString(),
          Icons.assignment_rounded,
          AppColors.primary,
          'مهمة',
          controller.completionPercentage,
        ),
        _buildMetricCard(
          'إجمالي الموظفين',
          controller.totalEmployees.value.toString(),
          Icons.people_rounded,
          AppColors.success,
          'موظف',
          controller.activeEmployeePercentage,
        ),
        _buildMetricCard(
          'إجمالي المركبات',
          controller.totalVehicles.value.toString(),
          Icons.directions_car_rounded,
          AppColors.warning,
          'مركبة',
          controller.availableVehiclePercentage,
        ),
      ],
    );
  }

  /// Builds individual metric card with enhanced MD3 styling
  Widget _buildMetricCard(
    String title,
    String value,
    IconData icon,
    Color color,
    String unit,
    double percentage,
  ) {
    return Card(
      elevation: 2, // Reduced elevation for MD3 compliance
      shadowColor: color.withValues(alpha: 0.15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withValues(alpha: 0.3), // Enhanced border visibility
            width: 1.5,
          ),
          gradient: LinearGradient(
            colors: [
              AppColors.cardBackground,
              color.withValues(alpha: 0.04), // Subtle color hint
            ],
            begin: AlignmentDirectional.topStart, // RTL-friendly gradient
            end: AlignmentDirectional.bottomEnd,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20), // MD3 20dp padding
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with icon and percentage badge
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.15), // Enhanced background
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: color.withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                    child: Icon(
                      icon,
                      color: color,
                      size: 26, // Slightly larger for better emphasis
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), // Enhanced padding
                    decoration: BoxDecoration(
                      color: percentage >= 75 ? AppColors.success : AppColors.warning,
                      borderRadius: BorderRadius.circular(16), // More rounded for MD3
                      boxShadow: [
                        BoxShadow(
                          color: (percentage >= 75 ? AppColors.success : AppColors.warning).withValues(alpha: 0.3),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      '${percentage.toStringAsFixed(1)}%',
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 13, // Slightly larger for better emphasis
                        fontWeight: FontWeight.w700, // Enhanced weight
                        fontFamily: 'Cairo',
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 20), // Enhanced spacing
              
              // Value with enhanced typography
              ResponsiveText(
                value,
                baseFontSize: 36, // Larger for better emphasis
                style: TextStyle(
                  fontWeight: FontWeight.w800, // Enhanced weight for emphasis
                  color: color,
                  fontFamily: 'Cairo',
                  letterSpacing: 0.5,
                ),
              ),
              
              const SizedBox(height: 8), // Enhanced spacing
              
              // Title with enhanced typography
              ResponsiveText(
                title,
                baseFontSize: 16, // Larger for better readability
                style: const TextStyle(
                  fontWeight: FontWeight.w700, // Enhanced weight for emphasis
                  color: AppColors.primaryText,
                  fontFamily: 'Cairo',
                  letterSpacing: 0.1,
                ),
                textDirection: TextDirection.rtl,
              ),
              
              const SizedBox(height: 16), // Enhanced spacing
              
              // Progress indicator with enhanced styling
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: color.withValues(alpha: 0.2),
                    width: 0.5,
                  ),
                ),
                child: LinearProgressIndicator(
                  value: percentage / 100,
                  backgroundColor: color.withValues(alpha: 0.1),
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                  borderRadius: BorderRadius.circular(6),
                  minHeight: 8, // Enhanced height for better visibility
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

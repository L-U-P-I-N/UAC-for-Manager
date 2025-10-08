import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_text.dart';
import '../controllers/reports_controller.dart';

class ExportOptionsSection extends StatelessWidget {
  const ExportOptionsSection({super.key});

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
            color: AppColors.secondary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.secondary.withValues(alpha: 0.2),
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.file_download_outlined,
                  color: AppColors.secondary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12), // MD3 12dp spacing
              Expanded(
                child: ResponsiveText(
                  'خيارات التصدير والمشاركة',
                  baseFontSize: titleFontSize , // Slightly larger for emphasis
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

        Card(
          elevation: 2, // Reduced elevation for MD3 compliance
          shadowColor: AppColors.secondary.withValues(alpha: 0.15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.secondary.withValues(alpha: 0.3), // Enhanced border
                width: 1.5,
              ),
              gradient: LinearGradient(
                colors: [
                  AppColors.cardBackground,
                  AppColors.secondary.withValues(alpha: 0.03),
                ],
                begin: AlignmentDirectional.topStart,
                end: AlignmentDirectional.bottomEnd,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24), // Enhanced padding
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildExportHeader(),
                  const SizedBox(height: 24), // Enhanced spacing
                  _buildExportOptionsGrid(context, isMobile, controller),
                  const SizedBox(height: 24), // Enhanced spacing
                  _buildQuickActionsSection(controller),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildExportHeader() {
    return Container(
      padding: const EdgeInsets.all(16), // MD3 16dp padding
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.2),
          width: 1.2,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.file_download_rounded,
              color: AppColors.primary,
              size: 24, // Larger for emphasis
            ),
          ),
          const SizedBox(width: 16), // Enhanced spacing
          const ResponsiveText(
            'تصدير التقارير',
            baseFontSize: 18, // Larger for emphasis
            style: TextStyle(
              fontWeight: FontWeight.w700, // Enhanced weight for emphasis
              fontFamily: 'Cairo',
              color: AppColors.primaryText,
              letterSpacing: 0.1,
            ),
            textDirection: TextDirection.rtl,
          ),
        ],
      ),
    );
  }

  Widget _buildExportOptionsGrid(BuildContext context, bool isMobile, ReportsController controller) {
    if (isMobile) {
      return Column(
        children: [
          // _buildExportOption(
          //   'تصدير PDF',
          //   'تقرير شامل بصيغة PDF',
          //   Icons.picture_as_pdf_rounded,
          //   Colors.red,
          //   controller.exportToPDF,
          // ),
          // const SizedBox(height: 16), // Enhanced spacing
          _buildExportOption(
            'تصدير Excel',
            'بيانات تفصيلية بصيغة Excel',
            Icons.table_chart_rounded,
            Colors.green,
            controller.exportToExcel,
          ),
          const SizedBox(height: 16), // Enhanced spacing
          _buildExportOption(
            'مشاركة التقرير',
            'مشاركة عبر البريد الإلكتروني',
            Icons.share_rounded,
            AppColors.primary,
            controller.shareReport,
          ),
          const SizedBox(height: 16), // Enhanced spacing
          _buildExportOption(
            'طباعة التقرير',
            'طباعة مباشرة للتقرير',
            Icons.print_rounded,
            AppColors.secondaryText,
            controller.printReport,
          ),
        ],
      );
    } else {
      return Column(
        children: [
          Row(
            children: [
              // Expanded(
              //   child: _buildExportOption(
              //     'تصدير PDF',
              //     'تقرير شامل بصيغة PDF',
              //     Icons.picture_as_pdf_rounded,
              //     Colors.red,
              //     controller.exportToPDF,
              //   ),
              // ),
              const SizedBox(width: 20), // Enhanced spacing
              Expanded(
                child: _buildExportOption(
                  'تصدير Excel',
                  'بيانات تفصيلية بصيغة Excel',
                  Icons.table_chart_rounded,
                  Colors.green,
                  controller.exportToExcel,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20), // Enhanced spacing
          Row(
            children: [
              Expanded(
                child: _buildExportOption(
                  'مشاركة التقرير',
                  'مشاركة عبر البريد الإلكتروني',
                  Icons.share_rounded,
                  AppColors.primary,
                  controller.shareReport,
                ),
              ),
              const SizedBox(width: 20), // Enhanced spacing
              Expanded(
                child: _buildExportOption(
                  'طباعة التقرير',
                  'طباعة مباشرة للتقرير',
                  Icons.print_rounded,
                  AppColors.secondaryText,
                  controller.printReport,
                ),
              ),
            ],
          ),
        ],
      );
    }
  }

  Widget _buildQuickActionsSection(ReportsController controller) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.flash_on_rounded, color: AppColors.primary, size: 18),
              const SizedBox(width: 8),
              const Text(
                'إجراءات سريعة',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
                textDirection: TextDirection.rtl,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildQuickActionChip('تقرير يومي', Icons.today_rounded, controller.generateDailyReport),
              _buildQuickActionChip('تقرير أسبوعي', Icons.view_week_rounded, controller.generateWeeklyReport),
              _buildQuickActionChip('تقرير شهري', Icons.calendar_month_rounded, controller.generateMonthlyReport),
              _buildQuickActionChip('تقرير مخصص', Icons.tune_rounded, controller.generateCustomReport),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildExportOption(
    String title,
    String description,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(20), // Enhanced padding
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.06), // Enhanced background
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withValues(alpha: 0.3), // Enhanced border
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(14), // Enhanced padding
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: color.withValues(alpha: 0.2),
                  width: 1,
                ),
              ),
              child: Icon(icon, color: color, size: 26), // Larger icon
            ),
            const SizedBox(width: 20), // Enhanced spacing
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w700, // Enhanced weight for emphasis
                      fontSize: 16, // Larger for emphasis
                      color: color,
                      letterSpacing: 0.1,
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                  const SizedBox(height: 6), // Enhanced spacing
                  Text(
                    description,
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 13, // Slightly larger
                      fontWeight: FontWeight.w500, // Enhanced weight
                      color: AppColors.secondaryText,
                      letterSpacing: 0.1,
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.arrow_forward_ios_rounded,
                color: color,
                size: 18, // Larger icon
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionChip(
    String label,
    IconData icon,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.primary.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: AppColors.primary),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.primary,
                fontFamily: 'Cairo',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
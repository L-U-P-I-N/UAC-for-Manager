import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_text.dart';
import '../controllers/reports_controller.dart';

class ReportsHeaderSection extends StatelessWidget {
  const ReportsHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ReportsController>();
    final isArabic = Get.locale?.languageCode == 'ar';
    
    return Card(
      elevation: 2, // Reduced elevation for MD3 compliance
      shadowColor: AppColors.primary.withValues(alpha: 0.15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        decoration: _buildHeaderDecoration(),
        child: Padding(
          padding: const EdgeInsets.all(20), // MD3 20dp padding
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildWelcomeSection(context, controller),
              const SizedBox(height: 24), // Enhanced spacing
              _buildFiltersSection(context, controller, isArabic),
            ],
          ),
        ),
      ),
    );
  }

  BoxDecoration _buildHeaderDecoration() {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: AppColors.primary.withValues(alpha: 0.3), // Enhanced border visibility
        width: 1.5,
      ),
      gradient: LinearGradient(
        colors: [
          AppColors.cardBackground,
          AppColors.primary.withValues(alpha: 0.06), // Enhanced gradient
        ],
        begin: AlignmentDirectional.topStart, // RTL-friendly gradient
        end: AlignmentDirectional.bottomEnd,
      ),
    );
  }

  Widget _buildWelcomeSection(BuildContext context, ReportsController controller) {
    return Row(
      children: [
        _buildWelcomeIcon(context),
        const SizedBox(width: 16),
        _buildWelcomeText(context),
      ],
    );
  }

  Widget _buildWelcomeIcon(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: AppColors.primaryGradient),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Icon(
        Icons.analytics_rounded,
        color: Colors.white,
        size: ResponsiveHelper.getResponsiveIconSize(context),
      ),
    );
  }

  Widget _buildWelcomeText(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ResponsiveText(
            'مرحباً بك في التقارير',
            baseFontSize: ResponsiveHelper.getResponsiveFontSize(context, 26), // Larger for emphasis
            style: const TextStyle(
              fontWeight: FontWeight.w800, // Enhanced weight for emphasis
              fontFamily: 'Cairo',
              color: AppColors.primaryText,
              letterSpacing: 0.2,
            ),
            textDirection: TextDirection.rtl,
          ),
          const SizedBox(height: 8), // Enhanced spacing
          ResponsiveText(
            'تحليل شامل لأداء النظام والإحصائيات',
            baseFontSize: ResponsiveHelper.getResponsiveFontSize(context, 17), // Larger for emphasis
            style: const TextStyle(
              color: AppColors.secondaryText,
              fontFamily: 'Cairo',
              fontWeight: FontWeight.w500, // Enhanced weight for emphasis
              letterSpacing: 0.1,
            ),
            textDirection: TextDirection.rtl,
          ),
        ],
      ),
    );
  }

  Widget _buildFiltersSection(BuildContext context, ReportsController controller, bool isArabic) {
    return Container(
      padding: const EdgeInsets.all(20), // MD3 20dp padding
      decoration: _buildFiltersDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFiltersHeader(controller),
          const SizedBox(height: 16), // Enhanced spacing
          _buildFilterChips(context, controller),
          const SizedBox(height: 20), // Enhanced spacing
          _buildDateRangeDisplay(context, controller, isArabic),
        ],
      ),
    );
  }

  BoxDecoration _buildFiltersDecoration() {
    return BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: AppColors.borderColor.withValues(alpha: 0.3), // Enhanced border visibility
        width: 1.5,
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.shadowColor.withValues(alpha: 0.08),
          blurRadius: 6,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }

  Widget _buildFiltersHeader(ReportsController controller) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.filter_list_rounded,
            color: AppColors.primary,
            size: 22, // Slightly larger
          ),
        ),
        const SizedBox(width: 12), // Enhanced spacing
        ResponsiveText(
          'تصفية التقارير',
          baseFontSize: 18, // Larger for emphasis
          style: const TextStyle(
            fontWeight: FontWeight.w700, // Enhanced weight for emphasis
            fontFamily: 'Cairo',
            color: AppColors.primaryText,
            letterSpacing: 0.1,
          ),
          textDirection: TextDirection.rtl,
        ),
        const Spacer(),
        Obx(() => controller.hasActiveFilters.value
            ? TextButton(
                onPressed: controller.clearFilters,
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  backgroundColor: AppColors.error.withValues(alpha: 0.08),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(
                      color: AppColors.error.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                ),
                child: const Text(
                  'مسح الكل',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: AppColors.error,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            : const SizedBox.shrink()),
      ],
    );
  }

  Widget _buildFilterChips(BuildContext context, ReportsController controller) {
    return Wrap(
      spacing: 16, // Enhanced spacing between chips
      runSpacing: 16, // Enhanced spacing between rows
      children: [
        _buildFilterChip(
          context,
          'الفترة',
          controller.selectedPeriod.value,
          Icons.calendar_today_rounded,
          () => _showPeriodSelector(context, controller),
        ),
        _buildFilterChip(
          context,
          'القسم',
          controller.selectedDepartment.value,
          Icons.business_rounded,
          () => _showDepartmentSelector(context, controller),
        ),
        _buildFilterChip(
          context,
          'نوع التقرير',
          controller.selectedReportType.value,
          Icons.description_rounded,
          () => _showReportTypeSelector(context, controller),
        ),
      ],
    );
  }

  Widget _buildDateRangeDisplay(BuildContext context, ReportsController controller, bool isArabic) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.date_range_rounded,
            color: AppColors.primary,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Obx(() => ResponsiveText(
              controller.formattedDateRange,
              baseFontSize: 14,
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w500,
                fontFamily: 'Cairo',
              ),
              textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
            )),
          ),
          IconButton(
            icon: Icon(
              Icons.edit_calendar_rounded,
              color: AppColors.primary,
              size: 18,
            ),
            onPressed: () => _showDateRangePicker(context, controller),
            tooltip: 'تغيير الفترة الزمنية',
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(
    BuildContext context,
    String label,
    String value,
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
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 10,
                    color: AppColors.secondaryText,
                    fontFamily: 'Cairo',
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primary,
                    fontFamily: 'Cairo',
                  ),
                ),
              ],
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 16,
              color: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }

  void _showPeriodSelector(BuildContext context, ReportsController controller) {
    showModalBottomSheet(
      context: context,
      builder: (context) => _buildSelectorBottomSheet(
        context,
        'اختر الفترة الزمنية',
        controller.periodOptions,
        controller.updatePeriod,
      ),
    );
  }

  void _showDepartmentSelector(BuildContext context, ReportsController controller) {
    showModalBottomSheet(
      context: context,
      builder: (context) => _buildSelectorBottomSheet(
        context,
        'اختر القسم',
        controller.departmentOptions,
        controller.updateDepartment,
      ),
    );
  }

  void _showReportTypeSelector(BuildContext context, ReportsController controller) {
    showModalBottomSheet(
      context: context,
      builder: (context) => _buildSelectorBottomSheet(
        context,
        'اختر نوع التقرير',
        controller.reportTypeOptions,
        controller.updateReportType,
      ),
    );
  }

  Widget _buildSelectorBottomSheet(
    BuildContext context,
    String title,
    List<String> options,
    Function(String) onSelected,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ...options.map((option) => ListTile(
            title: Text(option),
            onTap: () {
              onSelected(option);
              Navigator.pop(context);
            },
          )).toList(),
        ],
      ),
    );
  }

  void _showDateRangePicker(BuildContext context, ReportsController controller) {
    final now = DateTime.now();
    final selectedRange = controller.selectedDateRange.value;
    final correctedRange = selectedRange != null && selectedRange.end.isAfter(now)
        ? DateTimeRange(start: selectedRange.start, end: now)
        : selectedRange;

    showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: now,
      initialDateRange: correctedRange,
    ).then((range) {
      if (range != null) {
        controller.updateDateRange(range);
      }
    });
  }
}
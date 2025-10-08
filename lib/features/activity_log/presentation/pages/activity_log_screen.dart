import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import '../../../../../theme/app_colors.dart';.
import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_text.dart';
import 'package:united_accredited_company_manager_app/core/sharedDrawer/standard_navigation_drawer.dart';
import 'package:united_accredited_company_manager_app/features/activity_log/data/models/active_model_su.dart';
import 'package:united_accredited_company_manager_app/features/activity_log/data/entities/activity_log_entry.dart';

import '../controllers/activity_log_controller.dart';
import '../widgets/activity_log_item.dart';
import '../widgets/custom_activity_search_appbar.dart';

class ActivityLogScreen extends StatefulWidget {
  const ActivityLogScreen({super.key});

  @override
  State<ActivityLogScreen> createState() => _ActivityLogScreenState();
}

class _ActivityLogScreenState extends State<ActivityLogScreen> {
  final ActivityLogController _controller = Get.put(ActivityLogController());
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller.loadActivities();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
      // Load more data
    }
  }

  ActivityLogEntry _mapToActivityLogEntry(ActivityLog log) {
    return ActivityLogEntry(
      id: log.id.toString(),
      userId: log.userId.toString(),
      title: log.action,
      subtitle: log.description,
      timestamp: log.createdAt,
      employeeName: log.userName ?? 'غير معروف',
      userRole: log.role ?? 'غير معروف',
      type: ActivityType.systemAlert,
      relatedEntityId: null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isArabic = Get.locale?.languageCode == 'ar';
    final TextDirection textDirection = isArabic ? TextDirection.rtl : TextDirection.ltr;
    // final double padding = ResponsiveHelper.getResponsivePadding(context);

    return Directionality(
      textDirection: textDirection,
      child: Scaffold(
        appBar: const CustomActivitySearchAppbar(),
        drawer: const StandardNavigationDrawer(currentRoute: 'activity-log'),
        body: Obx(() {
          if (_controller.isLoading.value && _controller.filteredActivities.isEmpty) {
            return _buildLoadingWidget();
          }

          if (_controller.errorMessage.value.isNotEmpty) {
            return _buildErrorWidget();
          }

          return RefreshIndicator(
            onRefresh: () => _controller.loadActivities(),
            child: _controller.filteredActivities.isEmpty
                ? _buildEmptyWidget()
                : _buildActivityList(),
          );
        }),
        floatingActionButton: _buildFloatingActionButtons(),
      ),
    );
  }

  Widget _buildActivityList() {
    return ListView.builder(
      controller: _scrollController,
      padding: EdgeInsets.all(ResponsiveHelper.getResponsivePadding(context)),
      itemCount: _controller.filteredActivities.length,
      itemBuilder: (context, index) {
        final activity = _controller.filteredActivities[index];
        return ActivityLogItem(
          key: ValueKey(activity.id),
          activity: _mapToActivityLogEntry(activity),
          isCompact: false,
          showTimeline: false,
          onTap: () => _showActivityDetails(activity),
        );
      },
    );
  }

  Widget _buildFloatingActionButtons() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF1976D2).withOpacity(0.4),
                blurRadius: 12,
                offset: const Offset(0, 6),
                spreadRadius: 2,
              ),
            ],
          ),
          child: FloatingActionButton(
            onPressed: () => _controller.loadActivities(),
            backgroundColor: const Color(0xFF1976D2),
            foregroundColor: Colors.white,
            elevation: 0,
            heroTag: "refresh_fab",
            shape: const CircleBorder(),
            child: Obx(() => _controller.isLoading.value
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : const Icon(
                    Icons.refresh_rounded,
                    size: 28,
                  )),
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
          ),
          const SizedBox(height: 16),
          ResponsiveText(
            'جاري تحميل الأنشطة...',
            baseFontSize: 16,
            style: TextStyle(
              color: AppColors.secondaryText,
              fontFamily: 'Cairo',
            ),
            textDirection: TextDirection.rtl,
          ),
        ],
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 64,
              color: AppColors.error,
            ),
            const SizedBox(height: 16),
            ResponsiveText(
              'حدث خطأ أثناء تحميل الأنشطة',
              baseFontSize: 18,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo',
              ),
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Obx(() => ResponsiveText(
              _controller.errorMessage.value,
              baseFontSize: 14,
              style: TextStyle(
                color: AppColors.secondaryText,
                fontFamily: 'Cairo',
              ),
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.center,
            )),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => _controller.loadActivities(),
              icon: const Icon(Icons.refresh_rounded),
              label: const Text(
                'إعادة المحاولة',
                style: TextStyle(fontFamily: 'Cairo'),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyWidget() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.history_edu_rounded,
              size: 64,
              color: AppColors.secondaryText,
            ),
            const SizedBox(height: 16),
            ResponsiveText(
              'لا توجد أنشطة',
              baseFontSize: 18,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo',
              ),
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 8),
            ResponsiveText(
              'لم يتم العثور على أنشطة تطابق المعايير المحددة',
              baseFontSize: 14,
              style: TextStyle(
                color: AppColors.secondaryText,
                fontFamily: 'Cairo',
              ),
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: () => _controller.clearFilters(),
              icon: const Icon(Icons.clear_all_rounded),
              label: const Text(
                'مسح الفلاتر',
                style: TextStyle(fontFamily: 'Cairo'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showActivityDetails(ActivityLog activity) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.history),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                activity.action,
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
              activity.description,
              style: const TextStyle(fontFamily: 'Cairo'),
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 12),
            _buildDetailRow('الموظف:', activity.userName ?? 'غير معروف'),
            _buildDetailRow('الدور:', activity.role ?? 'غير معروف'),
            _buildDetailRow('التاريخ:', _formatFullTimestamp(activity.createdAt)),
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

  String _formatFullTimestamp(DateTime date) {
    final List<String> arabicMonths = [
      'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
      'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'
    ];

    final String month = arabicMonths[date.month - 1];
    final int hour = date.hour;
    final int minute = date.minute;
    final String period = hour >= 12 ? 'مساءً' : 'صباحاً';
    final int displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);

    return '${date.day} $month ${date.year} - ${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
  }
}
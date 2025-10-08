import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
import 'package:united_accredited_company_manager_app/core/sharedDrawer/standard_navigation_drawer.dart';

import '../../../../core/theme/app_colors.dart';
import '../controllers/dashboard_controller.dart';

/// Professional Dashboard Screen for Manager App
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final DashboardController _controller = Get.put(DashboardController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.refreshDashboard();
    });
  }

  @override
  Widget build(BuildContext context) {
    final double padding = ResponsiveHelper.getResponsivePadding(context);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: _buildAppBar(),
        drawer: const StandardNavigationDrawer(currentRoute: 'dashboard'),
        body: RefreshIndicator(
          onRefresh: () => _controller.refreshDashboard(),
          child: Obx(() {
            if (_controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            return SingleChildScrollView(
              padding: EdgeInsets.all(padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Welcome & User Info Section
                  _buildWelcomeSection(),
                  SizedBox(height: padding),

                  // Key Metrics Section
                  _buildKeyMetricsSection(),
                  SizedBox(height: padding),

                  // Tasks Overview
                  _buildTasksOverviewSection(),
                  SizedBox(height: padding),

                  // Critical Alerts
                  // _buildCriticalAlertsSection(),
                  // SizedBox(height: padding),

                  // Quick Actions
                  _buildQuickActionsSection(),
                  SizedBox(height: padding * 2),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  /// Builds the app bar with professional styling
  AppBar _buildAppBar() {
    return AppBar(
       backgroundColor: const Color(0xFF2196F3),
          elevation: 0,
          surfaceTintColor: Colors.transparent,
      centerTitle: true,
      title: const Text(
            'لوحة التحكم',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontFamily: 'Cairo',
            ),
          ),
      actions: [
        IconButton(
          onPressed: () => _controller.refreshDashboard(),
          icon: Obx(() => _controller.isRefreshing.value
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.refresh_rounded, color: Colors.white)),
          tooltip: 'تحديث البيانات',
        ),
      ],
    );
  }

  /// Welcome and user information section
  Widget _buildWelcomeSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.secondary.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(() => Text(
                _controller.managerName.value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Cairo'),
              )),
              const SizedBox(height: 4),
              Obx(() => Text(
                _controller.managerRole.value,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  fontFamily: 'Cairo'),
              )),
            ],
          ),
          Obx(() => Text(
            _controller.currentDate.value,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
              fontFamily: 'Cairo'),
          )),
        ],
      ),
    );
  }

  /// Key metrics section (Tasks, Vehicles, Employees)
  Widget _buildKeyMetricsSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'المقاييس الرئيسية',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo'),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildMetricCard(
                title: 'المهام المكتملة',
                value: _controller.completedTasks.value.toString(),
                icon: Icons.task_alt_rounded,
                color: Colors.green,
              ),
              const SizedBox(width: 10),
              _buildMetricCard(
                title: 'المركبات',
                value: '${_controller.totalVehicles.value} (${_controller.availableVehicles.value})',
                icon: Icons.directions_car_rounded,
                color: Colors.blue,
              ),
              const SizedBox(width: 10),
              _buildMetricCard(
                title: 'الموظفين',
                value: _controller.totalEmployees.value.toString(),
                icon: Icons.people_alt_rounded,
                color: Colors.orange,
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Individual metric card
  Widget _buildMetricCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
                fontFamily: 'Cairo'),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
                fontFamily: 'Cairo'),
            ),
          ],
        ),
      ),
    );
  }

  /// Tasks overview section
  Widget _buildTasksOverviewSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'نظرة عامة على المهام',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo'),
          ),
          const SizedBox(height: 16),
          _buildTaskProgressBar(
            title: 'المهام المكتملة',
            value: _controller.completedTasks.value,
            total: _controller.totalTasks.value,
            color: Colors.green,
          ),
          const SizedBox(height: 12),
          _buildTaskProgressBar(
            title: 'المهام قيد التنفيذ',
            value: _controller.inProgressTasks.value,
            total: _controller.totalTasks.value,
            color: Colors.blue,
          ),
          const SizedBox(height: 12),
          _buildTaskProgressBar(
            title: 'المهام المتأخرة',
            value: _controller.overdueTasks.value,
            total: _controller.totalTasks.value,
            color: Colors.red,
          ),
          const SizedBox(height: 16),
          if (_controller.completedTasksList.isNotEmpty) ...[
            const Text(
              'آخر المهام المكتملة',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo'),
            ),
            const SizedBox(height: 12),
            ..._controller.completedTasksList.take(3).map((task) => 
              _buildTaskItem(task)
            ).toList(),
          ],
        ],
      ),
    );
  }

  /// Task progress bar widget
  Widget _buildTaskProgressBar({
    required String title,
    required int value,
    required int total,
    required Color color,
  }) {
    final percentage = total == 0 ? 0.0 : (value / total) * 100;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(fontFamily: 'Cairo'),
            ),
            Text(
              '$value / $total (${percentage.toStringAsFixed(1)}%)',
              style: TextStyle(
                color: Colors.grey[600],
                fontFamily: 'Cairo'),
            ),
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: total == 0 ? 0 : value / total,
          backgroundColor: color.withOpacity(0.2),
          color: color,
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }

  /// Task item widget
  Widget _buildTaskItem(Map<String, dynamic> task) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle_rounded, color: Colors.green, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              task['description']?.toString() ?? 'بدون وصف',
              style: const TextStyle(fontFamily: 'Cairo'),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  /// Critical alerts section
  

  /// Quick actions section
  Widget _buildQuickActionsSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'الإجراءات السريعة',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo'),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.8,
            ),
            itemCount: _controller.quickActions.length,
            itemBuilder: (context, index) {
              final action = _controller.quickActions[index];
              return _buildQuickActionItem(action);
            },
          ),
        ],
      ),
    );
  }

  /// Quick action item
  Widget _buildQuickActionItem(Map<String, dynamic> action) {
    return GestureDetector(
      onTap: () => _controller.handleQuickAction(action['route']),
      child: Container(
        decoration: BoxDecoration(
          color: Color(action['color']).withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Color(action['color']).withOpacity(0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(action['icon'], color: Color(action['color']), size: 32),
            const SizedBox(height: 12),
            Text(
              action['title'],
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(action['color']),
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo'),
            ),
          ],
        ),
      ),
    );
  }
}
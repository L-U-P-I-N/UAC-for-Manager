import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:united_accredited_company_manager_app/core/sharedDrawer/standard_navigation_drawer.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/features/task_management/data/task_status_helper.dart';
import 'package:united_accredited_company_manager_app/features/task_management/data/tasks_supabase_model.dart';
import 'package:united_accredited_company_manager_app/features/task_management/presentation/pages/edit_task_dialog.dart';
import 'package:united_accredited_company_manager_app/features/task_management/presentation/widgets/task_search_appbar.dart';
import 'package:united_accredited_company_manager_app/features/task_management/presentation/dialogs/show_task_details_bottom_sheet.dart';
import '../controllers/task_management_controller.dart';
import 'add_task_dialog.dart'; // استيراد واجهة إضافة المهمة

class TaskManagementPage extends StatelessWidget {
  final TaskManagementController controller = Get.put(
    TaskManagementController(),
  );

  TaskManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TaskSearchAppBar(),
      drawer: const StandardNavigationDrawer(currentRoute: 'tasks'),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF2196F3)),
          );
        }

        if (controller.tasks.isEmpty) {
          return _buildEmptyState();
        }

        return RefreshIndicator(
          onRefresh: () => controller.refreshTasks(),
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            itemCount: controller.tasks.length,
            itemBuilder: (context, index) {
              final task = controller.tasks[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: _buildTaskCard(context, task),
              );
            },
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          controller.fetchSupervisors();
          controller.fetchLocations();
          Get.dialog(AddTaskDialog());
        },
        backgroundColor: const Color(0xFF1976D2),
        foregroundColor: Colors.white,
        elevation: 0,
        heroTag: "add_fab",
        shape: const CircleBorder(),
        child: const Icon(Icons.add_rounded, size: 32, weight: 600),
      ),
    );
  }

  /// Build empty state widget
  Widget _buildEmptyState() {
    final hasActiveFilters = controller.hasActiveFilters;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            hasActiveFilters
                ? Icons.search_off_rounded
                : Icons.task_alt_outlined,
            size: 64,
            color: const Color(0xFF9E9E9E),
          ),
          const SizedBox(height: 16),
          Text(
            hasActiveFilters
                ? 'لا توجد نتائج مطابقة'
                : 'لا توجد مهام متاحة حالياً',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF9E9E9E),
              fontFamily: 'Cairo',
            ),
            textDirection: TextDirection.rtl,
          ),
          const SizedBox(height: 8),
          Text(
            hasActiveFilters
                ? 'حاول تغيير البحث أو الفلاتر المستخدمة'
                : 'اضغط على زر + لإضافة مهمة جديدة',
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF9E9E9E),
              fontFamily: 'Cairo',
            ),
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.center,
          ),
          if (hasActiveFilters) ...[
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => controller.clearFilters(),
              icon: const Icon(Icons.clear_all_rounded, size: 18),
              label: const Text(
                'مسح جميع الفلاتر',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2196F3),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // دالة مساعدة لتنسيق التاريخ
  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // تحديد لون الحالة باستخدام TaskStatusHelper
  Color _getStatusColor(String status) {
    return TaskStatusHelper.getTaskStatusColor(status);
  }

  // نص الحالة باستخدام TaskStatusHelper
  String _getStatusText(String status) {
    return TaskStatusHelper.getLocalizedStatusText(status);
  }

  Widget _buildTaskCard(BuildContext context, Task task) {
    // Enhanced Task Card with Material Design 3 principles and refined UI
    final statusColor = _getStatusColor(task.status);
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), // MD3 8dp spacing
      child: Material(
        elevation: 1,
        shadowColor: statusColor.withOpacity(0.12),
        borderRadius: BorderRadius.circular(16),
        color: AppColors.cardBackground,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: statusColor.withOpacity(0.4), // Enhanced border visibility
              width: 2.0, // Clearer border definition
            ),
            gradient: LinearGradient(
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
              colors: [
                AppColors.cardBackground,
                statusColor.withOpacity(0.03), // Subtle status color hint
              ],
            ),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              // يمكنك إضافة تفاصيل إضافية عند النقر هنا
            },
            child: Padding(
              padding: const EdgeInsets.all(16), // MD3 16dp padding
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Header Section - Title and Status
                  _buildTaskHeader(task),
                  
                  const SizedBox(height: 16), // MD3 16dp spacing
                  
                  // Content Section - Description if available
                  if (task.description.isNotEmpty) ...[
                    _buildDescriptionSection(task),
                    const SizedBox(height: 16), // Consistent 16dp spacing
                  ],
                  
                  // Info Cards Section
                  _buildInfoCards(task),
                  
                  const SizedBox(height: 16), // MD3 16dp spacing
                  
                  // Action Buttons
                  _buildActionButtons(context, task),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Helper method to build task header with title and status
  Widget _buildTaskHeader(Task task) {
    final statusColor = AppColors.getTaskStatusColor(task.status);
    
    return Container(
      padding: const EdgeInsets.all(16), // MD3 16dp padding
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.08), // Enhanced background visibility
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: statusColor.withOpacity(0.3), // Stronger border for definition
          width: 1.5,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Status Badge with enhanced emphasis
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), // MD3 spacing
            decoration: BoxDecoration(
              color: statusColor,
              borderRadius: BorderRadius.circular(20), // More rounded for MD3
              boxShadow: [
                BoxShadow(
                  color: statusColor.withOpacity(0.3),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              _getStatusText(task.status),
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700, // Enhanced weight for emphasis
                color: AppColors.white,
                fontFamily: 'Cairo',
                letterSpacing: 0.2,
              ),
            ),
          ),
          
          const SizedBox(width: 16), // MD3 16dp spacing
          
          // Task Title with enhanced typography
          Expanded(
            child: Text(
              task.title,
              style: const TextStyle(
                fontSize: 19, // Slightly larger for better emphasis
                fontWeight: FontWeight.w800, // Enhanced weight for emphasis
                color: AppColors.primaryText,
                fontFamily: 'Cairo',
                height: 1.4, // Better line height for readability
                letterSpacing: 0.1,
              ),
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  // Helper method to build description section
  Widget _buildDescriptionSection(Task task) {
    return Container(
      padding: const EdgeInsets.all(16), // MD3 16dp padding
      decoration: BoxDecoration(
        color: AppColors.background.withOpacity(0.5), // Enhanced background
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.borderColor.withOpacity(0.25), // Enhanced border visibility
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.accent.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.description_outlined,
                  size: 18,
                  color: AppColors.accent,
                ),
              ),
              const SizedBox(width: 8), // MD3 8dp spacing
              Text(
                'وصف المهمة',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700, // Enhanced weight for emphasis
                  color: AppColors.accent,
                  fontFamily: 'Cairo',
                  letterSpacing: 0.1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12), // Enhanced spacing
          Text(
            task.description,
            style: TextStyle(
              fontSize: 15, // Slightly larger for better readability
              fontWeight: FontWeight.w500, // Enhanced weight
              color: AppColors.primaryText, // Stronger text color for emphasis
              fontFamily: 'Cairo',
              height: 1.6, // Better line height for readability
              letterSpacing: 0.1,
            ),
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // Helper method to build info cards (due date and supervisor)
  Widget _buildInfoCards(Task task) {
    return Row(
      children: [
        // Due Date Card
        Expanded(
          child: _buildInfoCard(
            icon: Icons.schedule_outlined,
            iconColor: AppColors.warning,
            title: 'آخر موعد للتسليم',
            content: task.dueDate != null ? _formatDate(task.dueDate!) : 'غير محدد',
            backgroundColor: AppColors.warning.withOpacity(0.08), // Enhanced background
            borderColor: AppColors.warning.withOpacity(0.3), // Stronger border
          ),
        ),
        
        const SizedBox(width: 16), // MD3 16dp spacing
        
        // Supervisor Card
        Expanded(
          child: _buildInfoCard(
            icon: Icons.person_rounded,
            iconColor: AppColors.accent,
            title: 'المشرف المسؤول',
            content: task.supervisorName ?? 'غير محدد',
            backgroundColor: AppColors.accent.withOpacity(0.08), // Enhanced background
            borderColor: AppColors.accent.withOpacity(0.3), // Stronger border
          ),
        ),
      ],
    );
  }

  // Helper method to build individual info card
  Widget _buildInfoCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String content,
    required Color backgroundColor,
    required Color borderColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16), // MD3 16dp padding
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor, width: 1.5), // Enhanced border
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8), // MD3 8dp padding
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 18, // Slightly larger icon
                ),
              ),
              const SizedBox(width: 8), // MD3 8dp spacing
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700, // Enhanced weight for emphasis
                    color: iconColor,
                    fontFamily: 'Cairo',
                    letterSpacing: 0.1,
                  ),
                  maxLines: 2, // Allow 2 lines for Arabic text
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8), // MD3 8dp spacing
          Text(
            content,
            style: TextStyle(
              fontSize: 14, // Slightly larger for better emphasis
              fontWeight: FontWeight.w600, // Enhanced weight for emphasis
              color: AppColors.primaryText,
              fontFamily: 'Cairo',
              letterSpacing: 0.1,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
          ),
        ],
      ),
    );
  }

  // Helper method to build action buttons with MD3 styling
  Widget _buildActionButtons(BuildContext context, Task task) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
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
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Details Button
          _buildMD3IconButton(
            context: context,
            icon: Icons.info_outline,
            color: AppColors.info,
            tooltip: 'تفاصيل',
            onPressed: () {
              showTaskDetailsBottomSheet(context, task: task);
            },
          ),
          
          // Edit Button (only show if task can be edited)
          if (task.status != 'completed' && task.status != 'canceled')
            _buildMD3IconButton(
              context: context,
              icon: Icons.edit,
              color: AppColors.warning,
              tooltip: 'تعديل',
              onPressed: () {
                controller.loadTaskForEditing(task);
                Get.dialog(EditTaskDialog(task: task));
              },
            ),
          
          // Delete Button
          _buildMD3IconButton(
            context: context,
            icon: Icons.delete_outline,
            color: AppColors.error,
            tooltip: 'حذف',
            onPressed: () {
              controller.confirmDeleteTask(task);
            },
          ),
        ],
      ),
    );
  }

  /// Build Material Design 3 icon button with tooltip and professional styling
  Widget _buildMD3IconButton({
    required BuildContext context,
    required IconData icon,
    required Color color,
    required String tooltip,
    required VoidCallback onPressed,
  }) {
    return Tooltip(
      message: tooltip,
      textStyle: const TextStyle(
        fontFamily: 'Cairo',
        fontSize: 14,
        color: Colors.white,
      ),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onPressed,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: color.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Icon(
              icon,
              color: color,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}

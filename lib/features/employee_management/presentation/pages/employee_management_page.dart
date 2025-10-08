import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
import 'package:united_accredited_company_manager_app/core/sharedDrawer/standard_navigation_drawer.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/domain/entities/employee_entity.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/presentation/controllers/employees_controller.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/presentation/dialogs/add_employee_form.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/presentation/dialogs/edit_employee_form.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/presentation/dialogs/employee_delete_confirmation_dialog.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/presentation/dialogs/employee_deleted.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/presentation/pages/employee_details_page.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/presentation/widgets/employee_card.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/presentation/widgets/employee_search_appbar.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/presentation/widgets/employee_filter_bottom_sheet.dart';

/// Enhanced Employee Management Page following Material Design 3
/// Matches the design system from Vehicle Management screen with unified AppBar
class EmployeeManagementPage extends StatefulWidget {
  const EmployeeManagementPage({super.key});

  @override
  State<EmployeeManagementPage> createState() => _EmployeeManagementPageState();
}

class _EmployeeManagementPageState extends State<EmployeeManagementPage> {
  
  @override
  Widget build(BuildContext context) {
    // Initialize controller
    Get.put(EmployeesController());

    final spacing = ResponsiveHelper.getValue(context, 12, 16, 20);

    return Scaffold(
      appBar: const EmployeeSearchAppBar(),
      drawer: const StandardNavigationDrawer(currentRoute: 'employees'),
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: spacing / 2),
            child: Obx(() {
              final controller = Get.find<EmployeesController>();

              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFF2196F3),
                  ),
                );
              }

              if (controller.filteredEmployees.isEmpty) {
                return _buildEmptyState();
              }

              return _buildEmployeeList(context, spacing);
            }),
          ),
        ],
      ),
      floatingActionButton: _buildEnhancedFAB(),
    );
  }

  void _showEmployeeDetails(EmployeeEntity employee) {
    Get.to(() => EmployeeDetailsPage(employee: employee));
  }

  void _showAddEmployeeForm() {
    showDialog(
      context: context,
      builder: (context) => const AddEmployeeFormDialog(),
    );
  }

  void _showEditEmployeeForm(EmployeeEntity employee) {
    showDialog(
      context: context,
      builder: (context) => EditEmployeeFormDialog(employee: employee),
    );
  }

  void _deleteEmployee(EmployeeEntity employee) {
    if (employee.id != null) {
      showEmployeeDeleteConfirmationDialog(
        context,
        employee,
        () async {
          final controller = Get.find<EmployeesController>();
          final success = await controller.deleteEmployee(employee.id!);
          if (success) {
            showEmployeeDeleted(context);
          }
        },
      );
    }
  }

  /// Build empty state widget
  Widget _buildEmptyState() {
    final controller = Get.find<EmployeesController>();
    final hasActiveFilters = controller.hasActiveFilters;
    
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            hasActiveFilters ? Icons.search_off_rounded : Icons.people_outline,
            size: 64,
            color: AppColors.secondaryText,
          ),
          const SizedBox(height: 16),
          Text(
            hasActiveFilters ? 'لا توجد نتائج مطابقة' : 'لا توجد موظفين',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.secondaryText,
              fontFamily: 'Cairo',
            ),
            textDirection: TextDirection.rtl,
          ),
          const SizedBox(height: 8),
          Text(
            hasActiveFilters 
                ? 'حاول تغيير البحث أو الفلاتر المستخدمة'
                : 'اضغط على زر + لإضافة موظف جديد',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.secondaryText,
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

  /// Build employee list widget
  Widget _buildEmployeeList(BuildContext context, double spacing) {
    final controller = Get.find<EmployeesController>();
    final isMobile = ResponsiveHelper.isMobile(context);

    return RefreshIndicator(
      onRefresh: () => controller.refreshEmployees(),
      child: ListView.builder(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? spacing : spacing * 1.5,
          vertical: spacing,
        ),
        itemCount: controller.filteredEmployees.length,
        itemBuilder: (context, index) {
          final employee = controller.filteredEmployees[index];
          return Padding(
            padding: EdgeInsets.only(bottom: spacing),
            child: EmployeeCard(
              employee: employee,
              onTap: () => _showEmployeeDetails(employee),
              onEdit: () => _showEditEmployeeForm(employee),
              onDelete: () => _deleteEmployee(employee),
            ),
          );
        },
      ),
    );
  }

  /// Build enhanced FAB with filter functionality
  Widget _buildEnhancedFAB() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Filter FAB
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFF9800).withValues(alpha: 0.4),
                blurRadius: 12,
                offset: const Offset(0, 6),
                spreadRadius: 2,
              ),
            ],
          ),
          child: FloatingActionButton(
            onPressed: () => _showFilterBottomSheet(),
            backgroundColor: const Color(0xFFFF9800),
            foregroundColor: Colors.white,
            elevation: 0,
            heroTag: "filter_fab",
            mini: true,
            shape: const CircleBorder(),
            child: GetBuilder<EmployeesController>(
              builder: (controller) {
                final hasActiveFilters = controller.hasActiveFilters;
                return Stack(
                  children: [
                    const Icon(
                      Icons.filter_list_rounded,
                      size: 20,
                    ),
                    if (hasActiveFilters)
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Add Employee FAB
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF1976D2).withValues(alpha: 0.4),
                blurRadius: 12,
                offset: const Offset(0, 6),
                spreadRadius: 2,
              ),
            ],
          ),
          child: FloatingActionButton(
            onPressed: () => _showAddEmployeeForm(),
            backgroundColor: const Color(0xFF1976D2),
            foregroundColor: Colors.white,
            elevation: 0,
            heroTag: "add_fab",
            shape: const CircleBorder(),
            child: const Icon(
              Icons.add_rounded,
              size: 32,
              weight: 600,
            ),
          ),
        ),
      ],
    );
  }

  /// Show filter bottom sheet
  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const EmployeeFilterBottomSheet(),
    );
  }
}
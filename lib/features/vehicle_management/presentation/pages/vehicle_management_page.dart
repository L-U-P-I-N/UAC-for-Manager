import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import '../../../../../theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
import 'package:united_accredited_company_manager_app/core/sharedDrawer/standard_navigation_drawer.dart';

import '../controllers/vehicle_controller.dart';
import '../widgets/vehicle_card.dart';
import '../widgets/vehicle_search_appbar.dart';
import '../widgets/vehicle_filter_bottom_sheet.dart';
import '../dialogs/add_vehicle_form.dart';

/// Enhanced Vehicle Management Page following Material Design 3
/// Matches the design system from Employee and Task screens
class VehicleManagementPage extends StatefulWidget {
  const VehicleManagementPage({super.key});

  @override
  State<VehicleManagementPage> createState() => _VehicleManagementPageState();
}

class _VehicleManagementPageState extends State<VehicleManagementPage> {

  @override
  Widget build(BuildContext context) {
    // Initialize controller
    Get.put(VehicleController());

    final spacing = ResponsiveHelper.getValue(context, 12, 16, 20);

    return Scaffold(
      appBar: const VehicleSearchAppBar(),
      drawer: const StandardNavigationDrawer(currentRoute: 'vehicles'),
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: spacing / 2),
            child: Obx(() {
              final controller = Get.find<VehicleController>();

              if (controller.isLoading) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFF2196F3),
                  ),
                );
              }

              // إزالة عرض حالة الخطأ - عرض المركبات مباشرة
              if (controller.filteredVehicles.isEmpty) {
                return _buildEmptyState();
              }

              return _buildVehicleList(context, spacing);
            }),
          ),
        ],
      ),
      floatingActionButton: _buildEnhancedFAB(),
    );
  }



  /// Build empty state widget
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.directions_car_outlined,
            size: 64,
            color: AppColors.secondaryText,
          ),
          const SizedBox(height: 16),
          Text(
            'لا توجد مركبات',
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
            'اضغط على زر + لإضافة مركبة جديدة',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.secondaryText,
              fontFamily: 'Cairo',
            ),
            textDirection: TextDirection.rtl,
          ),
        ],
      ),
    );
  }

  /// Build vehicle list widget
  Widget _buildVehicleList(BuildContext context, double spacing) {
    final controller = Get.find<VehicleController>();
    final isMobile = ResponsiveHelper.isMobile(context);

    return RefreshIndicator(
      onRefresh: () => controller.refreshVehicles(),
      child: ListView.builder(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? spacing : spacing * 1.5,
          vertical: spacing,
        ),
        itemCount: controller.filteredVehicles.length,
        itemBuilder: (context, index) {
          final vehicle = controller.filteredVehicles[index];
          return Padding(
            padding: EdgeInsets.only(bottom: spacing),
            child: VehicleCard(
              vehicle: vehicle,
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
            child: GetBuilder<VehicleController>(
              builder: (controller) {
                final hasActiveFilters = controller.searchQuery.isNotEmpty ||
                    controller.selectedStatus != null;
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
        // Add Vehicle FAB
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
            onPressed: () => _showAddVehicleDialog(),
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

  /// Show add vehicle dialog
  void _showAddVehicleDialog() {
    showDialog(
      context: context,
      builder: (context) => const AddVehicleFormDialog(),
    );
  }



  /// Show filter bottom sheet
  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const VehicleFilterBottomSheet(),
    );
  }
}
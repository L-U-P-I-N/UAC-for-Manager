import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import '../../../../../theme/app_colors.dart';
import '../../domain/entities/vehicle_entity.dart';
import '../controllers/vehicle_controller.dart';

class VehicleDeleteConfirmationDialog extends StatelessWidget {
  final VehicleEntity vehicle;

  const VehicleDeleteConfirmationDialog({super.key, required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(16),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [_buildHeader(), _buildContent(), _buildActionButtons()],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.error, const Color(0xFFD32F2F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.warning_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'تأكيد حذف المركبة',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontFamily: 'Cairo',
              ),
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.error.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.error.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.directions_car,
                  color: AppColors.error,
                  size: 48,
                ),
                const SizedBox(height: 12),
                // UPDATED: Use vehicle.model instead of vehicle.name
                Text(
                  vehicle.model, // Changed from vehicle.name
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryText,
                    fontFamily: 'Cairo',
                  ),
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                ),
                const SizedBox(height: 4),
                Text(
                  vehicle.plateNumber,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.secondaryText,
                    fontFamily: 'Cairo',
                  ),
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'هل أنت متأكد من رغبتك في حذف هذه المركبة؟',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
              fontFamily: 'Cairo',
            ),
            textAlign: TextAlign.center,
            textDirection: TextDirection.rtl,
          ),
          const SizedBox(height: 8),
          Text(
            'لا يمكن التراجع عن هذا الإجراء',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.error,
              fontFamily: 'Cairo',
            ),
            textAlign: TextAlign.center,
            textDirection: TextDirection.rtl,
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
      ),
      child: Row(
        children: [
          // Cancel button
          Expanded(
            child: Builder(
              builder:
                  (context) => OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.secondaryText,
                      side: BorderSide(color: AppColors.borderColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text(
                      'إلغاء',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Cairo',
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                  ),
            ),
          ),
          const SizedBox(width: 16),
          // Delete button
          Expanded(
            child: Builder(
              builder:
                  (context) => GetBuilder<VehicleController>(
                    builder: (controller) {
                      return ElevatedButton(
                        onPressed:
                            controller.isLoading
                                ? null
                                : () {
                                  _handleDelete(context, controller);
                                  // controller.loadVehicles();
                                },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.error,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          elevation: 2,
                        ),
                        child:
                            controller.isLoading
                                ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                )
                                : const Text(
                                  'حذف',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'Cairo',
                                  ),
                                  textDirection: TextDirection.rtl,
                                ),
                      );
                    },
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleDelete(
    BuildContext context,
    VehicleController controller,
  ) async {
    try {
      // STAGE 1: Immediately close the confirmation dialog when deletion starts
      if (context.mounted) {
        Navigator.of(context).pop();
      }
      
      // STAGE 2: Perform the delete operation
      final success = await controller.deleteVehicle(vehicle.id);
      
      // STAGE 3: Wait 500ms for smooth transition timing
      await Future.delayed(const Duration(milliseconds: 500));
      
      // STAGE 4: Success feedback is handled by controller
      
      if (!success) {
        // Error handling - show error feedback
        if (Get.context != null) {
          ScaffoldMessenger.of(Get.context!).showSnackBar(
            SnackBar(
              content: Text(
                controller.errorMessage.isNotEmpty 
                  ? controller.errorMessage 
                  : 'حدث خطأ أثناء حذف المركبة',
              ),
              backgroundColor: AppColors.error,
            ),
          );
        }
      }
    } catch (error) {
      // Handle unexpected errors - show error feedback
      if (Get.context != null) {
        ScaffoldMessenger.of(Get.context!).showSnackBar(
          const SnackBar(
            content: Text('حدث خطأ غير متوقع أثناء حذف المركبة'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

}

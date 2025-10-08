import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import '../../../../../theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
import '../../domain/entities/vehicle_entity.dart';
import '../../domain/enums/vehicle_status.dart';
import '../dialogs/edit_vehicle_form.dart';
import '../dialogs/show_vehicle_info_dialog.dart';
import '../dialogs/vehicle_delete_confirmation_dialog.dart';

/// Vehicle card widget following Material Design 3
/// Updated to match Supabase table structure (model instead of name)
class VehicleCard extends StatelessWidget {
  final VehicleEntity vehicle;

  const VehicleCard({
    super.key,
    required this.vehicle,
  });

  @override
  Widget build(BuildContext context) {
    final spacing = ResponsiveHelper.getValue(context, 12, 16, 20);

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: spacing,
        vertical: spacing * 0.5,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(spacing),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildVehicleInfo(),
            SizedBox(height: spacing),
            _buildIconActionButtons(),
          ],
        ),
      ),
    );
  }

  /// Build vehicle information with enhanced layout and icon-based rows
  Widget _buildVehicleInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Vehicle Model Row
        _buildInfoRow(
          icon: Icons.directions_bus_rounded,
          label: 'نوع المركبة:',
          value: vehicle.model, // تغيير من name إلى model
        ),
        const SizedBox(height: 8),

        // Plate Number Row
        _buildInfoRow(
          icon: Icons.confirmation_number_rounded,
          label: 'رقم اللوحة:',
          value: vehicle.plateNumber,
        ),
        const SizedBox(height: 8),

        // Status Row with enhanced badge
        _buildStatusRow(),
      ],
    );
  }

  /// Build individual information row with icon, label, and value
  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      textDirection: TextDirection.rtl,
      children: [
        // Icon
        Icon(
          icon,
          size: 18,
          color: AppColors.primary,
        ),
        const SizedBox(width: 6),

        // Label
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.secondaryText,
            fontFamily: 'Cairo',
          ),
          textDirection: TextDirection.rtl,
        ),
        const SizedBox(width: 4),

        // Value
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.primaryText,
              fontFamily: 'Cairo',
            ),
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
          ),
        ),
      ],
    );
  }

  /// Build status row with enhanced badge design
  Widget _buildStatusRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      textDirection: TextDirection.rtl,
      children: [
        // Status icon
        Icon(
          Icons.settings_rounded,
          size: 18,
          color: AppColors.primary,
        ),
        const SizedBox(width: 6),

        // Status label
        const Text(
          'الحالة:',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.secondaryText,
            fontFamily: 'Cairo',
          ),
          textDirection: TextDirection.rtl,
        ),
        const SizedBox(width: 8),

        // Status badge
        Row(
          mainAxisSize: MainAxisSize.min,
          textDirection: TextDirection.rtl,
          children: [
            Text(
              _getStatusIcon(vehicle.vehicleStatus),
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(width: 6),
            Text(
              vehicle.vehicleStatus.displayName,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: _getStatusColor(vehicle.vehicleStatus),
                fontFamily: 'Cairo',
              ),
              textDirection: TextDirection.rtl,
            ),
          ],
        ),
      ],
    );
  }

  /// Build icon-based action buttons with enhanced design
  Widget _buildIconActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Edit button
        _buildActionIcon(
          icon: Icons.edit_rounded,
          color: const Color(0xFF2196F3), // Blue
          onPressed: _showEditDialog,
        ),
        const SizedBox(width: 16),

        // Info button
        _buildActionIcon(
          icon: Icons.info_rounded,
          color: const Color(0xFFFF9800), // Orange
          onPressed: _navigateToVehicleDetails,
        ),
        const SizedBox(width: 16),

        // Delete button
        _buildActionIcon(
          icon: Icons.delete_rounded,
          color: const Color(0xFFF44336), // Red
          onPressed: _showDeleteConfirmation,
        ),
      ],
    );
  }

  /// Build individual action icon with circular background and ripple effect
  Widget _buildActionIcon({
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        shape: BoxShape.circle,
        border: Border.all(
          color: color.withValues(alpha: 0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onPressed,
          splashColor: color.withValues(alpha: 0.3),
          highlightColor: color.withValues(alpha: 0.1),
          child: Center(
            child: Icon(
              icon,
              size: 20,
              color: color,
            ),
          ),
        ),
      ),
    );
  }

  /// Get status color based on vehicle status
  Color _getStatusColor(VehicleStatus status) {
    switch (status) {
      case VehicleStatus.active:
        return const Color(0xFF4CAF50); // Green
      case VehicleStatus.notActive:
        return const Color(0xFFF44336); // Red
    }
  }

  /// Get status icon based on vehicle status
  String _getStatusIcon(VehicleStatus status) {
    switch (status) {
      case VehicleStatus.active:
        return '✅';
      case VehicleStatus.notActive:
        return '⚠️';
    }
  }

  /// Show delete confirmation dialog
  void _showDeleteConfirmation() {
    showDialog(
      context: Get.context!,
      builder: (context) => VehicleDeleteConfirmationDialog(vehicle: vehicle),
    );
  }

  /// Show edit dialog
  void _showEditDialog() {
    showDialog(
      context: Get.context!,
      builder: (context) => EditVehicleFormDialog(vehicle: vehicle),
    );
  }

  /// Show vehicle details dialog
  void _navigateToVehicleDetails() {
    showVehicleInfoDialog(
      Get.context!,
      vehicle: vehicle,
    );
  }
}
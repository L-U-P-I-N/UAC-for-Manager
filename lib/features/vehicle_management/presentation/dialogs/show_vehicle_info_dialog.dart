import 'package:flutter/material.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import '../../../../../theme/app_colors.dart';
import '../../domain/entities/vehicle_entity.dart';
import '../../domain/enums/vehicle_status.dart';

/// Shows vehicle information in a centered dialog popup
/// Updated to match Supabase table structure (model instead of name)
void showVehicleInfoDialog(
  BuildContext context, {
  required VehicleEntity vehicle,
}) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) => Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        constraints: const BoxConstraints(maxWidth: 400),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              Color(0xFFF8F9FA),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Color(0xFF2196F3), // Blue theme for vehicles
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0xFF2196F3).withValues(alpha: 0.25),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildEnhancedDialogHeader(),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildVehicleDetailsCard(vehicle),
                      const SizedBox(height: 12),
                      _buildVehicleStatusCard(vehicle),
                      const SizedBox(height: 16),
                      _buildCloseButton(context),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// Builds enhanced dialog header with gradient background matching task dialog
Widget _buildEnhancedDialogHeader() {
  return Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [Color(0xFF2196F3), Color(0xFF64B5F6)], // Blue gradient for vehicles
      ),
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    child: Column(
      children: [
        // Drag handle
        Container(
          padding: const EdgeInsets.only(top: 12, bottom: 8),
          child: Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
        // Header content
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.directions_car_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Text(
                  'معلومات المركبة',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFamily: 'Cairo',
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

/// Builds vehicle details card with icons and professional styling
Widget _buildVehicleDetailsCard(VehicleEntity vehicle) {
  return Container(
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: const Color(0xFFE1E5E9),
        width: 1.5,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Section header
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF4CAF50).withValues(alpha: 0.1),
                const Color(0xFF81C784).withValues(alpha: 0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Row(
            children: [
              Icon(
                Icons.details_rounded,
                color: Color(0xFF4CAF50),
                size: 16,
              ),
              SizedBox(width: 8),
              Text(
                'معلومات المركبة',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4CAF50),
                  fontFamily: 'Cairo',
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        // Vehicle Model
        _buildEnhancedInfoRow(
          icon: Icons.directions_car_rounded,
          iconColor: const Color(0xFF2196F3),
          label: 'نوع المركبة', // تغيير من "اسم المركبة" إلى "نوع المركبة"
          value: vehicle.model, // تغيير من name إلى model
        ),
        const SizedBox(height: 6),
        // Plate Number
        _buildEnhancedInfoRow(
          icon: Icons.confirmation_number_rounded,
          iconColor: const Color(0xFF9C27B0),
          label: 'رقم اللوحة',
          value: vehicle.plateNumber,
        ),
      ],
    ),
  );
}

/// Get status color based on vehicle status
Color _getStatusColor(VehicleStatus status) {
  switch (status) {
    case VehicleStatus.active:
      return AppColors.success;
    case VehicleStatus.notActive:
      return Colors.orange;
  }
}

/// Builds vehicle status card with professional styling
Widget _buildVehicleStatusCard(VehicleEntity vehicle) {
  return Container(
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: const Color(0xFFE1E5E9),
        width: 1.5,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Section header
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                _getStatusColor(vehicle.vehicleStatus).withValues(alpha: 0.1),
                _getStatusColor(vehicle.vehicleStatus).withValues(alpha: 0.05),
              ],
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(
                Icons.settings_rounded,
                color: _getStatusColor(vehicle.vehicleStatus),
                size: 16,
              ),
              const SizedBox(width: 8),
              Text(
                'حالة المركبة',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: _getStatusColor(vehicle.vehicleStatus),
                  fontFamily: 'Cairo',
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        // Status with enhanced styling
        _buildEnhancedStatusRow(vehicle),
      ],
    ),
  );
}

/// Builds enhanced status row with professional styling
Widget _buildEnhancedStatusRow(VehicleEntity vehicle) {
  return Row(
    children: [
      Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: _getStatusColor(vehicle.vehicleStatus).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: _getStatusColor(vehicle.vehicleStatus).withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Icon(
          Icons.circle,
          size: 14,
          color: _getStatusColor(vehicle.vehicleStatus),
        ),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'الحالة الحالية',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: _getStatusColor(vehicle.vehicleStatus),
                fontFamily: 'Cairo',
              ),
            ),
            const SizedBox(height: 1),
            Text(
              vehicle.vehicleStatus.displayName,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF424242),
                fontFamily: 'Cairo',
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

/// Builds enhanced info row with professional styling matching task dialog
Widget _buildEnhancedInfoRow({
  required IconData icon,
  required Color iconColor,
  required String label,
  required String value,
}) {
  return Row(
    children: [
      Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: iconColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: iconColor.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Icon(
          icon,
          size: 14,
          color: iconColor,
        ),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: iconColor,
                fontFamily: 'Cairo',
              ),
            ),
            const SizedBox(height: 1),
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF424242),
                fontFamily: 'Cairo',
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

/// Builds close button with professional styling
Widget _buildCloseButton(BuildContext context) {
  return Center(
    child: Container(
      width: double.infinity,
      height: 44,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2196F3), Color(0xFF64B5F6)],
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2196F3).withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => Navigator.of(context).pop(),
          child: const Center(
            child: Text(
              'إغلاق',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontFamily: 'Cairo',
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
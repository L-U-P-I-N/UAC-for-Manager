import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
// import '../../../../../theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/features/vehicle_management/domain/enums/vehicle_status.dart';

import '../../domain/entities/vehicle_entity.dart';
import '../controllers/vehicle_controller.dart';

class EditVehicleFormDialog extends StatefulWidget {
  final VehicleEntity vehicle;

  const EditVehicleFormDialog({
    super.key,
    required this.vehicle,
  });

  @override
  State<EditVehicleFormDialog> createState() => _EditVehicleFormDialogState();
}

class _EditVehicleFormDialogState extends State<EditVehicleFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _vehicleNameTypeController = TextEditingController();
  final TextEditingController _plateNumberController = TextEditingController();

  bool _showValidationErrors = false;

  // Progressive validation state tracking
  final Set<String> _touchedFields = {};
  final Set<String> _activeFields = {};

  // Loading state management
  bool _isLoading = false;

  // Enhanced focus nodes for mobile navigation and blur detection
  final FocusNode _vehicleNameTypeFocus = FocusNode();
  final FocusNode _plateNumberFocus = FocusNode();

  // Map for better focus management
  late final Map<String, FocusNode> _focusNodes;
  VehicleStatus _currentStatus = VehicleStatus.active;

  @override
  void initState() {
    super.initState();
    _initializeFormData();
    _initializeFocusManagement();
  }

  // Initialize form with existing vehicle data
  void _initializeFormData() {
    // Use only vehicle model since vehicleType is removed
    _vehicleNameTypeController.text = widget.vehicle.model;
    _plateNumberController.text = widget.vehicle.plateNumber;
    _currentStatus = widget.vehicle.vehicleStatus;
  }

  // Initialize focus nodes and add blur detection listeners
  void _initializeFocusManagement() {
    _focusNodes = {
      'اسم المركبة (نوعها)': _vehicleNameTypeFocus,
      'رقم اللوحة': _plateNumberFocus,
    };

    // Add focus listeners for blur detection
    _focusNodes.forEach((fieldKey, focusNode) {
      focusNode.addListener(() {
        _handleFocusChange(fieldKey, focusNode);
      });
    });
  }

  // Handle focus changes and blur detection
  void _handleFocusChange(String fieldKey, FocusNode focusNode) {
    if (focusNode.hasFocus) {
      // Field gained focus
      setState(() {
        _activeFields.add(fieldKey);
      });
    } else {
      // Field lost focus (blur) - mark as touched and trigger validation
      setState(() {
        _touchedFields.add(fieldKey);
        _activeFields.remove(fieldKey);
      });

      // Trigger immediate validation for empty fields on blur
      _validateFieldOnBlur(fieldKey);
    }
  }

  // Validate field immediately when it loses focus (blur)
  void _validateFieldOnBlur(String fieldKey) {
    final controller = _getControllerForField(fieldKey);
    if (controller != null && controller.text.isEmpty) {
      // Field is empty and was touched - validation will show via shouldShowError logic
      // No need to call setState again as it's already called in _handleFocusChange
    }
  }

  // Get the appropriate controller for a field
  TextEditingController? _getControllerForField(String fieldKey) {
    switch (fieldKey) {
      case 'اسم المركبة (نوعها)':
        return _vehicleNameTypeController;
      case 'رقم اللوحة':
        return _plateNumberController;
      default:
        return null;
    }
  }

  @override
  void dispose() {
    // Dispose controllers
    _vehicleNameTypeController.dispose();
    _plateNumberController.dispose();

    // Dispose focus nodes (listeners are automatically removed)
    _vehicleNameTypeFocus.dispose();
    _plateNumberFocus.dispose();

    super.dispose();
  }

  // Enhanced mobile-optimized focus management
  void _focusNextField(String currentField) {
    switch (currentField) {
      case 'اسم المركبة (نوعها)':
      case 'أدخل اسم المركبة (نوعها)':
        _focusNodes['رقم اللوحة']?.requestFocus();
        break;
      case 'رقم اللوحة':
      case 'أدخل رقم اللوحة':
        // Focus on next field or submit
        FocusScope.of(context).nextFocus();
        break;
      default:
        FocusScope.of(context).nextFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(16),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 500, maxHeight: 500),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowColor.withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildVehicleNameTypeField(),
                      const SizedBox(height: 16),
                      _buildPlateNumberField(),
                      const SizedBox(height: 16),
                    _buildStatusField(),
                    ],
                  ),
                ),
              ),
            ),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  /// Build dialog header with title and close button
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: AppColors.primaryGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Center(
        child: const Text(
          'تعديل المركبة',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.white,
            fontFamily: 'Cairo',
          ),
          textDirection: TextDirection.rtl,
        ),
      ),
    );
  }
  Widget _buildStatusField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildFieldLabel('حالة المركبة'),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: AppColors.borderColor,
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor,
                blurRadius: 3,
                offset: const Offset(0, 1),
              ),
            ],
            color: AppColors.white,
          ),
          child: Row(
            textDirection: TextDirection.rtl,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _currentStatus == VehicleStatus.active
                  ? 'نشطة (في الخدمة)'
                  : 'غير نشطة (خارج الخدمة)',
                style: const TextStyle(
                  fontSize: 16,
                  fontFamily: 'Cairo',
                  color: AppColors.primaryText,
                ),
              ),
              Switch(
                value: _currentStatus == VehicleStatus.active,
                onChanged: (value) {
                  setState(() {
                    _currentStatus = value
                        ? VehicleStatus.active
                        : VehicleStatus.notActive;
                  });
                },
                activeColor: AppColors.primary,
              ),
            ],
          ),
        ),
      ],
    );
  }


  /// Build combined vehicle name and type field
  Widget _buildVehicleNameTypeField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildFieldLabel('اسم المركبة (نوعها)'),
        _buildTextField(
          hint: 'أدخل اسم المركبة (نوعها)',
          controller: _vehicleNameTypeController,
          fieldName: 'اسم المركبة (نوعها)',
          focusNode: _vehicleNameTypeFocus,
          textInputAction: TextInputAction.next,
        ),
      ],
    );
  }

  /// Build plate number field
  Widget _buildPlateNumberField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildFieldLabel('رقم اللوحة'),
        _buildTextField(
          hint: 'أدخل رقم اللوحة',
          controller: _plateNumberController,
          fieldName: 'رقم اللوحة',
          focusNode: _plateNumberFocus,
          textInputAction: TextInputAction.next,
        ),
      ],
    );
  }



  /// Build text field - consistent with Task/Employee dialogs
  Widget _buildTextField({
    required String hint,
    required TextEditingController controller,
    String? fieldName,
    FocusNode? focusNode,
    TextInputAction? textInputAction,
  }) {
    final String fieldKey = fieldName ?? hint;
    final bool isFieldTouched = _touchedFields.contains(fieldKey);
    final bool isFieldActive = _activeFields.contains(fieldKey);
    final bool hasError = controller.text.isEmpty;
    final bool shouldShowError = (_showValidationErrors || isFieldTouched) && hasError && !isFieldActive;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: shouldShowError
                  ? AppColors.error
                  : isFieldActive
                      ? AppColors.primary
                      : AppColors.borderColor,
              width: isFieldActive ? 2.0 : 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor,
                blurRadius: 3,
                offset: const Offset(0, 1),
              ),
            ],
            color: AppColors.white,
          ),
          child: TextFormField(
            controller: controller,
            focusNode: focusNode,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            textInputAction: textInputAction ?? TextInputAction.next,
            style: const TextStyle(
              fontSize: 16,
              fontFamily: 'Cairo',
              color: AppColors.primaryText,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                fontSize: 14,
                color: AppColors.hintText,
                fontFamily: 'Cairo',
              ),
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              errorStyle: const TextStyle(height: 0, fontSize: 0),
              filled: false,
              isDense: false,
            ),
            onChanged: (value) {
              setState(() {
                if (_touchedFields.contains(fieldKey)) {
                  _activeFields.add(fieldKey);
                }
              });
            },
            onTap: () {
              setState(() {
                _touchedFields.add(fieldKey);
              });
            },
            onFieldSubmitted: (value) {
              _focusNextField(fieldKey);
            },
            validator: (value) {
              if (value == null || value.isEmpty) {
                return _getValidationMessage(fieldName ?? hint);
              }
              return null;
            },
            autovalidateMode: AutovalidateMode.disabled,
          ),
        ),

        // Progressive validation message display
        Builder(
          builder: (context) {
            final errorText = _getFieldError(controller, fieldName ?? hint);
            if (shouldShowError && errorText != null && errorText.isNotEmpty) {
              return Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  textDirection: TextDirection.rtl,
                  children: [
                    Icon(
                      Icons.warning_amber_rounded,
                      size: 14,
                      color: AppColors.error,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        errorText,
                        style: const TextStyle(
                          fontSize: 12,
                          fontFamily: 'Cairo',
                          color: AppColors.error,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.right,
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }



  /// Build field label - consistent with Task/Employee dialogs
  Widget _buildFieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.primaryText,
          fontFamily: 'Cairo',
        ),
        textAlign: TextAlign.right,
      ),
    );
  }



  /// Get specific validation messages
  String _getValidationMessage(String fieldName) {
    switch (fieldName) {
      case 'اسم المركبة (نوعها)':
        return 'يرجى إدخال اسم المركبة (نوعها)';
      case 'رقم اللوحة':
        return 'يرجى إدخال رقم اللوحة';
      default:
        return 'هذا الحقل مطلوب';
    }
  }

  /// Get field error
  String? _getFieldError(TextEditingController controller, String fieldName) {
    if (controller.text.isEmpty) {
      return _getValidationMessage(fieldName);
    }
    return null;
  }

  /// Build action buttons
  Widget _buildActionButtons() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          top: BorderSide(
            color: AppColors.borderColor.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
      ),
      child: Row(
        textDirection: TextDirection.rtl, // RTL support for action buttons row
        children: [
          // Cancel button
          Expanded(
            child: OutlinedButton(
              onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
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
          const SizedBox(width: 16),
          // Update button
          Expanded(
            child: _buildAnimatedUpdateButton(),
          ),
        ],
      ),
    );
  }

  /// Build animated update button with loading and success states
  Widget _buildAnimatedUpdateButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: AppColors.primaryGradient,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.25),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: _isLoading ? null : _handleFormSubmission,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: AppColors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
          shadowColor: Colors.transparent,
        ),
        child: _isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
                ),
              )
            : const Text(
                'تحديث',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Cairo',
                ),
                textDirection: TextDirection.rtl,
              ),
      ),
    );
  }

  /// Handle form submission with staged success animation sequence
  Future<void> _handleFormSubmission() async {
    // Provide haptic feedback for mobile users
    HapticFeedback.lightImpact();

    setState(() {
      _showValidationErrors = true;
      _isLoading = true;
    });

    // Validate the form
    if (_formKey.currentState!.validate()) {
      try {
        // Ensure controller is available - use Get.put if not found
        VehicleController controller;
        try {
          controller = Get.find<VehicleController>();
        } catch (e) {
          // Controller not found, create it
          controller = Get.put(VehicleController(), permanent: true);
        }

        // STAGE 1: Immediately hide the form dialog when saving starts
        if (mounted) Navigator.of(context).pop();

        // STAGE 2: Update vehicle details
        final vehicleModel = _vehicleNameTypeController.text.trim();
        final plateNumber = _plateNumberController.text.trim();
        
        // Update basic info
        final success = await controller.updateVehicle(
          id: widget.vehicle.id,
          model: vehicleModel,
          plateNumber: plateNumber,
        );

        // STAGE 3: Update status if changed
        if (widget.vehicle.vehicleStatus != _currentStatus) {
          await controller.updateVehicleStatus(
            widget.vehicle.id,
            _currentStatus,
          );
        }
        // STAGE 3: Wait 500ms for smooth transition timing
        await Future.delayed(const Duration(milliseconds: 500));

        // STAGE 4: Success feedback is handled by controller

        if (!success) {
          // Error handling - show error feedback
          if (Get.context != null) {
            ScaffoldMessenger.of(Get.context!).showSnackBar(
              const SnackBar(
                content: Text('حدث خطأ أثناء تحديث المركبة'),
                backgroundColor: AppColors.error,
              ),
            );
          }
        }
      } catch (error) {
        // Handle unexpected errors
        // Show error feedback
        if (Get.context != null) {
          ScaffoldMessenger.of(Get.context!).showSnackBar(
            const SnackBar(
              content: Text('حدث خطأ غير متوقع أثناء تحديث المركبة'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      }
    } else {
      // Validation failed
      setState(() {
        _isLoading = false;
      });
    }
  }
}

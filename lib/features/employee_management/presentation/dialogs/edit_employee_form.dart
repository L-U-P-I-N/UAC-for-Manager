import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/domain/entities/employee_entity.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/presentation/controllers/employees_controller.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/presentation/dialogs/show_success_employee_edited.dart';

class EditEmployeeFormDialog extends StatefulWidget {
  final EmployeeEntity employee;

  const EditEmployeeFormDialog({Key? key, required this.employee}) : super(key: key);

  @override
  _EditEmployeeFormDialogState createState() => _EditEmployeeFormDialogState();
}

class _EditEmployeeFormDialogState extends State<EditEmployeeFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _fullNameController;
  late TextEditingController _phoneController;
  late TextEditingController _licenseNumberController;
  late TextEditingController _nationalityController;
  int? _selectedRole;
  int? _selectedSupervisorId;
  bool _showValidationErrors = false;
  bool _isLoading = false;
  bool _isDriver = false;
  List<Map<String, dynamic>> _supervisors = [];
  bool _supervisorsLoaded = false;

  final FocusNode _nameFocus = FocusNode();
  final FocusNode _phoneFocus = FocusNode();
  final FocusNode _licenseFocus = FocusNode();
  final FocusNode _nationalityFocus = FocusNode();
  final Set<String> _touchedFields = {};

  @override
  void initState() {
    super.initState();
    _fullNameController = TextEditingController(text: widget.employee.fullName);
    _phoneController = TextEditingController(text: widget.employee.phone ?? '');
    _licenseNumberController = TextEditingController(text: widget.employee.licenseNumber ?? '');
    _nationalityController = TextEditingController(text: widget.employee.nationality ?? '');
    _selectedRole = int.tryParse(widget.employee.roleId);
    _isDriver = _selectedRole == 3;
    _selectedSupervisorId = widget.employee.supervisorId;
    
    _initializeFocusNodes();
    _loadSupervisors();
  }

  void _initializeFocusNodes() {
    _nameFocus.addListener(() {
      if (!_nameFocus.hasFocus) {
        setState(() => _touchedFields.add('fullName'));
      }
    });
    
    _phoneFocus.addListener(() {
      if (!_phoneFocus.hasFocus) {
        setState(() => _touchedFields.add('phone'));
      }
    });

    _licenseFocus.addListener(() {
      if (!_licenseFocus.hasFocus) {
        setState(() => _touchedFields.add('licenseNumber'));
      }
    });

    _nationalityFocus.addListener(() {
      if (!_nationalityFocus.hasFocus) {
        setState(() => _touchedFields.add('nationality'));
      }
    });
  }

  Future<void> _loadSupervisors() async {
    try {
      final controller = Get.find<EmployeesController>();
      _supervisors = await controller.getAvailableSupervisors();
      
      if (mounted) {
        setState(() {
          _supervisorsLoaded = true;
        });
      }
    } catch (e) {
      print('Error loading supervisors: $e');
      if (mounted) {
        setState(() {
          _supervisorsLoaded = true;
        });
      }
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _licenseNumberController.dispose();
    _nationalityController.dispose();
    _nameFocus.dispose();
    _phoneFocus.dispose();
    _licenseFocus.dispose();
    _nationalityFocus.dispose();
    super.dispose();
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required FocusNode focusNode,
    bool isRequired = false,
    TextInputType? keyboardType,
    String? hintText,
    Widget? prefixIcon,
  }) {
    final bool isTouched = _touchedFields.contains(label.toLowerCase());
    final bool shouldShowError = (_showValidationErrors || isTouched) && 
                              isRequired && controller.text.isEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: shouldShowError 
                  ? AppColors.error 
                  : focusNode.hasFocus 
                      ? AppColors.primary 
                      : AppColors.borderColor,
              width: focusNode.hasFocus ? 2.0 : 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor.withOpacity(0.1),
                blurRadius: 3,
                offset: const Offset(0, 1),
              ),
            ],
            color: AppColors.white,
          ),
          child: TextFormField(
            controller: controller,
            focusNode: focusNode,
            keyboardType: keyboardType,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: const TextStyle(
                fontSize: 14,
                color: AppColors.hintText,
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              prefixIcon: prefixIcon,
              errorStyle: const TextStyle(height: 0),
            ),
            validator: (value) {
              if (isRequired && (value == null || value.isEmpty)) {
                return '';
              }
              return null;
            },
          ),
        ),
        if (shouldShowError)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Row(
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 14,
                  color: AppColors.error,
                ),
                const SizedBox(width: 4),
                Text(
                  'هذا الحقل مطلوب',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.error,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildRoleSelection() {
    final bool shouldShowError = _showValidationErrors && _selectedRole == null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text(
            'الدور',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: shouldShowError 
                  ? AppColors.error 
                  : AppColors.borderColor,
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor.withOpacity(0.1),
                blurRadius: 3,
                offset: const Offset(0, 1),
              ),
            ],
            color: AppColors.white,
          ),
          child: Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    setState(() {
                      _selectedRole = 2;
                      _isDriver = false;
                    });
                  },
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(10),
                    bottomRight: Radius.circular(10),
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                    decoration: BoxDecoration(
                      color: _selectedRole == 2
                          ? AppColors.primary
                          : Colors.transparent,
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(10),
                        bottomRight: Radius.circular(10),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _selectedRole == 2
                                ? AppColors.white
                                : Colors.transparent,
                            border: Border.all(
                              color: _selectedRole == 2
                                  ? AppColors.white
                                  : AppColors.borderColor,
                              width: 2,
                            ),
                          ),
                          child: _selectedRole == 2
                              ? const Icon(
                                  Icons.check,
                                  size: 10,
                                  color: AppColors.primary,
                                )
                              : null,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'مشرف',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: _selectedRole == 2
                                ? AppColors.white
                                : AppColors.primaryText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () {
                    setState(() {
                      _selectedRole = 3;
                      _isDriver = true;
                    });
                  },
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(10),
                    bottomLeft: Radius.circular(10),
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                    decoration: BoxDecoration(
                      color: _selectedRole == 3
                          ? AppColors.primary
                          : Colors.transparent,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(10),
                        bottomLeft: Radius.circular(10),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _selectedRole == 3
                                ? AppColors.white
                                : Colors.transparent,
                            border: Border.all(
                              color: _selectedRole == 3
                                  ? AppColors.white
                                  : AppColors.borderColor,
                              width: 2,
                            ),
                          ),
                          child: _selectedRole == 3
                              ? const Icon(
                                  Icons.check,
                                  size: 10,
                                  color: AppColors.primary,
                                )
                              : null,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'سائق',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: _selectedRole == 3
                                ? AppColors.white
                                : AppColors.primaryText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (shouldShowError)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Row(
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 14,
                  color: AppColors.error,
                ),
                const SizedBox(width: 4),
                Text(
                  'يجب اختيار دور الموظف',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.error,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildSupervisorSelection() {
    if (!_supervisorsLoaded) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_supervisors.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(
              'المشرف المسؤول',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryText,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.borderColor),
              color: AppColors.white,
            ),
            child: const Text(
              'لا يوجد مشرفين متاحين',
              style: TextStyle(color: AppColors.secondaryText),
            ),
          ),
        ],
      );
    }

    final bool shouldShowError = _showValidationErrors && 
                               _isDriver && 
                               _selectedSupervisorId == null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text(
            'المشرف المسؤول',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: shouldShowError
                  ? AppColors.error
                  : AppColors.borderColor,
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor.withOpacity(0.1),
                blurRadius: 3,
                offset: const Offset(0, 1),
              ),
            ],
            color: AppColors.white,
          ),
          child: DropdownButtonFormField<int>(
            value: _selectedSupervisorId,
            items: _supervisors.map((supervisor) {
              return DropdownMenuItem<int>(
                value: supervisor['id'],
                child: Text(
                  supervisor['fullName'],
                  style: const TextStyle(fontSize: 14),
                ),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selectedSupervisorId = value;
              });
            },
            decoration: const InputDecoration(
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
            ),
            style: const TextStyle(color: AppColors.primaryText),
            dropdownColor: AppColors.white,
            icon: const Icon(Icons.arrow_drop_down, color: AppColors.primary),
            validator: (value) {
              if (_isDriver && value == null) {
                return '';
              }
              return null;
            },
          ),
        ),
        if (shouldShowError)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Row(
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 14,
                  color: AppColors.error,
                ),
                const SizedBox(width: 4),
                Text(
                  'يجب اختيار مشرف للسائق',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.error,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Future<void> _handleFormSubmission() async {
    setState(() {
      _showValidationErrors = true;
      _isLoading = true;
    });

    if (!_formKey.currentState!.validate()) {
      setState(() => _isLoading = false);
      return;
    }

    if (_selectedRole == null) {
      setState(() => _isLoading = false);
      return;
    }

    try {
      final controller = Get.find<EmployeesController>();
      final updatedEmployee = EmployeeEntity(
        id: widget.employee.id,
        fullName: _fullNameController.text,
        roleId: _selectedRole!.toString(),
        authUserId: widget.employee.authUserId,
        email: widget.employee.email,
        phone: _phoneController.text,
        supervisorId: _isDriver ? _selectedSupervisorId : null,
        licenseNumber: _isDriver ? _licenseNumberController.text : null,
        nationality: _isDriver ? _nationalityController.text : null,
      );

      final success = await controller.updateEmployee(updatedEmployee);
      if (success) {
        if (_isDriver) {
          final supabase = Supabase.instance.client;
          await supabase.from('drivers').upsert({
            'user_id': int.parse(updatedEmployee.id ?? '0'),
            'supervisor_id': updatedEmployee.supervisorId,
            'licenseNumber': updatedEmployee.licenseNumber,
            'nationality': updatedEmployee.nationality,
          });
        }
        
        Navigator.of(context).pop();
        showSuccessEmployeeEdited(context);
      } else {
        Get.snackbar(
          'خطأ',
          'فشل في تحديث الموظف',
          backgroundColor: AppColors.error,
          colorText: AppColors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        'خطأ',
        'حدث خطأ: ${e.toString()}',
        backgroundColor: AppColors.error,
        colorText: AppColors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Widget _buildSaveButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: AppColors.primaryGradient,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.25),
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
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 0,
          shadowColor: Colors.transparent,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isLoading)
              SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.white,
                ),
              )
            else
              const Icon(Icons.save, size: 20),
            const SizedBox(width: 8),
            Text(
              _isLoading ? 'جاري الحفظ...' : 'حفظ التعديلات',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        constraints: const BoxConstraints(maxWidth: 500),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.white,
              AppColors.scaffoldBackground,
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.primary,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowColor.withOpacity(0.25),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    const Text(
                      'تعديل بيانات الموظف',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    Positioned(
                      left: 0,
                      child: IconButton(
                        icon: const Icon(Icons.close, color: AppColors.secondaryText),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                
                Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildTextField(
                        label: 'الاسم الكامل',
                        controller: _fullNameController,
                        focusNode: _nameFocus,
                        isRequired: true,
                        hintText: 'أدخل الاسم الكامل للموظف',
                        prefixIcon: const Icon(Icons.person_outline, size: 20, color: AppColors.secondaryText),
                      ),
                      const SizedBox(height: 16),
                      
                      _buildTextField(
                        label: 'رقم الهاتف',
                        controller: _phoneController,
                        focusNode: _phoneFocus,
                        isRequired: true,
                        keyboardType: TextInputType.phone,
                        hintText: 'أدخل رقم الهاتف',
                        prefixIcon: const Icon(Icons.phone_outlined, size: 20, color: AppColors.secondaryText),
                      ),
                      const SizedBox(height: 16),
                      
                      _buildRoleSelection(),
                      const SizedBox(height: 16),
                      
                      if (_isDriver) ...[
                        _buildTextField(
                          label: 'رقم رخصة القيادة',
                          controller: _licenseNumberController,
                          focusNode: _licenseFocus,
                          isRequired: true,
                          hintText: 'أدخل رقم رخصة القيادة',
                          prefixIcon: const Icon(Icons.drive_eta_outlined, size: 20, color: AppColors.secondaryText),
                        ),
                        const SizedBox(height: 16),
                        
                        _buildTextField(
                          label: 'الجنسية',
                          controller: _nationalityController,
                          focusNode: _nationalityFocus,
                          isRequired: true,
                          hintText: 'أدخل الجنسية',
                          prefixIcon: const Icon(Icons.flag_outlined, size: 20, color: AppColors.secondaryText),
                        ),
                        const SizedBox(height: 16),
                        
                        _buildSupervisorSelection(),
                        const SizedBox(height: 16),
                      ],
                      
                      _buildSaveButton(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
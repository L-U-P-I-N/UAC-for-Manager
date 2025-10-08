import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/presentation/controllers/employees_controller.dart';
import 'package:united_accredited_company_manager_app/features/employee_management/presentation/dialogs/show_success_employee_added.dart';

class AddEmployeeFormDialog extends StatefulWidget {
  const AddEmployeeFormDialog({super.key});

  @override
  State<AddEmployeeFormDialog> createState() => _AddEmployeeFormDialogState();
}

class _AddEmployeeFormDialogState extends State<AddEmployeeFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _licenseNumberController = TextEditingController();
  final TextEditingController _nationalityController = TextEditingController();
  
  int? _selectedRole;
  bool _showValidationErrors = false;
  int? _selectedSupervisorId;
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _isDriver = false;

  // Focus nodes
  final FocusNode _nameFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final FocusNode _phoneFocus = FocusNode();
  final FocusNode _licenseFocus = FocusNode();
  final FocusNode _nationalityFocus = FocusNode();
  
  // Track touched and active fields
  final Set<String> _touchedFields = {};
  final Set<String> _activeFields = {};

  @override
  void initState() {
    super.initState();
    _initializeFocusManagement();
  }

  void _initializeFocusManagement() {
    _nameFocus.addListener(() => _handleFocusChange('full_name', _nameFocus));
    _emailFocus.addListener(() => _handleFocusChange('email', _emailFocus));
    _passwordFocus.addListener(() => _handleFocusChange('password', _passwordFocus));
    _phoneFocus.addListener(() => _handleFocusChange('phone', _phoneFocus));
    _licenseFocus.addListener(() => _handleFocusChange('license', _licenseFocus));
    _nationalityFocus.addListener(() => _handleFocusChange('nationality', _nationalityFocus));
  }

  void _handleFocusChange(String fieldKey, FocusNode focusNode) {
    if (focusNode.hasFocus) {
      setState(() => _activeFields.add(fieldKey));
    } else {
      setState(() {
        _touchedFields.add(fieldKey);
        _activeFields.remove(fieldKey);
      });
      _validateFieldOnBlur(fieldKey);
    }
  }

  void _validateFieldOnBlur(String fieldKey) {
    final controller = _getControllerForField(fieldKey);
    if (controller != null && controller.text.isEmpty) {
      setState(() {});
    }
  }

  TextEditingController? _getControllerForField(String fieldKey) {
    switch (fieldKey) {
      case 'full_name': return _fullNameController;
      case 'email': return _emailController;
      case 'password': return _passwordController;
      case 'phone': return _phoneController;
      case 'license': return _licenseNumberController;
      case 'nationality': return _nationalityController;
      default: return null;
    }
  }

  Future<List<Map<String, dynamic>>> _loadSupervisors() async {
    try {
      final controller = Get.find<EmployeesController>();
      return await controller.getAvailableSupervisors();
    } catch (e) {
      print('Error loading supervisors: $e');
      return [];
    }
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'يرجى إدخال البريد الإلكتروني';
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'بريد إلكتروني غير صالح';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'يرجى إدخال كلمة المرور';
    }
    if (value.length < 6) {
      return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
    }
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'يرجى إدخال رقم الجوال';
    }
    if (!RegExp(r'^[0-9]{10,15}$').hasMatch(value)) {
      return 'رقم جوال غير صالح';
    }
    return null;
  }

  String? _validateDriverField(String? value) {
    if (_isDriver && (value == null || value.isEmpty)) {
      return 'هذا الحقل مطلوب للسائقين';
    }
    return null;
  }

  Future<void> _handleFormSubmission() async {
    HapticFeedback.lightImpact();
    
    setState(() {
      _showValidationErrors = true;
      _isLoading = true;
    });

    if (!_formKey.currentState!.validate() || _selectedRole == null) {
      setState(() => _isLoading = false);
      return;
    }

    try {
      final controller = Get.find<EmployeesController>();
      await controller.addEmployeeWithAuth(
        fullName: _fullNameController.text,
        roleId: _selectedRole!,
        email: _emailController.text,
        password: _passwordController.text,
        phone: _phoneController.text,
        licenseNumber: _isDriver ? _licenseNumberController.text : null,
        nationality: _isDriver ? _nationalityController.text : null,
        supervisorId: _isDriver ? _selectedSupervisorId : null,
      );
      
      if (mounted) {
        Navigator.of(context).pop();
        showSuccessEmployeeAdded(context);
      }
    } catch (e) {
      Get.snackbar(
        'خطأ', 
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 4),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    _licenseNumberController.dispose();
    _nationalityController.dispose();
    
    _nameFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _phoneFocus.dispose();
    _licenseFocus.dispose();
    _nationalityFocus.dispose();
    
    super.dispose();
  }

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

  Widget _buildTextField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required String? Function(String?)? validator,
    FocusNode? focusNode,
    bool obscureText = false,
    TextInputType? keyboardType,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) {
    final bool isFieldTouched = _touchedFields.contains(label.toLowerCase());
    final bool isFieldActive = _activeFields.contains(label.toLowerCase());
    final bool hasError = validator?.call(controller.text) != null;
    final bool shouldShowError = (_showValidationErrors || isFieldTouched) && hasError && !isFieldActive;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildFieldLabel(label),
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
            obscureText: obscureText,
            keyboardType: keyboardType,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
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
                vertical: 14,
              ),
              prefixIcon: prefixIcon,
              suffixIcon: suffixIcon,
              errorStyle: const TextStyle(height: 0, fontSize: 0),
            ),
            validator: validator,
            onChanged: (value) {
              if (_touchedFields.contains(label.toLowerCase())) {
                setState(() => _activeFields.add(label.toLowerCase()));
              }
            },
          ),
        ),
        if (shouldShowError)
          Container(
            margin: const EdgeInsets.only(top: 4),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  size: 14,
                  color: AppColors.error,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    validator?.call(controller.text) ?? '',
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
          ),
      ],
    );
  }

  Widget _buildRoleSelection() {
    const String fieldKey = 'employee_role';
    final bool isFieldTouched = _touchedFields.contains(fieldKey);
    final bool isFieldActive = _activeFields.contains(fieldKey);
    final bool hasError = _selectedRole == null;
    final bool shouldShowError = (_showValidationErrors || isFieldTouched) && hasError && !isFieldActive;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildFieldLabel('الدور'),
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
          child: Row(
            children: [
              // Supervisor option
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedRole = 2;
                      _isDriver = false;
                      _touchedFields.add(fieldKey);
                      _activeFields.remove(fieldKey);
                    });
                  },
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
                            fontFamily: 'Cairo',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Driver option
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedRole = 3;
                      _isDriver = true;
                      _touchedFields.add(fieldKey);
                      _activeFields.remove(fieldKey);
                    });
                  },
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
                            fontFamily: 'Cairo',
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
          Container(
            margin: const EdgeInsets.only(top: 4),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  size: 14,
                  color: AppColors.error,
                ),
                const SizedBox(width: 6),
                const Expanded(
                  child: Text(
                    'يرجى تحديد دور الموظف (مشرف أو سائق)',
                    style: TextStyle(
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
          ),
      ],
    );
  }

  Widget _buildSupervisorDropdown() {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _loadSupervisors(),
      builder: (context, snapshot) {
        const String fieldKey = 'supervisor';
        final bool isFieldTouched = _touchedFields.contains(fieldKey);
        final bool isFieldActive = _activeFields.contains(fieldKey);
        final bool hasError = _selectedSupervisorId == null;
        final bool shouldShowError = (_showValidationErrors || isFieldTouched) && hasError && !isFieldActive;

        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildFieldLabel('المشرف المسؤول'),
              Container(
                padding: EdgeInsets.all(12),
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
                      color: AppColors.shadowColor,
                      blurRadius: 3,
                      offset: const Offset(0, 1),
                    ),
                  ],
                  color: AppColors.white,
                ),
                child: Text(
                  'لا يوجد مشرفين متاحين',
                  style: TextStyle(color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          );
        }

        final supervisors = snapshot.data!;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildFieldLabel('المشرف المسؤول'),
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
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  value: _selectedSupervisorId,
                  items: supervisors.map((supervisor) {
                    return DropdownMenuItem<int>(
                      value: supervisor['id'],
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          supervisor['fullName'],
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedSupervisorId = value;
                      _touchedFields.add(fieldKey);
                    });
                  },
                  hint: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'اختر المشرف المسؤول',
                      style: TextStyle(
                        color: AppColors.hintText,
                        fontFamily: 'Cairo',
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),
                  isExpanded: true,
                  borderRadius: BorderRadius.circular(10),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  icon: const Padding(
                    padding: EdgeInsets.only(left: 8),
                    child: Icon(Icons.arrow_drop_down),
                  ),
                ),
              ),
            ),
            if (shouldShowError)
              Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.warning_amber_rounded,
                      size: 14,
                      color: AppColors.error,
                    ),
                    const SizedBox(width: 6),
                    const Expanded(
                      child: Text(
                        'يجب اختيار مشرف للسائق',
                        style: TextStyle(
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
              ),
          ],
        );
      },
    );
  }

  Widget _buildAnimatedSaveButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: AppColors.primaryGradient,
        ),
        borderRadius: BorderRadius.circular(20),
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
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 0,
          shadowColor: Colors.transparent,
          disabledBackgroundColor: Colors.transparent,
          disabledForegroundColor: AppColors.white.withValues(alpha: 0.7),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_isLoading)
              SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColors.white.withValues(alpha: 0.9),
                  ),
                ),
              )
            else
              const Icon(Icons.check, size: 18),
            const SizedBox(width: 6),
            Text(
              _isLoading ? 'جاري الحفظ...' : 'حفظ',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                fontFamily: 'Cairo',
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
        constraints: const BoxConstraints(maxWidth: 400),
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
              color: AppColors.shadowColor.withValues(alpha: 0.25),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Stack(
            children: [
              Positioned(
                top: 8,
                left: 8,
                child: IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(
                    Icons.close_rounded,
                    color: AppColors.secondaryText,
                    size: 24,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.white.withValues(alpha: 0.8),
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(8),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: GestureDetector(
                  onTap: () => FocusScope.of(context).unfocus(),
                  child: Form(
                    key: _formKey,
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: AppColors.primaryGradient,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Text(
                              'إضافة مستخدم جديد',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppColors.white,
                                fontFamily: 'Cairo',
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(height: 16),

                          _buildTextField(
                            label: 'الاسم الكامل',
                            hint: 'أدخل الاسم الكامل للموظف',
                            controller: _fullNameController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'يرجى إدخال الاسم الكامل';
                              }
                              return null;
                            },
                            focusNode: _nameFocus,
                          ),
                          const SizedBox(height: 8),

                          _buildTextField(
                            label: 'البريد الإلكتروني',
                            hint: 'أدخل البريد الإلكتروني',
                            controller: _emailController,
                            validator: _validateEmail,
                            focusNode: _emailFocus,
                            keyboardType: TextInputType.emailAddress,
                            prefixIcon: const Icon(
                              Icons.email_outlined,
                              color: AppColors.secondaryText,
                              size: 20,
                            ),
                          ),
                          const SizedBox(height: 8),

                          _buildTextField(
                            label: 'رقم الجوال',
                            hint: 'أدخل رقم الجوال',
                            controller: _phoneController,
                            validator: _validatePhone,
                            focusNode: _phoneFocus,
                            keyboardType: TextInputType.phone,
                            prefixIcon: const Icon(
                              Icons.phone_outlined,
                              color: AppColors.secondaryText,
                              size: 20,
                            ),
                          ),
                          const SizedBox(height: 8),

                          _buildTextField(
                            label: 'كلمة المرور',
                            hint: 'أدخل كلمة المرور (6 أحرف على الأقل)',
                            controller: _passwordController,
                            validator: _validatePassword,
                            focusNode: _passwordFocus,
                            obscureText: _obscurePassword,
                            prefixIcon: const Icon(
                              Icons.lock_outline,
                              color: AppColors.secondaryText,
                              size: 20,
                            ),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword 
                                    ? Icons.visibility_off 
                                    : Icons.visibility,
                                color: Colors.grey,
                                size: 20,
                              ),
                              onPressed: () {
                                setState(() => _obscurePassword = !_obscurePassword);
                              },
                            ),
                          ),
                          const SizedBox(height: 8),

                          _buildRoleSelection(),
                          const SizedBox(height: 8),

                          if (_isDriver) ...[
                            _buildSupervisorDropdown(),
                            const SizedBox(height: 8),

                            _buildTextField(
                              label: 'رقم رخصة القيادة',
                              hint: 'أدخل رقم رخصة القيادة',
                              controller: _licenseNumberController,
                              validator: _validateDriverField,
                              focusNode: _licenseFocus,
                              prefixIcon: const Icon(
                                Icons.drive_eta_outlined,
                                color: AppColors.secondaryText,
                                size: 20,
                              ),
                            ),
                            const SizedBox(height: 8),

                            _buildTextField(
                              label: 'الجنسية',
                              hint: 'أدخل الجنسية',
                              controller: _nationalityController,
                              validator: _validateDriverField,
                              focusNode: _nationalityFocus,
                              prefixIcon: const Icon(
                                Icons.flag_outlined,
                                color: AppColors.secondaryText,
                                size: 20,
                              ),
                            ),
                            const SizedBox(height: 8),
                          ],

                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: _isLoading ? null : () => Navigator.pop(context),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.cancelButtonColor,
                                    foregroundColor: AppColors.white,
                                    padding: const EdgeInsets.symmetric(vertical: 12),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    elevation: 2,
                                    shadowColor: AppColors.shadowColor,
                                    disabledBackgroundColor: AppColors.cancelButtonColor.withValues(alpha: 0.5),
                                    disabledForegroundColor: AppColors.white.withValues(alpha: 0.5),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.close,
                                        size: 18,
                                        color: _isLoading
                                            ? AppColors.white.withValues(alpha: 0.5)
                                            : AppColors.white,
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        'إلغاء',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: 'Cairo',
                                          color: _isLoading
                                              ? AppColors.white.withValues(alpha: 0.5)
                                              : AppColors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildAnimatedSaveButton(),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
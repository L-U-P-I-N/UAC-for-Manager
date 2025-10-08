import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:united_accredited_company_manager_app/core/services/auth_service.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_styles.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
import 'package:united_accredited_company_manager_app/features/auth/presentation/pages/login_screen.dart';


class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _newPasswordFocusNode = FocusNode();
  final _confirmPasswordFocusNode = FocusNode();
  bool _isLoading = false;
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;
  String? _newPasswordError;
  String? _confirmPasswordError;
  bool _isNewPasswordValid = false;
  bool _isConfirmPasswordValid = false;

  @override
  void initState() {
    super.initState();
    _setupTextFieldListeners();
  }

  void _setupTextFieldListeners() {
    _newPasswordController.addListener(_validateNewPassword);
    _confirmPasswordController.addListener(_validateConfirmPassword);
  }

  void _validateNewPassword() {
    final value = _newPasswordController.text;
    setState(() {
      if (value.isEmpty) {
        _newPasswordError = 'الرجاء إدخال كلمة المرور الجديدة';
        _isNewPasswordValid = false;
      } else if (value.length < 6) {
        _newPasswordError = 'يجب أن تكون كلمة المرور 6 أحرف على الأقل';
        _isNewPasswordValid = false;
      } else {
        _newPasswordError = null;
        _isNewPasswordValid = true;
      }
    });
    // Re-validate confirm password when new password changes
    _validateConfirmPassword();
  }

  void _validateConfirmPassword() {
    final value = _confirmPasswordController.text;
    setState(() {
      if (value.isEmpty) {
        _confirmPasswordError = 'الرجاء تأكيد كلمة المرور';
        _isConfirmPasswordValid = false;
      } else if (value != _newPasswordController.text) {
        _confirmPasswordError = 'كلمتا المرور غير متطابقتين';
        _isConfirmPasswordValid = false;
      } else {
        _confirmPasswordError = null;
        _isConfirmPasswordValid = true;
      }
    });
  }

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    _newPasswordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  void _showErrorSnackbar(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.error,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      icon: Icon(
        Icons.error_outline,
        color: AppColors.white,
      ),
      shouldIconPulse: true,
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        contentPadding: const EdgeInsets.all(24),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: AppColors.successGradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_circle_outline,
                size: 48,
                color: AppColors.white,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'تم تحديث كلمة المرور بنجاح',
              style: AppStyles.getSubheadingStyle(context).copyWith(
                color: AppColors.primaryText,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              'تم تحديث كلمة المرور بنجاح. يمكنك الآن تسجيل الدخول بكلمة المرور الجديدة.',
              style: AppStyles.getBodyStyle(context).copyWith(
                color: AppColors.secondaryText,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Get.back();
                  Get.offAll(() => const LoginPage());
                },
                style: AppStyles.getPrimaryButtonStyle(context),
                child: Text(
                  'تسجيل الدخول',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLoadingDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => PopScope(
        canPop: false,
        child: AlertDialog(
          backgroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          contentPadding: const EdgeInsets.all(24),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(
                color: AppColors.primary,
                strokeWidth: 3,
              ),
              const SizedBox(height: 16),
              Text(
                'جارٍ تحديث كلمة المرور...',
                style: AppStyles.getBodyStyle(context).copyWith(
                  color: AppColors.primaryText,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _resetPassword() async {
    if (!_formKey.currentState!.validate()) return;
    
    if (_newPasswordController.text != _confirmPasswordController.text) {
      _showErrorSnackbar(
        'خطأ في البيانات',
        'كلمتا المرور غير متطابقتين',
      );
      return;
    }

    _showLoadingDialog();
    setState(() => _isLoading = true);

    try {
      await AuthService.resetPassword(_newPasswordController.text);
      Get.back(); // Close loading dialog
      _showSuccessDialog();
    } catch (e) {
      Get.back(); // Close loading dialog
      _showErrorSnackbar(
        'خطأ في النظام',
        'حدث خطأ أثناء تحديث كلمة المرور: ${e.toString()}',
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final isTablet = mediaQuery.size.width > 600;
    final isLandscape = mediaQuery.orientation == Orientation.landscape;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.background,
              AppColors.scaffoldBackground,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: mediaQuery.size.height - mediaQuery.padding.top - mediaQuery.padding.bottom,
              ),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    // Original logo image at top
                    Image.asset(
                      'assets/images/uac_building.png',
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    
                    // Reset password form
                    Expanded(
                      child: _buildResetPasswordForm(context, isTablet, isLandscape),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResetPasswordForm(BuildContext context, bool isTablet, bool isLandscape) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isTablet ? 32 : 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (!isLandscape) const SizedBox(height: 20),
          
          // Title
          Text(
            'إعادة تعيين كلمة المرور',
            style: TextStyle(
              fontSize: isTablet ? 32 : 28,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryText,
              fontFamily: 'Cairo',
            ),
            textAlign: TextAlign.center,
          ),
          
          SizedBox(height: isLandscape ? 16 : 24),
          
          // Subtitle
          Text(
            'أدخل كلمة المرور الجديدة وتأكيدها لحفظ التغييرات',
            style: TextStyle(
              fontSize: isTablet ? 18 : 16,
              fontWeight: FontWeight.w500,
              color: AppColors.secondaryText,
              fontFamily: 'Cairo',
            ),
            textAlign: TextAlign.center,
          ),
          
          SizedBox(height: isLandscape ? 24 : 40),
          
          // Form
          Container(
            constraints: BoxConstraints(
              maxWidth: isTablet ? 400 : double.infinity,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // New password field
                  _buildNewPasswordField(isTablet),
                  
                  SizedBox(height: isLandscape ? 16 : 24),
                  
                  // Confirm password field
                  _buildConfirmPasswordField(isTablet),
                  
                  SizedBox(height: isLandscape ? 24 : 32),
                  
                  // Submit button
                  _buildSubmitButton(isTablet),
                  
                  SizedBox(height: isLandscape ? 16 : 24),
                  
                  // Back to login link
                  _buildBackToLoginLink(isTablet),
                ],
              ),
            ),
          ),
          
          if (!isLandscape) const Spacer(),
        ],
      ),
    );
  }

  Widget _buildNewPasswordField(bool isTablet) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 4),
          child: Text(
            'كلمة المرور الجديدة',
            style: TextStyle(
              fontSize: isTablet ? 16 : 14,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
              fontFamily: 'Cairo',
            ),
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor,
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TextFormField(
            controller: _newPasswordController,
            focusNode: _newPasswordFocusNode,
            obscureText: _obscureNewPassword,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_) {
              FocusScope.of(context).requestFocus(_confirmPasswordFocusNode);
            },
            style: TextStyle(
              fontSize: isTablet ? 16 : 14,
              fontFamily: 'Cairo',
              color: AppColors.primaryText,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.grey100,
              hintText: 'أدخل كلمة المرور الجديدة',
              labelText: 'كلمة المرور الجديدة',
              helperText: 'يجب أن تكون 6 أحرف على الأقل',
              hintStyle: TextStyle(
                color: AppColors.hintText,
                fontSize: isTablet ? 16 : 14,
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w400,
              ),
              labelStyle: TextStyle(
                color: AppColors.secondaryText,
                fontSize: isTablet ? 14 : 12,
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w500,
              ),
              helperStyle: TextStyle(
                color: AppColors.hintText,
                fontSize: isTablet ? 12 : 11,
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w400,
              ),
              prefixIcon: Container(
                padding: const EdgeInsets.all(12),
                child: Icon(
                  Icons.lock_outline,
                  color: _newPasswordError != null 
                      ? AppColors.error 
                      : _isNewPasswordValid 
                          ? AppColors.success 
                          : AppColors.hintText,
                  size: isTablet ? 24 : 20,
                ),
              ),
              suffixIcon: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_isNewPasswordValid)
                    Container(
                      padding: const EdgeInsets.all(8),
                      child: Icon(
                        Icons.check_circle,
                        color: AppColors.success,
                        size: isTablet ? 20 : 18,
                      ),
                    ),
                  IconButton(
                    icon: Icon(
                      _obscureNewPassword 
                          ? Icons.visibility_outlined 
                          : Icons.visibility_off_outlined,
                      color: AppColors.hintText,
                      size: isTablet ? 24 : 20,
                    ),
                    onPressed: () {
                      setState(() => _obscureNewPassword = !_obscureNewPassword);
                    },
                  ),
                ],
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: AppColors.outline,
                  width: 1,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: AppColors.outline,
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: AppColors.primary,
                  width: 2,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: AppColors.error,
                  width: 1,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: AppColors.error,
                  width: 2,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'الرجاء إدخال كلمة المرور الجديدة';
              } else if (value.length < 6) {
                return 'يجب أن تكون كلمة المرور 6 أحرف على الأقل';
              }
              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _buildConfirmPasswordField(bool isTablet) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 4),
          child: Text(
            'تأكيد كلمة المرور',
            style: TextStyle(
              fontSize: isTablet ? 16 : 14,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
              fontFamily: 'Cairo',
            ),
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor,
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TextFormField(
            controller: _confirmPasswordController,
            focusNode: _confirmPasswordFocusNode,
            obscureText: _obscureConfirmPassword,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _resetPassword(),
            style: TextStyle(
              fontSize: isTablet ? 16 : 14,
              fontFamily: 'Cairo',
              color: AppColors.primaryText,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.grey100,
              hintText: 'أعد إدخال كلمة المرور',
              labelText: 'تأكيد كلمة المرور',
              helperText: 'يجب أن تطابق كلمة المرور الجديدة',
              hintStyle: TextStyle(
                color: AppColors.hintText,
                fontSize: isTablet ? 16 : 14,
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w400,
              ),
              labelStyle: TextStyle(
                color: AppColors.secondaryText,
                fontSize: isTablet ? 14 : 12,
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w500,
              ),
              helperStyle: TextStyle(
                color: AppColors.hintText,
                fontSize: isTablet ? 12 : 11,
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w400,
              ),
              prefixIcon: Container(
                padding: const EdgeInsets.all(12),
                child: Icon(
                  Icons.lock_outline,
                  color: _confirmPasswordError != null 
                      ? AppColors.error 
                      : _isConfirmPasswordValid 
                          ? AppColors.success 
                          : AppColors.hintText,
                  size: isTablet ? 24 : 20,
                ),
              ),
              suffixIcon: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_isConfirmPasswordValid)
                    Container(
                      padding: const EdgeInsets.all(8),
                      child: Icon(
                        Icons.check_circle,
                        color: AppColors.success,
                        size: isTablet ? 20 : 18,
                      ),
                    ),
                  IconButton(
                    icon: Icon(
                      _obscureConfirmPassword 
                          ? Icons.visibility_outlined 
                          : Icons.visibility_off_outlined,
                      color: AppColors.hintText,
                      size: isTablet ? 24 : 20,
                    ),
                    onPressed: () {
                      setState(() => _obscureConfirmPassword = !_obscureConfirmPassword);
                    },
                  ),
                ],
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: AppColors.outline,
                  width: 1,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: AppColors.outline,
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: AppColors.primary,
                  width: 2,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: AppColors.error,
                  width: 1,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: AppColors.error,
                  width: 2,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'الرجاء تأكيد كلمة المرور';
              } else if (value != _newPasswordController.text) {
                return 'كلمتا المرور غير متطابقتين';
              }
              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton(bool isTablet) {
    return Container(
      height: ResponsiveHelper.getResponsiveButtonHeight(context),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: _isLoading ? null : _resetPassword,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          disabledBackgroundColor: AppColors.disabledButtonColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(vertical: 0),
          elevation: 0,
        ),
        child: Text(
          'حفظ التغييرات',
          style: TextStyle(
            fontSize: isTablet ? 18 : 16,
            fontWeight: FontWeight.w600,
            fontFamily: 'Cairo',
          ),
        ),
      ),
    );
  }

  Widget _buildBackToLoginLink(bool isTablet) {
    return TextButton(
      onPressed: _isLoading ? null : () => Get.offAll(() => const LoginPage()),
      style: AppStyles.getTextButtonStyle(context),
      child: Text(
        'العودة لتسجيل الدخول',
        style: TextStyle(
          fontSize: isTablet ? 16 : 14,
          fontWeight: FontWeight.w500,
          fontFamily: 'Cairo',
          color: AppColors.primary,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }
}
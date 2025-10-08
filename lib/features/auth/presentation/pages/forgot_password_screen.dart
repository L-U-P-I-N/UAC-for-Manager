import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:united_accredited_company_manager_app/core/services/auth_service.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_styles.dart';
import 'package:united_accredited_company_manager_app/core/utility/responsive_helper.dart';
import 'package:united_accredited_company_manager_app/features/auth/presentation/pages/login_screen.dart';


class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _emailFocusNode = FocusNode();
  bool _isLoading = false;
  String? _emailError;
  bool _isEmailValid = false;

  @override
  void initState() {
    super.initState();
    AuthService.configDeepLink(context);
    _setupTextFieldListeners();
  }

  void _setupTextFieldListeners() {
    _emailController.addListener(_validateEmail);
  }

  void _validateEmail() {
    final value = _emailController.text.trim();
    setState(() {
      if (value.isEmpty) {
        _emailError = 'الرجاء إدخال البريد الإلكتروني';
        _isEmailValid = false;
      } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
        _emailError = 'الرجاء إدخال بريد إلكتروني صحيح';
        _isEmailValid = false;
      } else {
        _emailError = null;
        _isEmailValid = true;
      }
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _emailFocusNode.dispose();
    super.dispose();
  }

  Future<bool> _checkInternetConnection() async {
    try {
      final connectivityResult = await Connectivity().checkConnectivity();
      if (connectivityResult.contains(ConnectivityResult.none)) {
        _showErrorSnackbar(
          'لا يوجد اتصال بالإنترنت',
          'يرجى التحقق من اتصالك بالشبكة',
          backgroundColor: AppColors.warning,
        );
        return false;
      }
      return true;
    } catch (e) {
      debugPrint('Connectivity error: ${e.toString()}');
      return false;
    }
  }

  void _showErrorSnackbar(String title, String message, {Color? backgroundColor}) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: backgroundColor ?? AppColors.error,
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
              'تم إرسال الرابط بنجاح',
              style: AppStyles.getSubheadingStyle(context).copyWith(
                color: AppColors.primaryText,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              'تم إرسال رابط استعادة كلمة المرور إلى بريدك الإلكتروني. يرجى التحقق من صندوق الوارد والبريد العشوائي.',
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
                  'العودة لتسجيل الدخول',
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
                'جارٍ إرسال الرابط...',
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

  Future<void> _handleResetPassword() async {
    if (!_formKey.currentState!.validate()) return;
    if (!await _checkInternetConnection()) return;

    _showLoadingDialog();
    setState(() => _isLoading = true);

    try {
      await AuthService.requestResetPassword(_emailController.text, context);
      Get.back(); // Close loading dialog
      _showSuccessDialog();
    } catch (e) {
      Get.back(); // Close loading dialog
      _showErrorSnackbar(
        'خطأ في النظام',
        'حدث خطأ أثناء إرسال رابط الاستعادة: ${e.toString()}',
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
                    
                    // Forgot password form
                    Expanded(
                      child: _buildForgotPasswordForm(context, isTablet, isLandscape),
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

  Widget _buildForgotPasswordForm(BuildContext context, bool isTablet, bool isLandscape) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isTablet ? 32 : 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (!isLandscape) const SizedBox(height: 20),
          
          // Title
          Text(
            'استعادة كلمة المرور',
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
            'أدخل بريدك الإلكتروني وسنرسل لك رابط لاستعادة كلمة المرور',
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
                  // Email field
                  _buildEmailField(isTablet),
                  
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

  Widget _buildEmailField(bool isTablet) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 4),
          child: Text(
            'البريد الإلكتروني',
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
            controller: _emailController,
            focusNode: _emailFocusNode,
            keyboardType: TextInputType.emailAddress,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _handleResetPassword(),
            style: TextStyle(
              fontSize: isTablet ? 16 : 14,
              fontFamily: 'Cairo',
              color: AppColors.primaryText,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.grey100,
              hintText: 'أدخل بريدك الإلكتروني',
              labelText: 'البريد الإلكتروني',
              helperText: 'سيتم إرسال رابط الاستعادة إلى هذا البريد',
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
                  Icons.email_outlined,
                  color: _emailError != null 
                      ? AppColors.error 
                      : _isEmailValid 
                          ? AppColors.success 
                          : AppColors.hintText,
                  size: isTablet ? 24 : 20,
                ),
              ),
              suffixIcon: _isEmailValid
                  ? Container(
                      padding: const EdgeInsets.all(12),
                      child: Icon(
                        Icons.check_circle,
                        color: AppColors.success,
                        size: isTablet ? 24 : 20,
                      ),
                    )
                  : null,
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
                return 'الرجاء إدخال البريد الإلكتروني';
              } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                return 'الرجاء إدخال بريد إلكتروني صحيح';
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
        onPressed: _isLoading ? null : _handleResetPassword,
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
          'إرسال رابط الاستعادة',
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
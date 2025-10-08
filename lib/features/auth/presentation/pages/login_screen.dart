import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:united_accredited_company_manager_app/core/routes/app_routes.dart';
import 'package:united_accredited_company_manager_app/core/services/auth_service.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/features/auth/presentation/pages/forgot_password_screen.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final authService = Get.find<AuthService>();
  final _formKey = GlobalKey<FormState>();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  
  bool rememberMe = false;
  bool isLoading = false;
  bool _isPasswordVisible = false;
  String? _emailError;
  String? _passwordError;
  bool _isEmailValid = false;
  bool _isPasswordValid = false;

  @override
  void initState() {
    super.initState();
    _loadRememberMe();
    _setupTextFieldListeners();
  }
  
  void _setupTextFieldListeners() {
    emailController.addListener(_validateEmail);
    passwordController.addListener(_validatePassword);
  }
  
  void _validateEmail() {
    final value = emailController.text.trim();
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
  
  void _validatePassword() {
    final value = passwordController.text;
    setState(() {
      if (value.isEmpty) {
        _passwordError = 'الرجاء إدخال كلمة المرور';
        _isPasswordValid = false;
      } else if (value.length < 6) {
        _passwordError = 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
        _isPasswordValid = false;
      } else {
        _passwordError = null;
        _isPasswordValid = true;
      }
    });
  }
  
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  // @override
  // void didChangeDependencies() {
  //   super.didChangeDependencies();
  //   _checkAutoLogin();
  // }

  // Future<void> _checkAutoLogin() async {
  //   final isAuthenticated = await authService.checkAuthStatus();
  //   if (isAuthenticated && mounted) {
  //     WidgetsBinding.instance.addPostFrameCallback((_) {
  //       Get.offAllNamed(AppRoutes.managerDashboard);
  //     });
  //   }
  // }
  
  Future<void> _loadRememberMe() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      rememberMe = prefs.getBool('rememberMe') ?? false;
      if (rememberMe) {
        emailController.text = prefs.getString('savedEmail') ?? '';
        passwordController.text = prefs.getString('savedPassword') ?? '';
      }
    });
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
  
  void _showSuccessSnackbar(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.success,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      icon: Icon(
        Icons.check_circle_outline,
        color: AppColors.white,
      ),
      shouldIconPulse: true,
    );
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;
    
    final hasConnection = await _checkInternetConnection();
    if (!hasConnection) return;

    setState(() => isLoading = true);

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('rememberMe', rememberMe);
      if (rememberMe) {
        await prefs.setString('savedEmail', emailController.text.trim());
        await prefs.setString('savedPassword', passwordController.text.trim());
      } else {
        await prefs.remove('savedEmail');
        await prefs.remove('savedPassword');
      }

      final success = await authService.signInManager(
        emailController.text.trim(),
        passwordController.text.trim(),
        rememberMe: rememberMe,
      );

      if (success) {
        _showSuccessSnackbar(
          'تم تسجيل الدخول بنجاح',
          'مرحباً بك في نظام الإدارة',
        );
        await Future.delayed(const Duration(milliseconds: 800));
        Get.offAllNamed(AppRoutes.managerDashboard);
      } else {
        _showErrorSnackbar(
          'فشل تسجيل الدخول',
          'تأكد من صحة البريد الإلكتروني وكلمة المرور',
        );
      }
    } catch (e) {
      _showErrorSnackbar(
        'خطأ في النظام',
        'حدث خطأ غير متوقع: ${e.toString()}',
      );
    } finally {
      if (mounted) setState(() => isLoading = false);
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
                    
                    // Login form
                    Expanded(
                      child: _buildLoginForm(context, isTablet, isLandscape),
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
  
  Widget _buildLoginForm(BuildContext context, bool isTablet, bool isLandscape) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isTablet ? 32 : 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (!isLandscape) const SizedBox(height: 20),
          
          // Welcome text
          Text(
            'تسجيل الدخول للمدير',
            style: TextStyle(
              fontSize: isTablet ? 32 : 28,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryText,
              fontFamily: 'Cairo',
            ),
            textAlign: TextAlign.center,
          ),
          
          SizedBox(height: isLandscape ? 16 : 24),
          
          Text(
            'أدخل بياناتك للوصول إلى لوحة التحكم',
            style: TextStyle(
              fontSize: isTablet ? 18 : 16,
              fontWeight: FontWeight.w500,
              color: AppColors.secondaryText,
              fontFamily: 'Cairo',
            ),
            textAlign: TextAlign.center,
          ),
          
          SizedBox(height: isLandscape ? 24 : 40),
          
          // Login form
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
                  
                  SizedBox(height: isLandscape ? 16 : 24),
                  
                  // Password field
                  _buildPasswordField(isTablet),
                  
                  SizedBox(height: isLandscape ? 12 : 16),
                  
                  // Remember me checkbox
                  _buildRememberMeCheckbox(),
                  
                  SizedBox(height: isLandscape ? 24 : 32),
                  
                  // Login button
                  _buildLoginButton(isTablet),
                  
                  SizedBox(height: isLandscape ? 16 : 24),
                  
                  // Forgot password link
                  _buildForgotPasswordLink(),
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
            controller: emailController,
            focusNode: _emailFocusNode,
            keyboardType: TextInputType.emailAddress,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_) {
              FocusScope.of(context).requestFocus(_passwordFocusNode);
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
              hintText: 'أدخل بريدك الإلكتروني',
              hintStyle: TextStyle(
                color: AppColors.hintText,
                fontSize: isTablet ? 16 : 14,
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
                  : _emailError != null
                      ? Container(
                          padding: const EdgeInsets.all(12),
                          child: Icon(
                            Icons.error_outline,
                            color: AppColors.error,
                            size: isTablet ? 24 : 20,
                          ),
                        )
                      : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: AppColors.grey300,
                  width: 1,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: _emailError != null 
                      ? AppColors.error 
                      : _isEmailValid 
                          ? AppColors.success 
                          : AppColors.grey300,
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: _emailError != null 
                      ? AppColors.error 
                      : _isEmailValid 
                          ? AppColors.success 
                          : AppColors.primary,
                  width: 2,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: AppColors.error,
                  width: 2,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: AppColors.error,
                  width: 2,
                ),
              ),
              contentPadding: EdgeInsets.all(isTablet ? 20 : 16),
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
        // Enhanced RTL validation message
        if (_emailError != null)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(top: 8, right: 4),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              //color: AppColors.errorContainer,
              borderRadius: BorderRadius.circular(8),
              // border: Border.all(
              //   color: AppColors.error.withValues(alpha: 0.2),
              //   width: 1,
              // ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              textDirection: TextDirection.rtl,
              children: [
                Expanded(
                  child: Text(
                    _emailError!,
                    style: TextStyle(
                      color: AppColors.error,
                      fontSize: 12,
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.right,
                    textDirection: TextDirection.rtl,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.error_outline,
                  color: AppColors.error,
                  size: 16,
                ),
              ],
            ),
          ),
      ],
    );
  }
  
  Widget _buildPasswordField(bool isTablet) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 4),
          child: Text(
            'كلمة المرور',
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
            controller: passwordController,
            focusNode: _passwordFocusNode,
            obscureText: !_isPasswordVisible,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) {
              if (_formKey.currentState!.validate()) {
                _handleLogin();
              }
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
              hintText: 'أدخل كلمة المرور',
              hintStyle: TextStyle(
                color: AppColors.hintText,
                fontSize: isTablet ? 16 : 14,
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w400,
              ),
              prefixIcon: Container(
                padding: const EdgeInsets.all(12),
                child: Icon(
                  Icons.lock_outline,
                  color: _passwordError != null 
                      ? AppColors.error 
                      : _isPasswordValid 
                          ? AppColors.success 
                          : AppColors.hintText,
                  size: isTablet ? 24 : 20,
                ),
              ),
              suffixIcon: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_isPasswordValid)
                    Container(
                      padding: const EdgeInsets.all(12),
                      child: Icon(
                        Icons.check_circle,
                        color: AppColors.success,
                        size: isTablet ? 24 : 20,
                      ),
                    ),
                  if (_passwordError != null)
                    Container(
                      padding: const EdgeInsets.all(12),
                      child: Icon(
                        Icons.error_outline,
                        color: AppColors.error,
                        size: isTablet ? 24 : 20,
                      ),
                    ),
                  IconButton(
                    icon: Icon(
                      _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                      color: AppColors.hintText,
                      size: isTablet ? 24 : 20,
                    ),
                    onPressed: () {
                      HapticFeedback.lightImpact();
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                ],
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: AppColors.grey300,
                  width: 1,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: _passwordError != null 
                      ? AppColors.error 
                      : _isPasswordValid 
                          ? AppColors.success 
                          : AppColors.grey300,
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: _passwordError != null 
                      ? AppColors.error 
                      : _isPasswordValid 
                          ? AppColors.success 
                          : AppColors.primary,
                  width: 2,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: AppColors.error,
                  width: 2,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: AppColors.error,
                  width: 2,
                ),
              ),
              contentPadding: EdgeInsets.all(isTablet ? 20 : 16),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'الرجاء إدخال كلمة المرور';
              } else if (value.length < 6) {
                return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
              }
              return null;
            },
          ),
        ),
        // Enhanced RTL validation message
        if (_passwordError != null)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(top: 8, right: 4),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              //color: AppColors.errorContainer,
              borderRadius: BorderRadius.circular(8),
              // border: Border.all(
              //   color: AppColors.error.withValues(alpha: 0.2),
              //   width: 1,
              // ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              textDirection: TextDirection.rtl,
              children: [
                Expanded(
                  child: Text(
                    _passwordError!,
                    style: TextStyle(
                      color: AppColors.error,
                      fontSize: 12,
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.right,
                    textDirection: TextDirection.rtl,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.error_outline,
                  color: AppColors.error,
                  size: 16,
                ),
              ],
            ),
          ),
      ],
    );
  }
  
  Widget _buildRememberMeCheckbox() {
    return Padding(
      padding: const EdgeInsets.only(right: 4),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // Checkbox appears first (rightmost in RTL)
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: rememberMe ? AppColors.primary : AppColors.outline,
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadowColor,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: isLoading
                      ? null
                      : () async {
                          HapticFeedback.lightImpact();
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.setBool('rememberMe', !rememberMe);
                          setState(() => rememberMe = !rememberMe);
                        },
                  borderRadius: BorderRadius.circular(4),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: rememberMe ? AppColors.primary : AppColors.surface,
                    ),
                    child: rememberMe
                        ? Icon(
                            Icons.check,
                            color: AppColors.white,
                            size: 16,
                          )
                        : null,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Text appears second (leftmost in RTL)
            Expanded(
              child: GestureDetector(
                onTap: isLoading
                    ? null
                    : () async {
                        HapticFeedback.lightImpact();
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.setBool('rememberMe', !rememberMe);
                        setState(() => rememberMe = !rememberMe);
                      },
                child: Text(
                  'تذكرني',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryText,
                    fontFamily: 'Cairo',
                  ),
                  textAlign: TextAlign.start,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildLoginButton(bool isTablet) {
    return Container(
      width: double.infinity,
      height: isTablet ? 60 : 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primary,
                AppColors.primary.withValues(alpha: 0.8),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.5),
              width: 1,
            ),
          ),
          child: InkWell(
            onTap: isLoading ? null : () {
              HapticFeedback.mediumImpact();
              _handleLogin();
            },
            borderRadius: BorderRadius.circular(14),
            child: Container(
              padding: EdgeInsets.all(isTablet ? 20 : 16),
              child: Center(
                child: isLoading
                    ? SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.white,
                          ),
                        ),
                      )
                    : Text(
                        'تسجيل الدخول',
                        style: TextStyle(
                          fontSize: isTablet ? 18 : 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                          fontFamily: 'Cairo',
                          letterSpacing: 0.5,
                        ),
                        textDirection: TextDirection.rtl,
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildForgotPasswordLink() {
    return TextButton(
      onPressed: isLoading
          ? null
          : () {
              HapticFeedback.lightImpact();
              Get.to(() => ForgotPasswordScreen());
            },
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        overlayColor: AppColors.primary.withValues(alpha: 0.1),
      ),
      child: RichText(
        textAlign: TextAlign.center,
        textDirection: TextDirection.rtl,
        text: TextSpan(
          children: [
            TextSpan(
              text: 'هل نسيت كلمة السر؟ ',
              style: TextStyle(
                color: AppColors.secondaryText,
                fontSize: 14,
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w400,
              ),
            ),
            TextSpan(
              text: 'انقر هنا',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
                fontFamily: 'Cairo',
                decoration: TextDecoration.underline,
                decorationColor: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

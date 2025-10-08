import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:united_accredited_company_manager_app/core/routes/app_routes.dart';
import 'package:united_accredited_company_manager_app/core/routes/supabase.dart';
import 'package:united_accredited_company_manager_app/core/services/controller/user_controller.dart';
import 'package:united_accredited_company_manager_app/core/models/user.dart';
import 'package:united_accredited_company_manager_app/features/auth/presentation/pages/reset_password_screen.dart';
// import 'package:united_accredited_company_manager_app/core/services/firebase_api.dart';

class AuthService extends GetxService {
  final supabase = SupabaseConfig.client;
  final UserController userController = Get.find<UserController>();
  var currentUser = Rxn<AppUser>();
  RxBool isAuthenticated = false.obs;

   Future<void> initialize() async {
    await _checkAutoLogin();
  }

  Future<void> _checkAutoLogin() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final rememberMe = prefs.getBool('rememberMe') ?? false;
      
      if (!rememberMe) return;

      final session = supabase.auth.currentSession;
      if (session != null && !await _isSessionExpired()) {
        final email = prefs.getString('savedEmail');
        final password = prefs.getString('savedPassword');
        if (email != null && password != null) {
          // Sign in without navigating
          await signInManager(email, password, rememberMe: true);
        }
      }
    } catch (e) {
      print('⚠️ Auto-login error: $e');
      await _clearSession();
    }
  }

  Future<bool> _isSessionExpired() async {
    final prefs = await SharedPreferences.getInstance();
    final lastLogin = prefs.getString('lastLoginTime');
    if (lastLogin == null) return true;

    final lastTime = DateTime.parse(lastLogin);
    return DateTime.now().difference(lastTime).inHours > 24;
  }

  Future<void> _clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('lastLoginTime');
    await prefs.remove('savedEmail');
    await prefs.remove('savedPassword');
    await prefs.setBool('rememberMe', false);

    userController.signOut();
    currentUser.value = null;
    isAuthenticated.value = false;
  }

  Future<void> _logActivity(String action, String description) async {
    try {
      final user = userController.user.value;
      if (user == null) return;

      final fullDescription = '${user.fullName} - $description';

      await supabase.from('activity_logs').insert({
        'user_id': user.id,
        'action': action,
        'description': fullDescription,
        'created_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      print('فشل في تسجيل النشاط: $e');
    }
  }

  Future<bool> signInManager(
    String email,
    String password, {
    bool rememberMe = false,
  }) async {
    try {
      final response = await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      final userData =
          await supabase
              .from('users')
              .select('*, roles(name)')
              .eq('auth_user_id', response.user!.id)
              .single();

      if (userData['roles']['name'] != 'Manager') {
        throw Exception('ليس لديك صلاحية الدخول كنظام مدير');
      }

      final user = AppUser(
        id: userData['id'].toString(),
        email: userData['email'] ?? '',
        fullName: userData['full_name'] ?? '',
        role: userData['roles']['name'] ?? '',
      );

      userController.setUser(user);
      currentUser.value = user;
      isAuthenticated.value = true;

      // try {
      //   if (Get.isRegistered<FirebaseApi>()) {
      //     final firebaseApi = Get.find<FirebaseApi>();
      //     await firebaseApi.saveTokenForCurrentUser();
      //   }
      // } catch (e) {
      //   print('⚠️ Error saving FCM token: $e');
      // }

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('lastLoginTime', DateTime.now().toString());
      await prefs.setBool('rememberMe', rememberMe);

      if (rememberMe) {
        await prefs.setString('savedEmail', email);
        await prefs.setString('savedPassword', password);
      } else {
        await prefs.remove('savedEmail');
        await prefs.remove('savedPassword');
      }

      await _logActivity('login', 'تسجيل دخول المدير');
      // Get.offAllNamed(AppRoutes.managerDashboard);
      return true;
    } catch (e) {

      print('SignIn Error: $e');
      return false;
    }
  }

  Future<bool> checkAuthStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final rememberMe = prefs.getBool('rememberMe') ?? false;
    final session = supabase.auth.currentSession;

    return rememberMe && session != null && !(await _isSessionExpired());
  }

  Future<void> signOut() async {
    try {
      await _logActivity('logout', 'تسجيل خروج المدير');
      await supabase.auth.signOut();
      await _clearSession();

      // Use safe navigation
      Get.offAllNamed(AppRoutes.login);
    } catch (e) {
      print('SignOut error: $e');
      if (Get.isSnackbarOpen) {
        Get.back(); // Close existing snackbar if any
      }
      Get.snackbar('خطأ في تسجيل الخروج', e.toString());
    }
  }
  //================================================================================================
  //================================================================================================

  static Future<void> requestResetPassword(String email, BuildContext context) async {
    try {
      await SupabaseConfig.client.auth.resetPasswordForEmail(
        email,
        redirectTo: 'devcode://password-reset',
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تم إرسال رابط إعادة التعيين إلى بريدك الإلكتروني')),
      );
    } catch (e) {
      print(e.toString());
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('فشل إرسال رابط إعادة التعيين: ${e.toString()}')),
      );
    }
  }

  static void configDeepLink(BuildContext context) {
    final appLinks = AppLinks();

    appLinks.uriLinkStream.listen((uri) {
      if (uri.host == 'password-reset') {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => ResetPasswordScreen()),
          (route) => false,
        );
      }
    });
  }

  static Future<void> resetPassword(String newPassword) async {
    await SupabaseConfig.client.auth.updateUser(
      UserAttributes(password: newPassword),
    );
    Get.offAllNamed('/login');
  }
}

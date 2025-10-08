// Create a new file: core/middleware/auth_middleware.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/routes/route_middleware.dart';
import 'package:united_accredited_company_manager_app/core/routes/app_routes.dart';
import 'package:united_accredited_company_manager_app/core/services/auth_service.dart';

class AuthMiddleware extends GetMiddleware {
  final AuthService authService = Get.find();

  @override
  RouteSettings? redirect(String? route) {
    return authService.isAuthenticated.value 
        ? null 
        : const RouteSettings(name: AppRoutes.login);
  }

  @override
  GetPage? onPageCalled(GetPage? page) {
    print('Redirecting to ${page?.name}');
    return super.onPageCalled(page);
  }
}
class ReverseAuthMiddleware extends GetMiddleware {
  final AuthService authService = Get.find();

  @override
  RouteSettings? redirect(String? route) {
    return authService.isAuthenticated.value 
        ? const RouteSettings(name: AppRoutes.managerDashboard)
        : null;
  }
}
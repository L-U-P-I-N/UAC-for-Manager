// Application routes configuration file.
// This file defines all routes used in the application and provides
// navigation utilities.

import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Core services
import 'package:united_accredited_company_manager_app/core/services/auth_service.dart';
import 'package:united_accredited_company_manager_app/core/services/middleware/auth_middleware.dart';
import 'package:united_accredited_company_manager_app/features/auth/presentation/pages/login_screen.dart';
// import 'package:united_accredited_company_manager_app/features/authentication/login_screen.dart';

// Authentication screens

// Feature screens
import 'package:united_accredited_company_manager_app/features/employee_management/presentation/pages/employee_management_page.dart';
import 'package:united_accredited_company_manager_app/features/task_management/presentation/pages/task_management_page.dart';
import 'package:united_accredited_company_manager_app/features/vehicle_management/presentation/pages/vehicle_management_page.dart';
import 'package:united_accredited_company_manager_app/features/reports/presentation/pages/reports_page.dart';
import 'package:united_accredited_company_manager_app/features/activity_log/presentation/pages/activity_log_screen.dart';

import '../../features/dashboard/presentation/pages/dashboard_page.dart';



/// Main routes configuration class for the application.
/// Contains all route definitions and navigation helpers.
class AppRoutes {
  // Private constructor to prevent instantiation
  AppRoutes._();

  /// Authentication routes
  static const String splash = '/';
  static const String login = '/login';
  static const String forgotPassword = '/forgot-password';

  /// Dashboard routes
  static const String driverDashboard = '/driver-dashboard';
  static const String managerDashboard = '/manager-dashboard';

  /// Feature routes
  // static const String dashboard = '/dashboard';
  static const String tasks = '/tasks';
  static const String taskList = '/task-list';
  static const String taskManagement = '/task-management';
  static const String taskExample = '/task-example';
  static const String employees = '/employees';
  static const String employeeManagement = '/employee-management';
  static const String vehicles = '/vehicles';
  static const String vehicleManagement = '/vehicle-management';
  static const String reports = '/reports';
  static const String activityLog = '/activity-log';

  /// Settings and profile
  static const String settings = '/settings';

  /// Initial route when the app starts
  static String get initialRoute => login;

  /// List of all routes in the application
  static final List<GetPage> routes = [

    GetPage(
      name: login, 
      page: () => const LoginPage(),
      middlewares: [ReverseAuthMiddleware()],
    ),
    GetPage(
      name: managerDashboard, 
      page: () => const DashboardPage(),
      middlewares: [AuthMiddleware()],
    ),
    

    // Features
    GetPage(
      name: tasks,
      page: () =>  TaskManagementPage(),
      transition: Transition.rightToLeft,
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: taskManagement,
      page: () =>  TaskManagementPage(),
      transition: Transition.rightToLeft,
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: employees,
      page: () =>  EmployeeManagementPage(),
      transition: Transition.rightToLeft,
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: employeeManagement,
      page: () =>  EmployeeManagementPage(),
      transition: Transition.rightToLeft,
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: vehicles,
      page: () => const VehicleManagementPage(),
      transition: Transition.rightToLeft,
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: reports,
      page: () => const ReportsPage(),
      transition: Transition.rightToLeft,
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: vehicleManagement,
      page: () => const VehicleManagementPage(),
      transition: Transition.rightToLeft,
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: activityLog,
      page: () =>  ActivityLogScreen(),
      transition: Transition.rightToLeft,
      middlewares: [AuthMiddleware()],
    ),


  ];

  /// Navigation helper methods

  /// Navigate to login screen
  //static void goToLogin() => Get.offAllNamed(login);

  /// Navigate to driver dashboard
  static void goToDriverDashboard() => Get.offAllNamed(driverDashboard);

  /// Navigate to manager dashboard
  static void goToManagerDashboard() => Get.offAllNamed(managerDashboard);

  /// Navigate to main dashboard (clears navigation stack)
  // static void goToDashboard() => Get.offAllNamed(dashboard);

  /// Navigate to task list screen (Clean Architecture)
  static void goToTaskList() => Get.toNamed(taskList);

  /// Navigate to task management screen (Clean Architecture)
  static void goToTaskManagement() => Get.toNamed(taskManagement);

  /// Navigate to task management example
  static void goToTaskExample() => Get.toNamed(taskExample);

  /// Navigate to employee management screen
  static void goToEmployeeManagement() => Get.toNamed(employeeManagement);

  /// Navigate to vehicle management screen
  static void goToVehicleManagement() => Get.toNamed(vehicleManagement);

  /// Navigate to reports screen
  static void goToReports() => Get.toNamed(reports);

  /// Navigate to activity log screen
  static void goToActivityLog() => Get.toNamed(activityLog);

  /// Navigate to settings screen
  static void goToSettings() => Get.toNamed(settings);
}

/// Authentication middleware to check if user is logged in
class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    // Get the authentication service
    try {
      final authService = Get.find<AuthService>();

      // Check if user is authenticated
      if (!authService.isAuthenticated()) {
        print('🔒 AuthMiddleware: User not authenticated, redirecting to login');
        return const RouteSettings(name: AppRoutes.login);
      }

      print('✅ AuthMiddleware: User authenticated, allowing access to $route');
      return null; // Allow navigation
    } catch (e) {
      // If AuthService is not found, redirect to login
      print('❌ AuthMiddleware: AuthService not found, redirecting to login');
      return const RouteSettings(name: AppRoutes.login);
    }
  }
}

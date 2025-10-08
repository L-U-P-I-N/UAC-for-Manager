class AppConstants {
  // App Information
  static const String appName = 'United Accredited Company Manager';
  static const String appVersion = '1.0.0';
  
  // UI Constants
  static const double defaultRadius = 12.0;
  static const double cardRadius = 16.0;
  static const double buttonRadius = 8.0;
  static const double defaultPadding = 16.0;
  static const double defaultMargin = 8.0;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 400);
  static const Duration longAnimation = Duration(milliseconds: 600);
  
  // Breakpoints
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 900;
  static const double desktopBreakpoint = 1200;
  
  // Database Constants
  static const int pageSize = 20;
  static const int maxRetries = 3;
  
  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 50;
  
  // Asset Paths
  static const String imagesPath = 'assets/images/';
  static const String iconsPath = 'assets/icons/';
  static const String jsonPath = 'assets/json/';
  
  // Network
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}

class AppStrings {
  // Authentication
  static const String login = 'تسجيل الدخول';
  static const String email = 'البريد الإلكتروني';
  static const String password = 'كلمة المرور';
  static const String rememberMe = 'تذكرني';
  static const String forgotPassword = 'هل نسيت كلمة السر؟';
  static const String invalidEmail = 'الرجاء إدخال بريد إلكتروني صحيح';
  static const String invalidPassword = 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
  
  // Dashboard
  static const String dashboard = 'لوحة التحكم';
  static const String welcome = 'مرحباً';
  static const String keyMetrics = 'المقاييس الرئيسية';
  static const String tasksOverview = 'نظرة عامة على المهام';
  static const String criticalAlerts = 'التنبيهات الهامة';
  static const String quickActions = 'الإجراءات السريعة';
  
  // Navigation
  static const String taskManagement = 'إدارة المهام';
  static const String employeeManagement = 'إدارة الموظفين';
  static const String vehicleManagement = 'إدارة المركبات';
  static const String reports = 'التقارير';
  static const String activityLog = 'سجل الأنشطة';
  
  // Actions
  static const String add = 'إضافة';
  static const String edit = 'تعديل';
  static const String delete = 'حذف';
  static const String save = 'حفظ';
  static const String cancel = 'إلغاء';
  static const String confirm = 'تأكيد';
  static const String refresh = 'تحديث';
  
  // Status
  static const String completed = 'مكتمل';
  static const String pending = 'قيد الانتظار';
  static const String inProgress = 'قيد التنفيذ';
  static const String cancelled = 'ملغى';
  static const String delayed = 'متأخر';
  
  // Messages
  static const String noInternetConnection = 'لا يوجد اتصال بالإنترنت';
  static const String checkNetworkConnection = 'يرجى التحقق من اتصالك بالشبكة';
  static const String loginFailed = 'فشل تسجيل الدخول';
  static const String systemError = 'خطأ في النظام';
  static const String unexpectedError = 'حدث خطأ غير متوقع';
  static const String noDataAvailable = 'لا توجد بيانات متاحة حالياً';
  static const String noAlertsAvailable = 'لا توجد تنبيهات حالية';
}
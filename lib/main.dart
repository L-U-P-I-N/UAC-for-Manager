import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart'
    show
        AndroidNotificationChannel,
        AndroidNotificationDetails,
        FlutterLocalNotificationsPlugin,
        Importance,
        NotificationDetails,
        Priority;
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:united_accredited_company_manager_app/core/routes/supabase.dart';
import 'package:united_accredited_company_manager_app/core/services/controller/user_controller.dart';
import 'package:united_accredited_company_manager_app/core/routes/app_routes.dart';
import 'package:united_accredited_company_manager_app/core/services/auth_service.dart';
import 'package:united_accredited_company_manager_app/core/services/firebase/firebase_api.dart';
import 'package:united_accredited_company_manager_app/core/services/firebase/token_repository.dart';
import 'package:united_accredited_company_manager_app/core/theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/features/reports/data/reports_repository.dart';
import 'package:united_accredited_company_manager_app/features/reports/data/tasks_repository.dart';
import 'package:united_accredited_company_manager_app/features/reports/data/vehicles_repository.dart';
import 'package:united_accredited_company_manager_app/features/reports/presentation/controllers/reports_controller.dart';
// import '../theme/app_colors.dart';
import 'package:united_accredited_company_manager_app/firebase_options.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

// 1. إنشاء قناة إشعارات للأندرويد
const AndroidNotificationChannel channel = AndroidNotificationChannel(
  'high_importance_channel', // معرف القناة
  'High Importance Notifications', // اسم القناة
  description:
      'This channel is used for important notifications.', // وصف القناة
  importance: Importance.max, // الأهمية القصوى
);

// 2. دالة معالجة الإشعارات في الخلفية
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print("📦 Background FCM message: ${message.messageId}");

  // عرض الإشعار حتى في الخلفية
  if (message.notification != null) {
    await _showNotification(message);
  }
}

// 3. دالة مساعدة لعرض الإشعارات
Future<void> _showNotification(RemoteMessage message) async {
  final notification = message.notification;

  if (notification == null) return;

  await flutterLocalNotificationsPlugin.show(
    notification.hashCode,
    notification.title,
    notification.body,
    NotificationDetails(
      android: AndroidNotificationDetails(
        channel.id,
        channel.name,
        channelDescription: channel.description,
        icon: '@mipmap/ic_launcher',
        importance: Importance.max,
        priority: Priority.high,
      ),
    ),
  );
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await SupabaseConfig.initialize();
  await FirebaseApi.initializeLocalNotifications();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // ✅ 1. سجل UserController قبل كل شيء
  Get.put(UserController());
  Get.put(ReportsRepository());
  Get.put(TasksRepository());
  Get.put(VehiclesRepository());
  Get.put(ReportsController());
  // ✅ 2. سجل AuthService
  final authService = Get.put(AuthService());
  await authService.initialize();

  // ✅ 3. بعد تسجيل المستخدم وتهيئة البيانات، سجل FirebaseApi
  final tokenRepository = TokenRepository(SupabaseConfig.client);
  final firebaseApi = FirebaseApi(tokenRepository);
  Get.put(firebaseApi, permanent: true);

  // ✅ 4. فقط إذا كان المستخدم مسجل دخول، نفذ حفظ التوكن
  if (authService.isAuthenticated.value) {
    await firebaseApi.initNotifications();
  }

  // ✅ 5. أكمل تحميل باقي الإعدادات والتشغيل
  await Connectivity().checkConnectivity();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  final initialRoute =
      authService.isAuthenticated.value
          ? AppRoutes.managerDashboard
          : AppRoutes.login;

  runApp(MyApp(initialRoute: initialRoute));
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  const MyApp({Key? key, required this.initialRoute}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      navigatorKey: Get.key,
      debugShowCheckedModeBanner: false,
      title: 'Manager App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Cairo',
        textTheme: const TextTheme(bodyMedium: TextStyle(fontSize: 16)),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.blue,
        ).copyWith(secondary: AppColors.primary),
      ),
      locale: const Locale('ar', 'SA'),
      defaultTransition: Transition.fadeIn,
      initialRoute: initialRoute,
      getPages: AppRoutes.routes,
    );
  }
}

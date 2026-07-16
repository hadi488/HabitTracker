import 'package:firebase_core/firebase_core.dart';
import 'package:fl_sdp/fl_sdp.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:habittracker/controllers/theme_controller.dart';
import 'package:habittracker/routes/routes.dart';
import 'package:habittracker/screens/auth_screens/signin_screen.dart';
import 'package:habittracker/screens/auth_screens/signup_screen.dart';
import 'package:habittracker/screens/intro_screens/parent_screen.dart';
import 'package:habittracker/screens/navbar_main_screen.dart';
import 'package:habittracker/screens/profile_screens/profile_screen.dart';
import 'package:habittracker/screens/profile_screens/profile_update_screen.dart';
import 'package:habittracker/screens/splash_screen.dart';
import 'package:habittracker/screens/working_screens/analytics_screen.dart';
import 'package:habittracker/screens/working_screens/community_screen.dart';
import 'package:habittracker/screens/working_screens/creating_habit_screen.dart';
import 'package:habittracker/screens/working_screens/dasboard_screen.dart';
import 'package:habittracker/screens/working_screens/habit_progress_screen.dart';
import 'package:habittracker/services/dashboard_controller_db.dart';
import 'package:habittracker/services/notifications.dart';
import 'package:habittracker/services/profile_controller_db_bridge.dart';
import 'package:habittracker/utilities/bindings.dart';
import 'package:habittracker/utilities/theme_settings.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:timezone/data/latest_10y.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import 'firebase_options.dart';

FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // tz.initializeTimeZones();
  // tz.setLocalLocation(tz.getLocation('Asia/Karachi'));
  // await NotificationService.init();
  tz.initializeTimeZones();
  tz.setLocalLocation(tz.getLocation('Asia/Karachi'));

  print("Timezone set: ${tz.local}");
  NotificationService.init();

  await GetStorage.init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Supabase.initialize(
    url: 'https://ktghidrkbasuqlgqjbjz.supabase.co',
    anonKey: 'sb_publishable_yCHV-Sv0HcLTvRyO6yWbgg__Zk45qHh',
  );
  Get.put(ProfileControllerDbBridge());
  Get.put(DashboardControllerDb());
  Get.put(ThemeController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    return GetMaterialApp(
      initialBinding: InitialBinding(),
      navigatorKey: navigatorKey,
      builder: (context, child) {
        SDP.init(context);
        return child!;
      },

      title: 'Habit Tracker',

      theme: ThemeSettings.lightTheme(),
      darkTheme: ThemeSettings.darkTheme(),
      themeMode: themeController.isSystemTheme.value
          ? ThemeMode.system
          : themeController.isDarkMode.value
          ? ThemeMode.dark
          : ThemeMode.light,
      initialRoute: splashRoute,

      getPages: [
        GetPage(name: splashRoute, page: () => SplashScreen()),
        GetPage(name: mainIntroRoute, page: () => IntroScreen()),
        GetPage(name: loginRoute, page: () => SignInScreen()),
        GetPage(name: registerRoute, page: () => CreateAccountScreen()),
        GetPage(name: dashboardRoute, page: () => DashboardScreen()),
        GetPage(name: addHabitRoute, page: () => AddHabitScreen()),
        GetPage(name: navbarMainScreenRoute, page: () => MainScreen()),
        GetPage(name: analyticsRoute, page: () => AnalyticsScreen()),
        GetPage(name: profileRoute, page: () => ProfileScreen()),
        GetPage(name: updateProfileRoute, page: () => EditProfileScreen()),
        GetPage(name: communityRoute, page: () => CommunityScreen()),
        GetPage(name: habitProgressRoute, page: () => HabitProgressScreen()),
      ],

      debugShowCheckedModeBanner: false,
    );
  }
}

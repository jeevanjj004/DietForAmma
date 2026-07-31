import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import 'core/network/dio_client.dart';
import 'core/notifications/notification_service.dart';

import 'services/firebase_initializer.dart';
import 'services/fcm_service.dart';

import 'features/auth/screens/login_screen.dart';
import 'features/schedule/alarm_service.dart';

import 'core/navigation/app_navigator.dart';


Future<void> requestPermissions() async {
  await Permission.notification.request();

  if (await Permission.scheduleExactAlarm.isDenied) {
    await Permission.scheduleExactAlarm.request();
  }

  if (await Permission.ignoreBatteryOptimizations.isDenied) {
    await Permission.ignoreBatteryOptimizations.request();
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase
  await FirebaseInitializer.initialize();

  // Timezone
  tz.initializeTimeZones();

  try {
    final timezone = await FlutterTimezone.getLocalTimezone();

    if (timezone == "Asia/Calcutta") {
      tz.setLocalLocation(
        tz.getLocation("Asia/Kolkata"),
      );
    } else {
      tz.setLocalLocation(
        tz.getLocation(timezone),
      );
    }
  } catch (_) {
    tz.setLocalLocation(
      tz.getLocation("Asia/Kolkata"),
    );
  }

  // Permissions
  await requestPermissions();

  // Initialize network
  await DioClient.initialize();

  // Notifications
  await NotificationService.instance.initialize();

  // Local alarm
  await AlarmService.instance.initialize();

// Firebase Messaging
await FCMService.instance.initialize();

// Register device if already logged in
try {
  await FCMService.instance.registerDevice();
} catch (e) {
  print("FCM registration failed: $e");
}

runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const Color primaryPink = Color(0xffEC407A);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
  navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      title: "AmmaCare",
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryPink,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xffF8F9FD),
        textTheme: GoogleFonts.poppinsTextTheme(),
        appBarTheme: AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          titleTextStyle: GoogleFonts.poppins(
            fontSize: 21,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 5,
          shadowColor: Colors.black12,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryPink,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 55),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            textStyle: GoogleFonts.poppins(
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: primaryPink,
          foregroundColor: Colors.white,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 18,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide(
              color: Colors.grey,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(
              color: primaryPink,
              width: 2,
            ),
          ),
          prefixIconColor: primaryPink,
        ),
        snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          backgroundColor: primaryPink,
          contentTextStyle: GoogleFonts.poppins(
            color: Colors.white,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: primaryPink,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_timezone/flutter_timezone.dart';

import 'features/schedule/alarm_service.dart';
import 'core/network/dio_client.dart';
import 'core/notifications/notification_service.dart';
import 'features/auth/screens/login_screen.dart';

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

  await requestPermissions();

  await DioClient.initialize();

  await NotificationService.instance.initialize();

  await AlarmService.instance.initialize();

  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "DietForAmma",
      home: const LoginScreen(),
    );
  }
}
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

class AlarmService {
  AlarmService._();

  static final AlarmService instance = AlarmService._();

  final FlutterLocalNotificationsPlugin notifications =
      FlutterLocalNotificationsPlugin();

  static const String channelId = "dietforamma_alarm_v2";

  Future<void> initialize() async {
    const android = AndroidInitializationSettings(
      "@mipmap/ic_launcher",
    );

    const settings = InitializationSettings(
      android: android,
    );

    await notifications.initialize(settings);

    final androidPlugin =
        notifications.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    await androidPlugin?.createNotificationChannel(
      const AndroidNotificationChannel(
        channelId,
        "DietForAmma Alarm",
        description: "Pregnancy Reminder",
        importance: Importance.max,
        playSound: true,
        sound: RawResourceAndroidNotificationSound(
          "reminder_alarm",
        ),
      ),
    );
  }

  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime dateTime,
  }) async {
    print("NOW      : ${DateTime.now()}");
    print("SCHEDULE : $dateTime");

    await notifications.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(dateTime, tz.local),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          channelId,
          "DietForAmma Alarm",
          channelDescription: "Pregnancy Reminder",
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
          sound: RawResourceAndroidNotificationSound(
            "reminder_alarm",
          ),
        ),
      ),
      androidScheduleMode:
          AndroidScheduleMode.exactAllowWhileIdle,
    );

    print("Notification Scheduled");
  }
}
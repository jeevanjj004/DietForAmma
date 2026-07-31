import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin notifications =
      FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel sosChannel =
      AndroidNotificationChannel(
    'sos_alarm_channel',
    'Emergency SOS',
    description: 'Emergency SOS Alerts',
    importance: Importance.max,
    playSound: true,
    enableLights: true,
    enableVibration: true,
    sound: RawResourceAndroidNotificationSound(
      'reminder_alarm',
    ),
  );

  Future<void> initialize() async {
    await Permission.notification.request();

    const android = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const settings = InitializationSettings(
      android: android,
    );

    await notifications.initialize(settings);

    await notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(sosChannel);
  }

  Future<void> showNow({
    required String title,
    required String body,
  }) async {
    const android = AndroidNotificationDetails(
      'sos_alarm_channel',
      'Emergency SOS',
      channelDescription: 'Emergency SOS Alerts',
      importance: Importance.max,
      priority: Priority.max,
      playSound: true,
      enableLights: true,
      enableVibration: true,
      sound: RawResourceAndroidNotificationSound(
        'reminder_alarm',
      ),
      fullScreenIntent: true,
      category: AndroidNotificationCategory.alarm,
    );

    const details = NotificationDetails(
      android: android,
    );

    await notifications.show(
      999,
      title,
      body,
      details,
    );
  }
}
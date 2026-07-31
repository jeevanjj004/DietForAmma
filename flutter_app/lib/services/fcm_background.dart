import 'package:firebase_messaging/firebase_messaging.dart';

import '../core/notifications/notification_service.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(
  RemoteMessage message,
) async {
  await NotificationService.instance.initialize();

  await NotificationService.instance.showNow(
    title: message.notification?.title ?? "Emergency SOS",
    body: message.notification?.body ?? "Someone needs help!",
  );
}
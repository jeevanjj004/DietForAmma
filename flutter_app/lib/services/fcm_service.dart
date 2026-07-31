import 'package:firebase_messaging/firebase_messaging.dart';

import '../core/network/dio_client.dart';
import '../core/notifications/notification_service.dart';
import 'fcm_background.dart';
import '../core/navigation/app_navigator.dart';
import '../features/sos/screens/guardian_sos_screen.dart';
import 'package:flutter/material.dart';
class FCMService {
  FCMService._();

  static final FCMService instance = FCMService._();

  Future<void> initialize() async {
  FirebaseMessaging.onBackgroundMessage(
    firebaseMessagingBackgroundHandler,
  );

  // App is open
  FirebaseMessaging.onMessage.listen(
    (RemoteMessage message) async {
      print("========== FCM RECEIVED ==========");
      print(message.data);

      await NotificationService.instance.showNow(
        title: message.data["title"] ?? "Emergency SOS",
        body: message.data["body"] ?? "Someone needs help!",
      );

      if (message.data["type"] == "SOS") {
        navigatorKey.currentState?.push(
          MaterialPageRoute(
            builder: (_) => const GuardianSOSScreen(),
          ),
        );
      }
    },
  );

  // App in background
  FirebaseMessaging.onMessageOpenedApp.listen(
    (RemoteMessage message) {
      if (message.data["type"] == "SOS") {
        navigatorKey.currentState?.push(
          MaterialPageRoute(
            builder: (_) => const GuardianSOSScreen(),
          ),
        );
      }
    },
  );

  // App was terminated
  final initialMessage =
      await FirebaseMessaging.instance.getInitialMessage();

  if (initialMessage != null &&
      initialMessage.data["type"] == "SOS") {
    Future.delayed(
      const Duration(milliseconds: 500),
      () {
        navigatorKey.currentState?.push(
          MaterialPageRoute(
            builder: (_) => const GuardianSOSScreen(),
          ),
        );
      },
    );
  }
}
  Future<void> registerDevice() async {
    final messaging = FirebaseMessaging.instance;

    await messaging.requestPermission();

    final token = await messaging.getToken();

    if (token == null) {
      return;
    }

    await DioClient.refreshToken();

    await DioClient.dio.post(
      "/accounts/fcm-token/",
      data: {
        "fcm_token": token,
      },
    );

    print("FCM Token: $token");
  }
}
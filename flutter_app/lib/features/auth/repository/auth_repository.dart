import 'package:dio/dio.dart';

import '../../../core/network/dio_client.dart';
import '../../../core/storage/secure_storage.dart';
import '../../../services/fcm_service.dart';

class AuthRepository {
  final Dio dio = DioClient.dio;

  Future<bool> login(
    String username,
    String password,
  ) async {
    try {
      final response = await dio.post(
        "/accounts/login/",
        data: {
          "username": username,
          "password": password,
        },
      );

      // Save JWT token
      await SecureStorage.saveToken(
        response.data["access"],
      );

      // Reload Dio with Authorization header
      await DioClient.initialize();

      // Register this device with Firebase and
      // send the FCM token to Django
      await FCMService.instance.registerDevice();

      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<bool> register({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      await dio.post(
        "/accounts/register/",
        data: {
          "username": username,
          "email": email,
          "password": password,
        },
      );

      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }
}
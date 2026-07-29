import 'package:dio/dio.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/storage/secure_storage.dart';

class AuthRepository {
  final Dio dio = DioClient.dio;

  Future<bool> login(String username, String password) async {
    try {
      final response = await dio.post(
        "/accounts/login/",
        data: {
          "username": username,
          "password": password,
        },
      );

      await SecureStorage.saveToken(
        response.data["access"],
      );

      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> register({
    required String username,
    required String password,
    required String email,
  }) async {
    try {
      await dio.post(
        "/accounts/register/",
        data: {
          "username": username,
          "password": password,
          "email": email,
        },
      );

      return true;
    } catch (e) {
      return false;
    }
  }
}
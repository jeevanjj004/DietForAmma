import 'package:dio/dio.dart';
import '../constants/api_constants.dart';
import '../storage/secure_storage.dart';

class ApiClient {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        "Content-Type": "application/json",
      },
    ),
  );

  static Future<void> initialize() async {
    final token = await SecureStorage.getToken();

    if (token != null) {
      dio.options.headers["Authorization"] = "Bearer $token";
    } else {
      dio.options.headers.remove("Authorization");
    }
  }

  Future<Response> get(
    String url, {
    Map<String, dynamic>? queryParameters,
  }) async {
    await initialize();

    return dio.get(
      url,
      queryParameters: queryParameters,
    );
  }

  Future<Response> post(
    String url, {
    dynamic data,
  }) async {
    await initialize();

    return dio.post(
      url,
      data: data,
    );
  }

  Future<Response> put(
    String url, {
    dynamic data,
  }) async {
    await initialize();

    return dio.put(
      url,
      data: data,
    );
  }

  Future<Response> delete(
    String url, {
    dynamic data,
  }) async {
    await initialize();

    return dio.delete(
      url,
      data: data,
    );
  }
}
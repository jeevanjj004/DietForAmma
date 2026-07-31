import 'package:dio/dio.dart';

import '../core/network/dio_client.dart';
import '../core/constants/api_constants.dart';

class SOSService {
  SOSService._();

  static final SOSService instance = SOSService._();

  Future<void> _refresh() async {
    await DioClient.refreshToken();
  }
  Future<void> sendSOS({
    required double latitude,
    required double longitude,
    String message = "Emergency! I need help.",
  }) async {
    await _refresh();

    try {
      print("Sending SOS...");
      print("Latitude: $latitude");
      print("Longitude: $longitude");

      final response = await DioClient.dio.post(
        ApiConstants.sendSOS,
        data: {
          "latitude": latitude,
          "longitude": longitude,
          "message": message,
        },
      );

      print("Status: ${response.statusCode}");
      print("Response: ${response.data}");
    } on DioException catch (e) {
      print("Dio Error");
      print("Status: ${e.response?.statusCode}");
      print("Data: ${e.response?.data}");
      rethrow;
    }
  }
    Future<void> updateLocation({
      required double latitude,
      required double longitude,
    }) async {
      await _refresh();

      await DioClient.dio.post(
        ApiConstants.updateSOS,
        data: {
          "latitude": latitude,
          "longitude": longitude,
        },
      );
    }

  Future<void> cancelSOS() async {
    await _refresh();

    await DioClient.dio.post(
      ApiConstants.cancelSOS,
    );
  }

  Future<Response> activeSOS() async {
    await _refresh();

    return DioClient.dio.get(
      ApiConstants.activeSOS,
    );
  }
}
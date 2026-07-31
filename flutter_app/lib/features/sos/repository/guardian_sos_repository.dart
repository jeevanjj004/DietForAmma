import 'package:dio/dio.dart';

import '../../../core/network/dio_client.dart';
import '../../../core/constants/api_constants.dart';

class GuardianSOSRepository {
  GuardianSOSRepository._();

  static final GuardianSOSRepository instance =
      GuardianSOSRepository._();

  Future<Map<String, dynamic>?> getActiveSOS() async {
    await DioClient.refreshToken();

    try {
      final Response response = await DioClient.dio.get(
        ApiConstants.activeSOS,
      );

      if (response.statusCode == 200) {
        return response.data;
      }

      return null;
    } catch (_) {
      return null;
    }
  }
}
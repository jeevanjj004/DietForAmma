import 'package:dio/dio.dart';

import '../../core/api/api_client.dart';
import '../../core/constants/api_constants.dart';

import 'profile_model.dart';

class ProfileService {
  final ApiClient api = ApiClient();

  /// Get logged in user profile
  Future<ProfileModel> fetchProfile() async {
    final Response response = await api.get(
      "${ApiConstants.profile}",
    );

    return ProfileModel.fromJson(response.data);
  }

  /// Update pregnancy profile
  Future<void> updateProfile(
    Map<String, dynamic> body,
  ) async {
    await api.put(
      "${ApiConstants.baseUrl}/accounts/pregnancy/",
      data: body,
    );
  }
}
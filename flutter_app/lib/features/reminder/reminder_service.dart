import 'package:dio/dio.dart';

import '../../core/api/api_client.dart';
import '../../core/constants/api_constants.dart';
import 'reminder_model.dart';

class ReminderService {
  final ApiClient api = ApiClient();

  Future<List<ReminderModel>> fetchReminders() async {
    final Response response = await api.get(
      "${ApiConstants.baseUrl}/reminders/",
    );

    return (response.data as List)
        .map(
          (e) => ReminderModel.fromJson(e),
        )
        .toList();
  }

  Future<void> markAsRead(int id) async {
    await api.put(
      "${ApiConstants.baseUrl}/reminders/$id/",
      data: {
        "read": true,
      },
    );
  }
}
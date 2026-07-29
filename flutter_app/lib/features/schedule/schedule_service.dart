import 'package:dio/dio.dart';

import '../../core/api/api_client.dart';
import '../../core/constants/api_constants.dart';
import 'schedule_model.dart';

class ScheduleService {
  final ApiClient api = ApiClient();

  Future<List<ScheduleModel>> fetchSchedules() async {
    final Response response = await api.get(
      ApiConstants.schedules,
    );

    return (response.data as List)
        .map((e) => ScheduleModel.fromJson(e))
        .toList();
  }

  Future<void> createSchedule(
    Map<String, dynamic> body,
  ) async {
    await api.post(
      ApiConstants.schedules,
      data: body,
    );
  }

  Future<void> updateSchedule(
    int id,
    Map<String, dynamic> body,
  ) async {
    await api.put(
      "${ApiConstants.schedules}$id/",
      data: body,
    );
  }

  Future<void> deleteSchedule(
    int id,
  ) async {
    await api.delete(
      "${ApiConstants.schedules}$id/",
    );
  }
}
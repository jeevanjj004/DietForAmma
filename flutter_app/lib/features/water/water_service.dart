import 'package:dio/dio.dart';

import '../../core/api/api_client.dart';
import '../../core/constants/api_constants.dart';
import 'water_model.dart';

class WaterService {
  final ApiClient api = ApiClient();

  /// Today's water summary
  Future<WaterTodayModel> fetchToday() async {
    final Response response = await api.get(
      "${ApiConstants.water}today/",
    );

    return WaterTodayModel.fromJson(response.data);
  }

  /// Full history
  Future<List<WaterModel>> fetchHistory() async {
    final Response response = await api.get(
      ApiConstants.water,
    );

    return (response.data as List)
        .map(
          (e) => WaterModel.fromJson(e),
        )
        .toList();
  }

  /// Quick Add
  Future<void> addWater(int amount) async {
    await api.post(
      "${ApiConstants.water}add/",
      data: {
        "amount": amount,
      },
    );
  }

  /// Undo last
  Future<void> undoLast() async {
    await api.post(
      "${ApiConstants.water}undo/",
    );
  }

  /// Custom amount
  Future<void> createWater(int amount) async {
    await api.post(
      ApiConstants.water,
      data: {
        "amount": amount,
      },
    );
  }
}
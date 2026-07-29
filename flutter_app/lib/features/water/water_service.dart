import '../../core/api/api_client.dart';
import '../../core/constants/api_constants.dart';
import 'water_model.dart';

class WaterService {
  Future<WaterModel> getToday() async {
    final response =
        await ApiClient().get("${ApiConstants.water}today/");

    return WaterModel.fromJson(response.data);
  }

  Future<void> addWater(int amount) async {
    await ApiClient().post(
  "${ApiConstants.water}add/",
  data: {
    "amount_ml": amount,
  },
);
  }

  Future<void> undo() async {
    await ApiClient().delete(
      "${ApiConstants.water}undo/",
    );
  }
}
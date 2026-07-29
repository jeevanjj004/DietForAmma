import '../../core/api/api_client.dart';
import '../../core/constants/api_constants.dart';
import 'dashboard_model.dart';

class DashboardService {
  Future<DashboardModel> fetchDashboard() async {
    final response = await ApiClient().get(
      ApiConstants.dashboard,
    );

    return DashboardModel.fromJson(response.data);
  }
}
class ApiConstants {
  static const String baseUrl = "http://10.95.182.58:8000/api";

  // Authentication
  static const String login = "$baseUrl/accounts/login/";
  static const String register = "$baseUrl/accounts/register/";
  static const String profile = "$baseUrl/accounts/profile/";

  // Dashboard
  static const String dashboard = "$baseUrl/dashboard/";

  // Planner
  static const String schedules = "$baseUrl/schedules/";
  static const String reminders = "$baseUrl/reminders/";
  static const String meals = "$baseUrl/meals/";
  static const String health = "$baseUrl/health/";
  static const String water = "$baseUrl/water/";
}
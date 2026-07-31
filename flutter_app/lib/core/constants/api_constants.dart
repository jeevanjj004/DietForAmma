class ApiConstants {
  static const String baseUrl = "http://192.168.1.9:8000/api";

  // Authentication
  static const String login = "$baseUrl/accounts/login/";
  static const String register = "$baseUrl/accounts/register/";
  static const String profile = "$baseUrl/accounts/profile/";
  static const String pregnancy = "$baseUrl/accounts/pregnancy/";

  // Dashboard
  static const String dashboard = "$baseUrl/dashboard/";

  // Planner
  static const String schedules = "$baseUrl/schedules/";
  static const String reminders = "$baseUrl/reminders/";
  static const String meals = "$baseUrl/meals/";
  static const String health = "$baseUrl/health/";
  static const String water = "$baseUrl/water/";

  // ==========================
  // SOS
  // ==========================
  static const String guardians = "$baseUrl/accounts/guardians/";
  static const String sendSOS = "$baseUrl/accounts/sos/";
  static const String activeSOS = "$baseUrl/accounts/sos/active/";
  static const String updateSOS = "$baseUrl/accounts/sos/location/";
  static const String cancelSOS = "$baseUrl/accounts/sos/cancel/";
}
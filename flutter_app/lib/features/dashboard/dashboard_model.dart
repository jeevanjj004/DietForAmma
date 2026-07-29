class DashboardModel {
  final Map<String, dynamic> user;
  final Map<String, dynamic>? pregnancyProfile;
  final List<dynamic> todaySchedule;
  final List<dynamic> medicines;
  final List<dynamic> appointments;
  final List<dynamic> checkups;

  DashboardModel({
    required this.user,
    required this.pregnancyProfile,
    required this.todaySchedule,
    required this.medicines,
    required this.appointments,
    required this.checkups,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      user: json["user"],
      pregnancyProfile: json["pregnancy_profile"],
      todaySchedule: json["today_schedule"],
      medicines: json["pending_medicines"],
      appointments: json["upcoming_appointments"],
      checkups: json["upcoming_checkups"],
    );
  }
}
class WaterModel {
  final int id;
  final int amount;
  final String intakeTime;
  final String intakeDate;

  WaterModel({
    required this.id,
    required this.amount,
    required this.intakeTime,
    required this.intakeDate,
  });

  factory WaterModel.fromJson(Map<String, dynamic> json) {
    return WaterModel(
      id: json["id"],
      amount: json["amount"],
      intakeTime: json["intake_time"],
      intakeDate: json["intake_date"],
    );
  }
}

class WaterTodayModel {
  final int goal;
  final int total;
  final int remaining;
  final int percentage;
  final List<WaterModel> history;

  WaterTodayModel({
    required this.goal,
    required this.total,
    required this.remaining,
    required this.percentage,
    required this.history,
  });

  factory WaterTodayModel.fromJson(Map<String, dynamic> json) {
    return WaterTodayModel(
      goal: json["goal"],
      total: json["total"],
      remaining: json["remaining"],
      percentage: json["percentage"],
      history: (json["history"] as List)
          .map((e) => WaterModel.fromJson(e))
          .toList(),
    );
  }
}
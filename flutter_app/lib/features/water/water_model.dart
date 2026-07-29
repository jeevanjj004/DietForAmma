class WaterModel {
  final int todayMl;
  final int goalMl;
  final int percentage;
  final int count;

  WaterModel({
    required this.todayMl,
    required this.goalMl,
    required this.percentage,
    required this.count,
  });

  factory WaterModel.fromJson(Map<String, dynamic> json) {
    return WaterModel(
      todayMl: json["today_ml"],
      goalMl: json["goal_ml"],
      percentage: json["percentage"],
      count: json["count"],
    );
  }
}
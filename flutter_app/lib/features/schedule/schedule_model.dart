class ScheduleModel {
  final int id;
  final String title;
  final String category;
  final String description;
  final String scheduleDate;
  final String scheduleTime;
  final String repeat;
  final bool completed;

  ScheduleModel({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.scheduleDate,
    required this.scheduleTime,
    required this.repeat,
    required this.completed,
  });

  factory ScheduleModel.fromJson(Map<String, dynamic> json) {
    return ScheduleModel(
      id: int.parse(json["id"].toString()),
      title: json["title"] ?? "",
      category: json["category"] ?? "",
      description: json["description"] ?? "",
      scheduleDate: json["schedule_date"] ?? "",
      scheduleTime: json["schedule_time"] ?? "",
      repeat: json["repeat"] ?? "ONCE",
      completed: json["completed"] ?? false,
    );
  }
}
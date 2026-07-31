class ReminderModel {
  final int id;
  final String title;
  final String category;
  final String reminderTime;
  final bool sent;
  final bool read;

  ReminderModel({
    required this.id,
    required this.title,
    required this.category,
    required this.reminderTime,
    required this.sent,
    required this.read,
  });

  factory ReminderModel.fromJson(Map<String, dynamic> json) {
    return ReminderModel(
      id: json["id"],
      title: json["title"],
      category: json["category"],
      reminderTime: json["reminder_time"],
      sent: json["sent"],
      read: json["read"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "category": category,
      "reminder_time": reminderTime,
      "sent": sent,
      "read": read,
    };
  }
}
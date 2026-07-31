import 'package:flutter/material.dart';

import 'reminder_model.dart';
import 'reminder_service.dart';

class ReminderScreen extends StatefulWidget {
  const ReminderScreen({super.key});

  @override
  State<ReminderScreen> createState() => _ReminderScreenState();
}

class _ReminderScreenState extends State<ReminderScreen> {
  late Future<List<ReminderModel>> reminders;

  @override
  void initState() {
    super.initState();
    reminders = ReminderService().fetchReminders();
  }

  IconData getIcon(String category) {
    switch (category) {
      case "MEDICINE":
        return Icons.medication;
      case "FOOD":
        return Icons.restaurant;
      case "WATER":
        return Icons.water_drop;
      case "EXERCISE":
        return Icons.fitness_center;
      case "CHECKUP":
        return Icons.favorite;
      default:
        return Icons.notifications;
    }
  }

  Color getColor(String category) {
    switch (category) {
      case "MEDICINE":
        return Colors.red;
      case "FOOD":
        return Colors.orange;
      case "WATER":
        return Colors.blue;
      case "EXERCISE":
        return Colors.green;
      case "CHECKUP":
        return Colors.pink;
      default:
        return Colors.grey;
    }
  }

  Future<void> markRead(ReminderModel reminder) async {
    await ReminderService().markAsRead(reminder.id);

    setState(() {
      reminders = ReminderService().fetchReminders();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reminders"),
      ),
      body: FutureBuilder<List<ReminderModel>>(
        future: reminders,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(snapshot.error.toString()),
            );
          }

          final list = snapshot.data!;

          if (list.isEmpty) {
            return const Center(
              child: Text(
                "No reminders",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: list.length,
            itemBuilder: (context, index) {
              final reminder = list[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor:
                        getColor(reminder.category).withOpacity(.15),
                    child: Icon(
                      getIcon(reminder.category),
                      color: getColor(reminder.category),
                    ),
                  ),
                  title: Text(reminder.title),
                  subtitle: Text(reminder.reminderTime),
                  trailing: reminder.read
                      ? const Icon(
                          Icons.check_circle,
                          color: Colors.green,
                        )
                      : ElevatedButton(
                          onPressed: () => markRead(reminder),
                          child: const Text("Mark Read"),
                        ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'alarm_service.dart';
import 'schedule_service.dart';

class AddScheduleScreen extends StatefulWidget {
  const AddScheduleScreen({super.key});

  @override
  State<AddScheduleScreen> createState() => _AddScheduleScreenState();
}

class _AddScheduleScreenState extends State<AddScheduleScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();

  String category = "MEDICINE";
  String repeat = "ONCE";

  bool loading = false;

  Future<void> save() async {
    setState(() {
      loading = true;
    });

    final body = {
      "title": titleController.text,
      "description": descriptionController.text,
      "category": category,
      "schedule_date":
          "${selectedDate.year.toString().padLeft(4, '0')}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}",
      "schedule_time":
          "${selectedTime.hour.toString().padLeft(2, '0')}:${selectedTime.minute.toString().padLeft(2, '0')}:00",
      "repeat": repeat,
    };

    try {
      await ScheduleService().createSchedule(body);
      final alarmDate = DateTime(
  selectedDate.year,
  selectedDate.month,
  selectedDate.day,
  selectedTime.hour,
  selectedTime.minute,
);

await AlarmService.instance.scheduleNotification(
  id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
  title: titleController.text,
  body: descriptionController.text,
  dateTime: alarmDate,
);
      if (!mounted) return;

      Navigator.pop(context);
    } catch (e) {
      setState(() {
        loading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Schedule"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: titleController,
            decoration: const InputDecoration(
              labelText: "Title",
            ),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: descriptionController,
            decoration: const InputDecoration(
              labelText: "Description",
            ),
            maxLines: 3,
          ),
          const SizedBox(height: 15),
          DropdownButtonFormField<String>(
            value: category,
            decoration: const InputDecoration(
              labelText: "Category",
            ),
            items: const [
              DropdownMenuItem(
                value: "MEDICINE",
                child: Text("Medicine"),
              ),
              DropdownMenuItem(
                value: "FOOD",
                child: Text("Food"),
              ),
              DropdownMenuItem(
                value: "WATER",
                child: Text("Water"),
              ),
              DropdownMenuItem(
                value: "EXERCISE",
                child: Text("Exercise"),
              ),
              DropdownMenuItem(
                value: "CHECKUP",
                child: Text("Checkup"),
              ),
            ],
            onChanged: (value) {
              setState(() {
                category = value!;
              });
            },
          ),
          const SizedBox(height: 15),
          ListTile(
            title: Text(
              "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
            ),
            trailing: const Icon(Icons.calendar_month),
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                firstDate: DateTime.now(),
                lastDate: DateTime(2035),
                initialDate: selectedDate,
              );

              if (picked != null) {
                setState(() {
                  selectedDate = picked;
                });
              }
            },
          ),
          ListTile(
            title: Text(
              selectedTime.format(context),
            ),
            trailing: const Icon(Icons.access_time),
            onTap: () async {
              final picked = await showTimePicker(
                context: context,
                initialTime: selectedTime,
              );

              if (picked != null) {
                setState(() {
                  selectedTime = picked;
                });
              }
            },
          ),
          const SizedBox(height: 15),
          DropdownButtonFormField<String>(
            value: repeat,
            decoration: const InputDecoration(
              labelText: "Repeat",
            ),
            items: const [
              DropdownMenuItem(
                value: "ONCE",
                child: Text("Once"),
              ),
              DropdownMenuItem(
                value: "DAILY",
                child: Text("Daily"),
              ),
              DropdownMenuItem(
                value: "WEEKLY",
                child: Text("Weekly"),
              ),
              DropdownMenuItem(
                value: "MONTHLY",
                child: Text("Monthly"),
              ),
            ],
            onChanged: (value) {
              setState(() {
                repeat = value!;
              });
            },
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: loading ? null : save,
            child: loading
                ? const CircularProgressIndicator()
                : const Text("Save Schedule"),
          ),
        ],
      ),
    );
  }
}
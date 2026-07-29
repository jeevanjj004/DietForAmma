import 'package:flutter/material.dart';

import 'schedule_service.dart';
import 'schedule_model.dart';
import 'add_schedule_screen.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  late Future<List<ScheduleModel>> schedules;

  @override
  void initState() {
    super.initState();
    loadSchedules();
  }

  void loadSchedules() {
    schedules = ScheduleService().fetchSchedules();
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
        return Icons.event;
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("Today's Schedule"),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddScheduleScreen(),
            ),
          );

          setState(() {
            loadSchedules();
          });
        },
        icon: const Icon(Icons.add),
        label: const Text("Add"),
      ),

      body: FutureBuilder<List<ScheduleModel>>(
        future: schedules,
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
                "No schedules added",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(15),
            itemCount: list.length,
            itemBuilder: (context, index) {

              final schedule = list[index];

              return Container(
                margin: const EdgeInsets.only(bottom: 15),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      blurRadius: 8,
                      color: Colors.black12,
                    )
                  ],
                ),

                child: ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

                  leading: CircleAvatar(
                    radius: 28,
                    backgroundColor:
                        getColor(schedule.category).withOpacity(.15),
                    child: Icon(
                      getIcon(schedule.category),
                      color: getColor(schedule.category),
                    ),
                  ),

                  title: Text(
                    schedule.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const SizedBox(height: 6),

                      Text(schedule.category),

                      Text(schedule.scheduleDate),

                      Text(schedule.scheduleTime),
                    ],
                  ),

                  trailing: schedule.completed
                      ? const Icon(
                          Icons.check_circle,
                          color: Colors.green,
                          size: 30,
                        )
                      : const Icon(
                          Icons.radio_button_unchecked,
                          color: Colors.grey,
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
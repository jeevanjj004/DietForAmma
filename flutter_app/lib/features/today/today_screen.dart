import 'package:flutter/material.dart';

class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F8FC),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          "Today's Planner",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [

          _sectionTitle("Pending"),

          _taskCard(
            "Iron Tablet",
            "09:00 AM",
            Icons.medication,
            Colors.red,
          ),

          _taskCard(
            "Drink Water",
            "10:00 AM",
            Icons.water_drop,
            Colors.blue,
          ),

          const SizedBox(height: 25),

          _sectionTitle("Upcoming"),

          _taskCard(
            "Morning Walk",
            "05:00 PM",
            Icons.directions_walk,
            Colors.green,
          ),

          _taskCard(
            "Eat Fruits",
            "07:00 PM",
            Icons.apple,
            Colors.orange,
          ),

          const SizedBox(height: 25),

          _sectionTitle("Completed"),

          _completedCard(
            "Calcium Tablet",
            "08:00 AM",
          ),

          _completedCard(
            "Breakfast",
            "08:30 AM",
          ),

          const SizedBox(height: 25),

          _sectionTitle("Missed"),

          _missedCard(
            "Vitamin D",
            "06:00 AM",
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _taskCard(
      String title,
      String time,
      IconData icon,
      Color color,
      ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(.15),
          child: Icon(icon, color: color),
        ),
        title: Text(title),
        subtitle: Text(time),
        trailing: ElevatedButton(
          onPressed: () {},
          child: const Text("Done"),
        ),
      ),
    );
  }

  Widget _completedCard(
      String title,
      String time,
      ) {
    return Card(
      color: Colors.green.shade50,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(
          Icons.check_circle,
          color: Colors.green,
        ),
        title: Text(title),
        subtitle: Text(time),
      ),
    );
  }

  Widget _missedCard(
      String title,
      String time,
      ) {
    return Card(
      color: Colors.red.shade50,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(
          Icons.cancel,
          color: Colors.red,
        ),
        title: Text(title),
        subtitle: Text(time),
      ),
    );
  }
}
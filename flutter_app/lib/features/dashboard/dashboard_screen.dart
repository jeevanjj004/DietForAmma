import 'package:flutter/material.dart';

import '../schedule/schedule_screen.dart';
import 'dashboard_model.dart';
import 'dashboard_service.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late Future<DashboardModel> dashboard;

  @override
  void initState() {
    super.initState();
    dashboard = DashboardService().fetchDashboard();
  }

  Future<void> refreshDashboard() async {
    setState(() {
      dashboard = DashboardService().fetchDashboard();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("DietForAmma"),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: refreshDashboard,
        child: FutureBuilder<DashboardModel>(
          future: dashboard,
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

            final data = snapshot.data!;

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  "Welcome ${data.user["username"]}",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                Card(
                  child: ListTile(
                    leading: const Icon(Icons.pregnant_woman),
                    title: const Text("Pregnancy Week"),
                    subtitle: Text(
                      "${data.pregnancyProfile?["pregnancy_week"] ?? "-"}",
                    ),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading: const Icon(Icons.today),
                    title: const Text("Today's Schedule"),
                    trailing: Text(
                      data.todaySchedule.length.toString(),
                    ),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading: const Icon(Icons.medication),
                    title: const Text("Medicines"),
                    trailing: Text(
                      data.medicines.length.toString(),
                    ),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading: const Icon(Icons.local_hospital),
                    title: const Text("Appointments"),
                    trailing: Text(
                      data.appointments.length.toString(),
                    ),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading: const Icon(Icons.favorite),
                    title: const Text("Checkups"),
                    trailing: Text(
                      data.checkups.length.toString(),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                ElevatedButton.icon(
                  icon: const Icon(Icons.schedule),
                  label: const Text("Manage Schedule"),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ScheduleScreen(),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
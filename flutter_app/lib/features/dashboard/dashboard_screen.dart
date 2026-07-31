import 'package:flutter/material.dart';
import '../profile/profile_screen.dart';
import '../schedule/schedule_screen.dart';
import '../reminder/reminder_screen.dart';
import '../water/water_widget.dart';
import '../auth/screens/login_screen.dart';
import '../../core/storage/secure_storage.dart';
import '../../core/network/dio_client.dart';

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
    refreshDashboard();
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
  elevation: 0,
  backgroundColor: Colors.transparent,
  automaticallyImplyLeading: false,
  actions: [
    IconButton(
      icon: const Icon(
        Icons.logout,
        color: Colors.red,
      ),
      onPressed: _logout,
    ),
  ],
),
      backgroundColor: const Color(0xffF7F8FC),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        elevation: 8,
        icon: const Icon(Icons.add),
        label: const Text("Quick Add"),
        onPressed: () {
          _showQuickActions(context);
        },
      ),

      body: FutureBuilder<DashboardModel>(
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
          final pregnancy = data.pregnancyProfile ?? {};

          return RefreshIndicator(
            onRefresh: refreshDashboard,
            child: ListView(
              children: [

                _header(context, data),

                const SizedBox(height: 20),

                _pregnancyCard(pregnancy),

                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: const Text(
                    "Quick Actions",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                _grid(context),

                const SizedBox(height: 90), // Space for FAB
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _header(BuildContext context, DashboardModel data) {
    final profile = data.pregnancyProfile ?? {};

    final week = profile["pregnancy_week"] ?? 0;
    final day = profile["pregnancy_day"] ?? 0;
    final progress =
        (profile["pregnancy_progress"] ?? 0).toDouble();

    final hour = DateTime.now().hour;
    String greeting;
    if (hour < 12) {
      greeting = "Good Morning ☀️";
    } else if (hour < 17) {
      greeting = "Good Afternoon 🌸";
    } else {
      greeting = "Good Evening 🌙";
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 55, 20, 30),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xffF857A6),
            Color(0xffFF5858),
          ],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(35),
          bottomRight: Radius.circular(35),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [

              const CircleAvatar(
                radius: 28,
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.pregnant_woman,
                  color: Colors.pink,
                  size: 32,
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    Text(
                      greeting,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),

                    Text(
                      data.user["username"],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProfileScreen(),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.person,
                  color: Colors.white,
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          Text(
            "Week $week • Day $day",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: LinearProgressIndicator(
              minHeight: 10,
              value: progress / 100,
              backgroundColor: Colors.white24,
              valueColor:
                  const AlwaysStoppedAnimation(
                Colors.white,
              ),
            ),
          ),

          const SizedBox(height: 10),

          Text(
            "${progress.toStringAsFixed(0)}% Pregnancy Completed",
            style: const TextStyle(
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _pregnancyCard(Map<String, dynamic> profile) {
    final week = profile["pregnancy_week"] ?? 1;
    final day = profile["pregnancy_day"] ?? 1;

    final progress = week / 40;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18),
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: const LinearGradient(
          colors: [
            Color(0xffFF9A9E),
            Color(0xffFAD0C4),
          ],
        ),
      ),

      child: Row(
        children: [

          SizedBox(
            width: 95,
            height: 95,

            child: Stack(
              alignment: Alignment.center,

              children: [

                CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 8,
                  backgroundColor: Colors.white30,
                  color: Colors.white,
                ),

                Text(
                  "$week W",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 25),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                const Text(
                  "Pregnancy Progress",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "Week $week  •  Day $day",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "Due Date\n${profile["due_date"] ?? "-"}",
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _grid(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: 18),
      child: GridView.count(
        shrinkWrap: true,
        physics:
            const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        childAspectRatio: 1.2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        children: [

          _gridItem(
            Icons.schedule,
            "Schedule",
            Colors.blue,
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const ScheduleScreen(),
                ),
              );
            },
          ),

          _gridItem(
            Icons.notifications,
            "Reminders",
            Colors.red,
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const ReminderScreen(),
                ),
              );
            },
          ),

          _gridItem(
            Icons.water_drop,
            "Water",
            Colors.cyan,
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const WaterWidget(),
                ),
              );
            },
          ),

          // Profile card removed to avoid duplication with header and bottom nav

        ],
      ),
    );
  }

  Widget _gridItem(
    IconData icon,
    String title,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: color.withOpacity(.1),
          borderRadius:
              BorderRadius.circular(22),
        ),
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [

            Icon(
              icon,
              size: 42,
              color: color,
            ),

            const SizedBox(height: 10),

            Text(title),

          ],
        ),
      ),
    );
  }
void _showQuickActions(BuildContext context) {
  showModalBottomSheet(
    context: context,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(25),
      ),
    ),
    builder: (_) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              const Text(
                "Quick Actions",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              _quickTile(
                context,
                Icons.schedule,
                Colors.blue,
                "Add Schedule",
                () async {
                  Navigator.pop(context);

                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ScheduleScreen(),
                    ),
                  );

                  refreshDashboard();
                },
              ),

              _quickTile(
                context,
                Icons.water_drop,
                Colors.cyan,
                "Track Water",
                () async {
                  Navigator.pop(context);

                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const WaterWidget(),
                    ),
                  );

                  refreshDashboard();
                },
              ),

              _quickTile(
                context,
                Icons.notifications_active,
                Colors.red,
                "View Reminders",
                () async {
                  Navigator.pop(context);

                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ReminderScreen(),
                    ),
                  );

                  refreshDashboard();
                },
              ),

              _quickTile(
                context,
                Icons.person,
                Colors.purple,
                "Profile",
                () async {
                  Navigator.pop(context);

                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProfileScreen(),
                    ),
                  );

                  refreshDashboard();
                },
              ),

            ],
          ),
        ),
      );
    },
  );
}
Widget _quickTile(
  BuildContext context,
  IconData icon,
  Color color,
  String title,
  VoidCallback onTap,
) {
  return Card(
    margin: const EdgeInsets.only(bottom: 12),
    elevation: 2,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
    ),
    child: ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(.15),
        child: Icon(icon, color: color),
      ),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    ),
  );
}
Future<void> _logout() async {
  final confirm = await showDialog<bool>(
    context: context,
    builder: (_) => AlertDialog(
      title: const Text("Logout"),
      content: const Text(
        "Are you sure you want to logout?",
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
          ),
          onPressed: () => Navigator.pop(context, true),
          child: const Text("Logout"),
        ),
      ],
    ),
  );

  if (confirm != true) return;

  await SecureStorage.logout();
  await DioClient.refreshToken();

  if (!mounted) return;

  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(
      builder: (_) => const LoginScreen(),
    ),
    (route) => false,
  );
}
}
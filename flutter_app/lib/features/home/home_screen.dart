import 'package:flutter/material.dart';

import '../dashboard/dashboard_screen.dart';
import '../profile/profile_screen.dart';
import '../reminder/reminder_screen.dart';
import '../water/water_widget.dart';
import '../today/today_screen.dart';

import '../sos/sos_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final pages = const [
 DashboardScreen(),
 TodayScreen(),
 WaterWidget(),
 ReminderScreen(),
 SOSScreen(),
 ProfileScreen(),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),

      bottomNavigationBar: NavigationBar(
        height: 70,
        selectedIndex: currentIndex,
        backgroundColor: Colors.white,

        onDestinationSelected: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        destinations: const [
  NavigationDestination(
    icon: Icon(Icons.home_outlined),
    selectedIcon: Icon(Icons.home),
    label: "Home",
  ),

  NavigationDestination(
    icon: Icon(Icons.today_outlined),
    selectedIcon: Icon(Icons.today),
    label: "Today",
  ),

  NavigationDestination(
    icon: Icon(Icons.water_drop_outlined),
    selectedIcon: Icon(Icons.water_drop),
    label: "Water",
  ),

  NavigationDestination(
    icon: Icon(Icons.notifications_outlined),
    selectedIcon: Icon(Icons.notifications),
    label: "Reminder",
  ),

  NavigationDestination(
    icon: Icon(Icons.sos_outlined),
    selectedIcon: Icon(Icons.sos),
    label: "SOS",
  ),

  NavigationDestination(
    icon: Icon(Icons.person_outline),
    selectedIcon: Icon(Icons.person),
    label: "Profile",
  ),
],
      ),
    );
  }
}

/// Placeholder.
/// We'll replace this with a complete Today page next.

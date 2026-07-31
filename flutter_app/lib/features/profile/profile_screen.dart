import 'package:flutter/material.dart';

import 'profile_model.dart';
import 'profile_service.dart';
import 'edit_profile_screen.dart';

import '../../core/storage/secure_storage.dart';
import '../auth/screens/login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late Future<ProfileModel> profile;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  void loadProfile() {
    profile = ProfileService().fetchProfile();
  }

  Future<void> logout() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Logout"),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    await SecureStorage.logout();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
      (route) => false,
    );
  }

  Widget infoTile(
    IconData icon,
    String title,
    String value, {
    Color color = Colors.pink,
  }) {
    return Card(
      elevation: 2,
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
        subtitle: Text(value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("Mother Profile"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Logout",
            onPressed: logout,
          ),
        ],
      ),

      body: FutureBuilder<ProfileModel>(
        future: profile,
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

          final user = snapshot.data!;
          final p = user.pregnancy;

          return RefreshIndicator(
            onRefresh: () async {
              setState(loadProfile);
            },
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Center(
                  child: CircleAvatar(
                    radius: 55,
                    backgroundColor: Colors.pink.shade100,
                    child: const Icon(
                      Icons.pregnant_woman,
                      size: 60,
                      color: Colors.pink,
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                Center(
                  child: Text(
                    user.username,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Center(
                  child: Text(
                    user.email,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ),

                const SizedBox(height: 25),

                Card(
                  color: Colors.pink.shade50,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Text(
                          "Pregnancy Progress",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        SizedBox(
                          height: 120,
                          width: 120,
                          child: CircularProgressIndicator(
                            strokeWidth: 10,
                            value: p.pregnancyProgress / 100,
                          ),
                        ),

                        const SizedBox(height: 20),

                        Text(
                          "Week ${p.pregnancyWeek} • Day ${p.pregnancyDay}",
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          p.trimester,
                          style: const TextStyle(color: Colors.grey),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "${p.pregnancyProgress}% Completed",
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                infoTile(Icons.cake, "Age", "${p.age} Years"),
                infoTile(Icons.height, "Height", "${p.height} cm"),
                infoTile(Icons.monitor_weight, "Weight", "${p.weight} kg"),
                infoTile(Icons.bloodtype, "Blood Group", p.bloodGroup),
                infoTile(Icons.calendar_today, "Due Date", p.dueDate),

                infoTile(
                  Icons.local_hospital,
                  "Doctor",
                  p.doctorName,
                  color: Colors.blue,
                ),

                infoTile(
                  Icons.location_city,
                  "Hospital",
                  p.hospitalName,
                  color: Colors.blue,
                ),

                infoTile(
                  Icons.phone,
                  "Emergency Contact",
                  "${p.emergencyContactName}\n${p.emergencyContact}",
                  color: Colors.red,
                ),

                infoTile(
                  Icons.warning_amber,
                  "Allergies",
                  p.allergies.isEmpty ? "None" : p.allergies,
                  color: Colors.orange,
                ),

                const SizedBox(height: 25),

                SizedBox(
                  height: 55,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.edit),
                    label: const Text(
                      "Edit Profile",
                      style: TextStyle(fontSize: 18),
                    ),
                    onPressed: () async {
                      final updated = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const EditProfileScreen(),
                        ),
                      );

                      if (updated == true) {
                        setState(loadProfile);
                      }
                    },
                  ),
                ),

                const SizedBox(height: 15),

                SizedBox(
                  height: 55,
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.logout),
                    label: const Text(
                      "Logout",
                      style: TextStyle(fontSize: 18),
                    ),
                    onPressed: logout,
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          );
        },
      ),
    );
  }
}
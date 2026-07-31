import 'package:flutter/material.dart';

import 'profile_model.dart';
import 'profile_service.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() =>
      _EditProfileScreenState();
}

class _EditProfileScreenState
    extends State<EditProfileScreen> {
  final service = ProfileService();

  final age = TextEditingController();
  final height = TextEditingController();
  final weight = TextEditingController();
  final blood = TextEditingController();
  final address = TextEditingController();

  final pregnancyDay = TextEditingController();

  final doctor = TextEditingController();
  final hospital = TextEditingController();

  final emergencyName = TextEditingController();
  final emergencyPhone = TextEditingController();

  final allergies = TextEditingController();
  final notes = TextEditingController();

  bool highRisk = false;

  bool loading = true;
  bool saving = false;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    ProfileModel profile =
        await service.fetchProfile();

    final p = profile.pregnancy;

    age.text = p.age.toString();
    height.text = p.height.toString();
    weight.text = p.weight.toString();

    blood.text = p.bloodGroup;
    address.text = p.address;

    pregnancyDay.text =
        p.currentPregnancyDay.toString();

    doctor.text = p.doctorName;
    hospital.text = p.hospitalName;

    emergencyName.text =
        p.emergencyContactName;

    emergencyPhone.text =
        p.emergencyContact;

    allergies.text = p.allergies;
    notes.text = p.notes;

    highRisk = p.highRisk;

    setState(() {
      loading = false;
    });
  }

  InputDecoration decoration(
      String title,
      IconData icon,
      ) {
    return InputDecoration(
      labelText: title,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(15),
      ),
    );
  }

  Future<void> saveProfile() async {
    setState(() {
      saving = true;
    });

    await service.updateProfile({
      "age": int.parse(age.text),
      "height":
      double.parse(height.text),
      "weight":
      double.parse(weight.text),

      "blood_group": blood.text,
      "address": address.text,

      "current_pregnancy_day":
      int.parse(pregnancyDay.text),

      "doctor_name": doctor.text,
      "hospital_name": hospital.text,

      "emergency_contact_name":
      emergencyName.text,

      "emergency_contact":
      emergencyPhone.text,

      "allergies": allergies.text,

      "notes": notes.text,

      "high_risk": highRisk,
    });

    setState(() {
      saving = false;
    });

    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content:
        Text("Profile Updated"),
      ),
    );

Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {

    if (loading) {
      return const Scaffold(
        body: Center(
          child:
          CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Edit Profile",
        ),
      ),

      body: ListView(
        padding:
        const EdgeInsets.all(20),
        children: [

          TextField(
            controller: age,
            keyboardType:
            TextInputType.number,
            decoration: decoration(
              "Age",
              Icons.cake,
            ),
          ),

          const SizedBox(height: 15),

          TextField(
            controller: height,
            keyboardType:
            TextInputType.number,
            decoration: decoration(
              "Height (cm)",
              Icons.height,
            ),
          ),

          const SizedBox(height: 15),

          TextField(
            controller: weight,
            keyboardType:
            TextInputType.number,
            decoration: decoration(
              "Weight (kg)",
              Icons.monitor_weight,
            ),
          ),

          const SizedBox(height: 15),

          TextField(
            controller: blood,
            decoration: decoration(
              "Blood Group",
              Icons.bloodtype,
            ),
          ),

          const SizedBox(height: 15),

          TextField(
            controller: address,
            decoration: decoration(
              "Address",
              Icons.home,
            ),
          ),

          const SizedBox(height: 15),

          TextField(
            controller:
            pregnancyDay,
            keyboardType:
            TextInputType.number,
            decoration: decoration(
              "Current Pregnancy Day",
              Icons.pregnant_woman,
            ),
          ),

          const SizedBox(height: 15),

          TextField(
            controller: doctor,
            decoration: decoration(
              "Doctor Name",
              Icons.local_hospital,
            ),
          ),

          const SizedBox(height: 15),

          TextField(
            controller: hospital,
            decoration: decoration(
              "Hospital",
              Icons.apartment,
            ),
          ),

          const SizedBox(height: 15),

          TextField(
            controller:
            emergencyName,
            decoration: decoration(
              "Emergency Contact Name",
              Icons.person,
            ),
          ),

          const SizedBox(height: 15),

          TextField(
            controller:
            emergencyPhone,
            keyboardType:
            TextInputType.phone,
            decoration: decoration(
              "Emergency Contact",
              Icons.phone,
            ),
          ),

          const SizedBox(height: 15),

          TextField(
            controller:
            allergies,
            maxLines: 2,
            decoration: decoration(
              "Allergies",
              Icons.warning,
            ),
          ),

          const SizedBox(height: 15),

          TextField(
            controller: notes,
            maxLines: 3,
            decoration: decoration(
              "Notes",
              Icons.notes,
            ),
          ),

          const SizedBox(height: 15),

          SwitchListTile(
            title:
            const Text("High Risk Pregnancy"),
            value: highRisk,
            onChanged: (v) {
              setState(() {
                highRisk = v;
              });
            },
          ),

          const SizedBox(height: 25),

          SizedBox(
            height: 55,
            child: ElevatedButton.icon(
              icon: saving
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child:
                          CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.save),
              label: const Text(
                "Save Profile",
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
              onPressed:
                  saving ? null : saveProfile,
            ),
          ),

          const SizedBox(height: 30),

        ],
      ),
    );
  }
}
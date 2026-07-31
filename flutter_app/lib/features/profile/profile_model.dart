class ProfileModel {
  final int id;
  final String username;
  final String email;
  final String phone;
  final String userType;

  final PregnancyProfile pregnancy;

  ProfileModel({
    required this.id,
    required this.username,
    required this.email,
    required this.phone,
    required this.userType,
    required this.pregnancy,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json["id"],
      username: json["username"] ?? "",
      email: json["email"] ?? "",
      phone: json["phone"] ?? "",
      userType: json["user_type"] ?? "",
      pregnancy: PregnancyProfile.fromJson(
        json["pregnancy_profile"] ?? {},
      ),
    );
  }
}

class PregnancyProfile {
  final int age;
  final double height;
  final double weight;

  final String bloodGroup;
  final String address;

  final int currentPregnancyDay;

  final String doctorName;
  final String hospitalName;

  final String emergencyContactName;
  final String emergencyContact;

  final String allergies;

  final bool highRisk;

  final String notes;

  final int pregnancyDays;
  final int pregnancyWeek;
  final int pregnancyDay;

  final double pregnancyProgress;

  final String trimester;

  final String dueDate;

  PregnancyProfile({
    required this.age,
    required this.height,
    required this.weight,
    required this.bloodGroup,
    required this.address,
    required this.currentPregnancyDay,
    required this.doctorName,
    required this.hospitalName,
    required this.emergencyContactName,
    required this.emergencyContact,
    required this.allergies,
    required this.highRisk,
    required this.notes,
    required this.pregnancyDays,
    required this.pregnancyWeek,
    required this.pregnancyDay,
    required this.pregnancyProgress,
    required this.trimester,
    required this.dueDate,
  });

  factory PregnancyProfile.fromJson(
    Map<String, dynamic> json,
  ) {
    return PregnancyProfile(
      age: json["age"] ?? 0,

      height: (json["height"] ?? 0).toDouble(),

      weight: (json["weight"] ?? 0).toDouble(),

      bloodGroup: json["blood_group"] ?? "",

      address: json["address"] ?? "",

      currentPregnancyDay:
          json["current_pregnancy_day"] ?? 0,

      doctorName: json["doctor_name"] ?? "",

      hospitalName: json["hospital_name"] ?? "",

      emergencyContactName:
          json["emergency_contact_name"] ?? "",

      emergencyContact:
          json["emergency_contact"] ?? "",

      allergies: json["allergies"] ?? "",

      highRisk: json["high_risk"] ?? false,

      notes: json["notes"] ?? "",

      pregnancyDays:
          json["pregnancy_days"] ?? 0,

      pregnancyWeek:
          json["pregnancy_week"] ?? 0,

      pregnancyDay:
          json["pregnancy_day"] ?? 0,

      pregnancyProgress:
          (json["pregnancy_progress"] ?? 0)
              .toDouble(),

      trimester: json["trimester"] ?? "",

      dueDate: json["due_date"] ?? "",
    );
  }
}
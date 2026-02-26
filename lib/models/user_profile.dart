// lib/models/user_profile.dart
class UserProfile {
  String? fullName;
  int? age;
  String? gender;
  int? income;
  String? state;
  String? occupation;
  String? platform;
  String? city;
  int? annualIncome;
  String? socialCategory;
  String? disabilityStatus;
  String? maritalStatus;

  // DigiLocker fields
  String? digilockerId;
  String? dob;
  String? email;
  String? jwt;
  int? strapiUserId;
  bool isDigiLockerLinked;

  UserProfile({
    this.fullName,
    this.age,
    this.gender,
    this.income,
    this.state,
    this.occupation,
    this.platform,
    this.city,
    this.annualIncome,
    this.socialCategory,
    this.disabilityStatus,
    this.maritalStatus,
    this.digilockerId,
    this.dob,
    this.email,
    this.jwt,
    this.strapiUserId,
    this.isDigiLockerLinked = false,
  });

  // Check if profile has enough data for eligibility
  bool get isEligibilityReady =>
      age != null &&
      age! > 0 &&
      gender != null &&
      gender!.isNotEmpty &&
      income != null &&
      state != null &&
      state!.isNotEmpty &&
      occupation != null &&
      occupation!.isNotEmpty;

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'age': age,
      'gender': gender,
      'income': income,
      'state': state,
      'occupation': occupation,
      'platform': platform,
      'city': city,
      'annualIncome': annualIncome,
      'socialCategory': socialCategory,
      'disabilityStatus': disabilityStatus,
      'maritalStatus': maritalStatus,
      'digilockerId': digilockerId,
      'dob': dob,
      'email': email,
      'isDigiLockerLinked': isDigiLockerLinked,
    };
  }
}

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
  });

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'age': age,
      'gender': gender,
      'income': income,
      'state': state,
      'occupation': occupation,
      'annualIncome': annualIncome,
      'socialCategory': socialCategory,
      'disabilityStatus': disabilityStatus,
      'maritalStatus': maritalStatus,
    };
  }
}

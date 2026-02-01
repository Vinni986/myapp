import 'package:flutter/material.dart';
import 'package:myapp/models/user_profile.dart';

class ProfileProvider with ChangeNotifier {
  final UserProfile _profile = UserProfile(
    fullName: 'Rajesh Kumar', // Mock data
  );

  UserProfile get profile => _profile;

  void updateFullName(String name) {
    _profile.fullName = name;
    notifyListeners();
  }

  void updateAge(int age) {
    _profile.age = age;
    notifyListeners();
  }

  void updateGender(String gender) {
    _profile.gender = gender;
    notifyListeners();
  }

  void updateIncome(int income) {
    _profile.income = income;
    notifyListeners();
  }

  void updateState(String state) {
    _profile.state = state;
    notifyListeners();
  }

  void updateOccupation(String occupation) {
    _profile.occupation = occupation;
    notifyListeners();
  }

  void updatePlatform(String platform) {
    _profile.platform = platform;
    notifyListeners();
  }

  void updateCity(String city) {
    _profile.city = city;
    notifyListeners();
  }

  void updateAnnualIncome(int income) {
    _profile.annualIncome = income;
    notifyListeners();
  }

  void updateSocialCategory(String category) {
    _profile.socialCategory = category;
    notifyListeners();
  }

  void updateDisabilityStatus(String status) {
    _profile.disabilityStatus = status;
    notifyListeners();
  }

  void updateMaritalStatus(String status) {
    _profile.maritalStatus = status;
    notifyListeners();
  }

  bool isComplete() {
    return _profile.age != null &&
        _profile.gender != null &&
        _profile.income != null &&
        _profile.state != null &&
        _profile.occupation != null;
  }
}

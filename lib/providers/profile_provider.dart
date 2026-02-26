// lib/providers/profile_provider.dart
import 'package:flutter/material.dart';
import 'package:myapp/models/user_profile.dart';
import 'package:myapp/services/auth_service.dart';

class ProfileProvider with ChangeNotifier {
  final UserProfile _profile = UserProfile(
    fullName: 'Rajesh Kumar',
  );

  UserProfile get profile => _profile;

  bool get isProfileComplete => _profile.isEligibilityReady;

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

  // DigiLocker Methods
  void updateFromDigiLocker(Map<String, String> loginData) {
    final name = loginData['name'];
    if (name != null && name.isNotEmpty) {
      _profile.fullName = Uri.decodeComponent(name);
    }

    _profile.email = loginData['email'];
    _profile.jwt = loginData['jwt'];
    _profile.isDigiLockerLinked = true;

    final userId = loginData['userId'];
    if (userId != null) {
      _profile.strapiUserId = int.tryParse(userId);
    }

    notifyListeners();
  }

  Future<void> loadDigiLockerData() async {
    final data = await AuthService.getUserData();

    if (data['jwt'] != null) {
      _profile.jwt = data['jwt'];
      _profile.email = data['email'];
      _profile.isDigiLockerLinked = true;

      if (data['name'] != null && data['name']!.isNotEmpty) {
        _profile.fullName = data['name'];
      }

      final userId = data['userId'];
      if (userId != null) {
        _profile.strapiUserId = int.tryParse(userId);
      }

      notifyListeners();
    }
  }

  Future<void> logoutDigiLocker() async {
    await AuthService.logout();
    _profile.jwt = null;
    _profile.email = null;
    _profile.digilockerId = null;
    _profile.isDigiLockerLinked = false;
    _profile.strapiUserId = null;
    notifyListeners();
  }
}

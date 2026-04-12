import 'package:flutter/material.dart';

class UserProfile {
  final String name;
  final String email;
  final String avatarInitials;
  final int avgHeartRate;
  final double efficiency;
  final String lastAnalysis;
  final int age;
  final String weight;
  final String height;
  final String bloodType;

  const UserProfile({
    required this.name,
    required this.email,
    required this.avatarInitials,
    required this.avgHeartRate,
    required this.efficiency,
    required this.lastAnalysis,
    required this.age,
    required this.weight,
    required this.height,
    required this.bloodType,
  });
}

class ProfileController extends ChangeNotifier {
  UserProfile _user = const UserProfile(
    name: 'Nathan Tello',
    email: 'nathan.tello@email.com',
    avatarInitials: 'NT',
    avgHeartRate: 72,
    efficiency: 94,
    lastAnalysis: '2h ago',
    age: 28,
    weight: '74 kg',
    height: '178 cm',
    bloodType: 'O+',
  );

  UserProfile get user => _user;

  void updateProfile(UserProfile updated) {
    _user = updated;
    notifyListeners();
  }

  Future<void> logout(BuildContext context) async {
    Navigator.of(context).pushNamedAndRemoveUntil('/', (_) => false);
  }
}

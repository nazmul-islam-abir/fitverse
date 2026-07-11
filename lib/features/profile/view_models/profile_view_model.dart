import 'package:flutter/material.dart';

class ProfileViewModel extends ChangeNotifier {
  String get name => 'MARCUS VANE';
  String get title => 'Certified Strength Specialist';
  int get level => 42;
  
  Map<String, String> get stats => {
    'WORKOUTS': '248',
    'ACTIVE STREAK': '14 days',
    'PR POINTS': '8.4k',
    'RANK': '#12',
  };

  bool workoutReminders = true;
  bool progressReports = false;

  void toggleReminders(bool value) {
    workoutReminders = value;
    notifyListeners();
  }

  void toggleReports(bool value) {
    progressReports = value;
    notifyListeners();
  }
}

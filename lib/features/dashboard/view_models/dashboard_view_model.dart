import 'package:flutter/material.dart';

class DashboardViewModel extends ChangeNotifier {
  String get userName => 'Alex';
  double get dailyGoalProgress => 0.75;
  int get kcalBurned => 840;
  int get activeMinutes => 42;
  
  String get workoutTitle => 'HYPERTROPHY PEAK';
  int get workoutDay => 12;
  String get workoutFocus => 'Focus on explosive movements and time-under-tension for the posterior chain.';
}

import 'package:flutter/material.dart';

class ProgressViewModel extends ChangeNotifier {
  int get currentHeartRate => 142;
  int get caloriesBurnedToday => 642;
  
  Map<String, double> get equipmentUtilization => {
    'POWER RACK': 86.0,
    'CABLE COLUMN': 42.0,
    'LEG PRESS': 12.0,
    'DUMBBELLS': 65.0,
  };

  List<double> get weeklyActivity => [0.4, 0.6, 0.8, 0.5, 0.9, 0.7, 0.3];
}

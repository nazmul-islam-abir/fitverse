import 'package:flutter/material.dart';
import '../models/gym_models.dart';

class ConnectedGymViewModel extends ChangeNotifier {
  String gymName = "TITANS FORGE";
  String userName = "Alex";
  
  // Dashboard Metrics
  int daysLeft = 24;
  int streak = 12;
  double waterGoal = 3.5;
  double waterCurrent = 2.4;
  int caloriesGoal = 2800;
  int caloriesCurrent = 1950;
  double currentWeight = 82.5;
  double goalWeight = 78.0;
  double progressPercentage = 0.65;

  List<String> announcements = [
    "New HIIT class starts this Friday at 6 PM!",
    "Gym will be closed for maintenance on Sunday morning.",
  ];

  // Workout Data
  List<GymDayPlan> weekPlan = [
    GymDayPlan(
      day: "Monday",
      muscleGroup: "Chest + Triceps",
      exercises: [
        GymExercise(
          name: "Bench Press",
          sets: "4",
          reps: "10",
          restTime: "90s",
          difficulty: "Hard",
          trainerNotes: "Focus on slow eccentric movement. Don't bounce off chest.",
          videoUrl: "https://example.com/demo",
          commonMistakes: ["Bouncing", "Arching back too much"],
          safetyTips: ["Use a spotter", "Check clip locks"],
          targetMuscles: ["Chest", "Front Delts", "Triceps"],
          equipment: "Barbell, Flat Bench",
        ),
        GymExercise(
          name: "Incline DB Press",
          sets: "3",
          reps: "12",
          restTime: "60s",
          difficulty: "Medium",
          trainerNotes: "45 degree incline is optimal.",
          videoUrl: "https://example.com/demo",
          commonMistakes: ["Dumbbells clashing at top"],
          safetyTips: ["Control the weight down"],
          targetMuscles: ["Upper Chest"],
          equipment: "Dumbbells, Incline Bench",
        ),
      ],
    ),
  ];

  // Nutrition Data
  List<GymMealPeriod> dailyMeals = [
    GymMealPeriod(
      period: "Breakfast",
      meals: [
        GymMeal(name: "Oats", calories: 350, protein: 12, carbs: 60, fat: 5, alternatives: ["Cream of Rice", "Quinoa"]),
        GymMeal(name: "Eggs", calories: 140, protein: 14, carbs: 1, fat: 10, alternatives: ["Egg Whites", "Whey Protein"]),
      ],
    ),
  ];

  // Progress Data
  List<GymMeasurement> logs = [
    GymMeasurement(
      date: DateTime.now().subtract(const Duration(days: 30)),
      weight: 85.0, waist: 34.0, chest: 42.0, arms: 15.0, legs: 24.0, bodyFat: 18.0, muscleMass: 35.0,
    ),
    GymMeasurement(
      date: DateTime.now(),
      weight: 82.5, waist: 32.5, chest: 43.0, arms: 15.5, legs: 24.5, bodyFat: 16.5, muscleMass: 36.2,
    ),
  ];

  // Attendance
  int attendedDays = 18;
  int missedDays = 2;
  double attendancePercentage = 90.0;

  void addWater(double amount) {
    waterCurrent += amount;
    notifyListeners();
  }
}

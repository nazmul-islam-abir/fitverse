import 'package:flutter/material.dart';
import '../models/meal_model.dart';

class MealViewModel extends ChangeNotifier {
  List<DailyMealRoutine> get dailyRoutines => [
    DailyMealRoutine(
      period: 'BREAKFAST',
      time: '08:00 AM',
      icon: '🍳',
      items: [
        MealItem(name: 'Oatmeal with Berries', portion: '1 bowl', calories: 350, protein: 12, carbs: 60, fats: 5),
        MealItem(name: 'Egg Whites', portion: '4 large', calories: 68, protein: 14, carbs: 1, fats: 0),
      ],
    ),
    DailyMealRoutine(
      period: 'PRE-WORKOUT',
      time: '11:00 AM',
      icon: '⚡',
      items: [
        MealItem(name: 'Banana', portion: '1 medium', calories: 105, protein: 1.3, carbs: 27, fats: 0.4),
        MealItem(name: 'Black Coffee', portion: '1 cup', calories: 2, protein: 0, carbs: 0, fats: 0),
      ],
    ),
    DailyMealRoutine(
      period: 'LUNCH',
      time: '01:30 PM',
      icon: '🍗',
      items: [
        MealItem(name: 'Grilled Chicken Breast', portion: '200g', calories: 330, protein: 62, carbs: 0, fats: 7),
        MealItem(name: 'Brown Rice', portion: '150g', calories: 215, protein: 5, carbs: 45, fats: 1.6),
        MealItem(name: 'Steamed Broccoli', portion: '100g', calories: 55, protein: 3.7, carbs: 11, fats: 0.6),
      ],
    ),
    DailyMealRoutine(
      period: 'EVENING SNACK',
      time: '05:00 PM',
      icon: '🥜',
      items: [
        MealItem(name: 'Greek Yogurt', portion: '170g', calories: 100, protein: 17, carbs: 6, fats: 0),
        MealItem(name: 'Almonds', portion: '15 nuts', calories: 105, protein: 4, carbs: 4, fats: 9),
      ],
    ),
    DailyMealRoutine(
      period: 'DINNER',
      time: '08:30 PM',
      icon: '🥗',
      items: [
        MealItem(name: 'Baked Salmon', portion: '150g', calories: 350, protein: 35, carbs: 0, fats: 22),
        MealItem(name: 'Sweet Potato', portion: '150g', calories: 130, protein: 2.5, carbs: 30, fats: 0.2),
        MealItem(name: 'Mixed Greens', portion: '1 bowl', calories: 25, protein: 2, carbs: 4, fats: 0),
      ],
    ),
  ];

  int get dailyTotalCalories => dailyRoutines.fold(0, (sum, r) => sum + r.totalCalories);
  double get dailyTotalProtein => dailyRoutines.fold(0, (sum, r) => sum + r.totalProtein);
}

class MealItem {
  final String name;
  final String portion;
  final int calories;
  final double protein;
  final double carbs;
  final double fats;

  MealItem({
    required this.name,
    required this.portion,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
  });
}

class DailyMealRoutine {
  final String period; // Breakfast, Lunch, Dinner, etc.
  final String time;
  final List<MealItem> items;
  final String icon;

  DailyMealRoutine({
    required this.period,
    required this.time,
    required this.items,
    required this.icon,
  });

  int get totalCalories => items.fold(0, (sum, item) => sum + item.calories);
  double get totalProtein => items.fold(0, (sum, item) => sum + item.protein);
}

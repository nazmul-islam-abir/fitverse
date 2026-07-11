class GymExercise {
  final String name;
  final String sets;
  final String reps;
  final String restTime;
  final String difficulty;
  final String trainerNotes;
  final String videoUrl;
  final List<String> commonMistakes;
  final List<String> safetyTips;
  final List<String> targetMuscles;
  final String equipment;

  GymExercise({
    required this.name,
    required this.sets,
    required this.reps,
    required this.restTime,
    required this.difficulty,
    required this.trainerNotes,
    required this.videoUrl,
    required this.commonMistakes,
    required this.safetyTips,
    required this.targetMuscles,
    required this.equipment,
  });
}

class GymDayPlan {
  final String day;
  final String muscleGroup;
  final List<GymExercise> exercises;

  GymDayPlan({required this.day, required this.muscleGroup, required this.exercises});
}

class GymMeal {
  final String name;
  final int calories;
  final double protein;
  final double carbs;
  final double fat;
  final List<String> alternatives;

  GymMeal({
    required this.name,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.alternatives,
  });
}

class GymMealPeriod {
  final String period;
  final List<GymMeal> meals;

  GymMealPeriod({required this.period, required this.meals});
}

class GymMeasurement {
  final DateTime date;
  final double weight;
  final double waist;
  final double chest;
  final double arms;
  final double legs;
  final double bodyFat;
  final double muscleMass;

  GymMeasurement({
    required this.date,
    required this.weight,
    required this.waist,
    required this.chest,
    required this.arms,
    required this.legs,
    required this.bodyFat,
    required this.muscleMass,
  });

  double get bmi => weight / (1.8 * 1.8); // Static height for demo
}

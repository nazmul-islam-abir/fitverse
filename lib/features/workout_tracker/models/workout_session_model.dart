class ExerciseSet {
  final int setNumber;
  final int reps;
  final double weight;
  final bool isCompleted;

  ExerciseSet({
    required this.setNumber,
    required this.reps,
    required this.weight,
    this.isCompleted = false,
  });
}

class Exercise {
  final String name;
  final String muscleGroup;
  final List<ExerciseSet> sets;
  final String? notes;

  Exercise({
    required this.name,
    required this.muscleGroup,
    required this.sets,
    this.notes,
  });
}

enum WorkoutLocation { indoor, outdoor, gym }

class WorkoutSession {
  final String title;
  final WorkoutLocation location;
  final DateTime date;
  final List<Exercise> exercises;
  final Duration duration;
  final int intensity; // 1-10

  WorkoutSession({
    required this.title,
    required this.location,
    required this.date,
    required this.exercises,
    required this.duration,
    required this.intensity,
  });
}

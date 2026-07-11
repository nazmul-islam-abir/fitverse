import 'package:flutter/material.dart';
import '../models/workout_session_model.dart';

class WorkoutTrackerViewModel extends ChangeNotifier {
  WorkoutLocation _selectedLocation = WorkoutLocation.gym;
  WorkoutLocation get selectedLocation => _selectedLocation;

  void setLocation(WorkoutLocation location) {
    _selectedLocation = location;
    notifyListeners();
  }

  List<WorkoutSession> get sessions => [
    WorkoutSession(
      title: 'PUSH DAY A',
      location: WorkoutLocation.gym,
      date: DateTime.now(),
      duration: const Duration(minutes: 75),
      intensity: 9,
      exercises: [
        Exercise(
          name: 'Bench Press',
          muscleGroup: 'Chest',
          sets: [
            ExerciseSet(setNumber: 1, reps: 10, weight: 60, isCompleted: true),
            ExerciseSet(setNumber: 2, reps: 8, weight: 80, isCompleted: true),
            ExerciseSet(setNumber: 3, reps: 5, weight: 100, isCompleted: true),
            ExerciseSet(setNumber: 4, reps: 5, weight: 100, isCompleted: false),
          ],
        ),
        Exercise(
          name: 'Overhead Press',
          muscleGroup: 'Shoulders',
          sets: [
            ExerciseSet(setNumber: 1, reps: 12, weight: 40, isCompleted: true),
            ExerciseSet(setNumber: 2, reps: 10, weight: 50, isCompleted: true),
            ExerciseSet(setNumber: 3, reps: 8, weight: 55, isCompleted: false),
          ],
        ),
      ],
    ),
    WorkoutSession(
      title: 'MORNING RUN',
      location: WorkoutLocation.outdoor,
      date: DateTime.now().subtract(const Duration(days: 1)),
      duration: const Duration(minutes: 45),
      intensity: 7,
      exercises: [
        Exercise(
          name: '5K Run',
          muscleGroup: 'Cardio',
          sets: [
            ExerciseSet(setNumber: 1, reps: 1, weight: 0, isCompleted: true),
          ],
        ),
      ],
    ),
  ];

  WorkoutSession? get currentSession => sessions.firstWhere((s) => s.location == _selectedLocation, orElse: () => sessions.first);
}

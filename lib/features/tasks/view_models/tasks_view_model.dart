import 'package:flutter/material.dart';
import '../models/task_model.dart';

class TasksViewModel extends ChangeNotifier {
  int userLevel = 42;
  double currentXP = 2450;
  double maxXP = 5000;

  final List<DailyTask> dailyTasks = [
    DailyTask(
      id: '1',
      title: 'MORNING STREAK',
      description: 'Run 100 meters in under 20 seconds',
      xpReward: 500,
      icon: '🏃',
      isCompleted: true,
    ),
    DailyTask(
      id: '2',
      title: 'PUSH LIMITS',
      description: 'Complete 50 explosive pushups',
      xpReward: 800,
      icon: '💪',
    ),
    DailyTask(
      id: '3',
      title: 'IRON LUNG',
      description: '3 minutes of non-stop planks',
      xpReward: 1200,
      icon: '🧘',
    ),
    DailyTask(
      id: '4',
      title: 'HYDRATION BOSS',
      description: 'Drink 3 liters of water today',
      xpReward: 300,
      icon: '💧',
      isCompleted: true,
      isClaimed: true,
    ),
  ];

  void claimReward(int index) {
    if (dailyTasks[index].isCompleted && !dailyTasks[index].isClaimed) {
      dailyTasks[index].isClaimed = true;
      currentXP += dailyTasks[index].xpReward;
      
      if (currentXP >= maxXP) {
        userLevel++;
        currentXP -= maxXP;
        maxXP += 1000; // Increase difficulty for next level
      }
      notifyListeners();
    }
  }

  void completeTask(int index) {
    dailyTasks[index].isCompleted = true;
    notifyListeners();
  }
}

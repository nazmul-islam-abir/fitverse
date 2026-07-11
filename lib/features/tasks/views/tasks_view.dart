import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/tasks_view_model.dart';

class TasksView extends StatelessWidget {
  const TasksView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TasksViewModel(),
      child: Consumer<TasksViewModel>(
        builder: (context, viewModel, _) {
          return Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
              title: const Text('DAILY MISSIONS', style: TextStyle(fontSize: 14, letterSpacing: 4, fontWeight: FontWeight.w900)),
              backgroundColor: Colors.black,
            ),
            body: Column(
              children: [
                _buildLevelHeader(viewModel),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: viewModel.dailyTasks.length,
                    itemBuilder: (context, index) {
                      final task = viewModel.dailyTasks[index];
                      return _buildTaskCard(viewModel, task, index);
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildLevelHeader(TasksViewModel viewModel) {
    return Container(
      padding: const EdgeInsets.all(24),
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('SOLDIER RANK', style: TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
                  Text('LEVEL ${viewModel.userLevel}', style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
                ],
              ),
              const Icon(Icons.shield, color: Colors.red, size: 40),
            ],
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: viewModel.currentXP / viewModel.maxXP,
              minHeight: 8,
              backgroundColor: Colors.white10,
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.red),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${viewModel.currentXP.toInt()} XP', style: const TextStyle(color: Colors.red, fontSize: 10, fontWeight: FontWeight.bold)),
              Text('${viewModel.maxXP.toInt()} XP', style: const TextStyle(color: Colors.white24, fontSize: 10)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildTaskCard(TasksViewModel viewModel, dynamic task, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: task.isCompleted ? Colors.red.withValues(alpha: 0.5) : Colors.white.withValues(alpha: 0.05),
        ),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 60,
              decoration: BoxDecoration(
                color: task.isCompleted ? Colors.red.withValues(alpha: 0.1) : Colors.white.withValues(alpha: 0.02),
                borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
              ),
              child: Center(child: Text(task.icon, style: const TextStyle(fontSize: 24))),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(task.title, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900, letterSpacing: 1)),
                    const SizedBox(height: 4),
                    Text(task.description, style: const TextStyle(color: Colors.white38, fontSize: 11)),
                    const SizedBox(height: 12),
                    Text('+${task.xpReward} XP', style: const TextStyle(color: Colors.red, fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            _buildActionArea(viewModel, task, index),
          ],
        ),
      ),
    );
  }

  Widget _buildActionArea(TasksViewModel viewModel, dynamic task, int index) {
    if (task.isClaimed) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Icon(Icons.check_circle, color: Colors.green, size: 24),
      );
    }

    return GestureDetector(
      onTap: () {
        if (task.isCompleted) {
          viewModel.claimReward(index);
        } else {
          viewModel.completeTask(index);
        }
      },
      child: Container(
        width: 80,
        decoration: BoxDecoration(
          color: task.isCompleted ? Colors.red : Colors.white10,
          borderRadius: const BorderRadius.horizontal(right: Radius.circular(16)),
        ),
        child: Center(
          child: Text(
            task.isCompleted ? 'CLAIM' : 'DO IT',
            style: TextStyle(
              color: task.isCompleted ? Colors.white : Colors.white38,
              fontSize: 10,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}

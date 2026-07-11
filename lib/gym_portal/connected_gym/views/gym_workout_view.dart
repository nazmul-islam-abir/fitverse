import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/connected_gym_view_model.dart';

class GymWorkoutView extends StatelessWidget {
  const GymWorkoutView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ConnectedGymViewModel>(context, listen: false);
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text('TRAINING PROGRAM', style: TextStyle(fontSize: 14, letterSpacing: 2, fontWeight: FontWeight.w900))),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: viewModel.weekPlan.length,
        itemBuilder: (context, index) {
          final plan = viewModel.weekPlan[index];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(plan.day.toUpperCase(), style: const TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 2)),
              Text(plan.muscleGroup, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
              const SizedBox(height: 20),
              ...plan.exercises.map((ex) => _buildExerciseCard(ex)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildExerciseCard(dynamic ex) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(color: const Color(0xFF121212), borderRadius: BorderRadius.circular(24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(15)), child: const Icon(Icons.fitness_center, color: Colors.red)),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(ex.name.toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16)),
                      Text('${ex.sets} SETS • ${ex.reps} REPS', style: const TextStyle(color: Colors.white38, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(color: Colors.white10, height: 1),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('TRAINER NOTES', style: TextStyle(color: Colors.red, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1)),
                const SizedBox(height: 4),
                Text(ex.trainerNotes, style: const TextStyle(color: Colors.white70, fontSize: 12, height: 1.4)),
                const SizedBox(height: 15),
                Row(
                  children: [
                    _buildTag('REST: ${ex.restTime}'),
                    const SizedBox(width: 10),
                    _buildTag(ex.difficulty.toUpperCase()),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(8)),
      child: Text(text, style: const TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }
}

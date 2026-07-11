import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/workout_tracker_view_model.dart';
import '../models/workout_session_model.dart';

class WorkoutTrackerView extends StatelessWidget {
  const WorkoutTrackerView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WorkoutTrackerViewModel(),
      child: Consumer<WorkoutTrackerViewModel>(
        builder: (context, viewModel, _) {
          return Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
              title: const Text('WORKOUT STATION', style: TextStyle(fontSize: 14, letterSpacing: 2, fontWeight: FontWeight.bold)),
              backgroundColor: Colors.black,
            ),
            body: Column(
              children: [
                _buildLocationPicker(viewModel),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (viewModel.currentSession != null) ...[
                          _buildSessionHeader(viewModel.currentSession!),
                          const SizedBox(height: 30),
                          const Text('EXERCISES', style: TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 2)),
                          const SizedBox(height: 20),
                          ...viewModel.currentSession!.exercises.map((ex) => _buildExerciseCard(ex)),
                        ],
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildLocationPicker(WorkoutTrackerViewModel viewModel) {
    return Container(
      height: 60,
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          _buildLocationChip(viewModel, 'GYM', WorkoutLocation.gym),
          _buildLocationChip(viewModel, 'INDOOR', WorkoutLocation.indoor),
          _buildLocationChip(viewModel, 'OUTDOOR', WorkoutLocation.outdoor),
        ],
      ),
    );
  }

  Widget _buildLocationChip(WorkoutTrackerViewModel viewModel, String label, WorkoutLocation location) {
    bool isSelected = viewModel.selectedLocation == location;
    return GestureDetector(
      onTap: () => viewModel.setLocation(location),
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? Colors.red : const Color(0xFF121212),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: isSelected ? Colors.red : Colors.white10),
        ),
        child: Text(label, style: TextStyle(color: isSelected ? Colors.white : Colors.white54, fontSize: 12, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildSessionHeader(WorkoutSession session) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(24),
        image: const DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1540497077202-7c8a3999166f?q=80&w=1000'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Colors.black87, BlendMode.darken),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(session.title, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.timer_outlined, color: Colors.red, size: 14),
              const SizedBox(width: 6),
              Text('${session.duration.inMinutes} MINS', style: const TextStyle(color: Colors.white70, fontSize: 12)),
              const SizedBox(width: 15),
              const Icon(Icons.bolt, color: Colors.orange, size: 14),
              const SizedBox(width: 6),
              Text('INTENSITY: ${session.intensity}/10', style: const TextStyle(color: Colors.white70, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseCard(dynamic exercise) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(exercise.name.toUpperCase(), style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w900)),
                    Text(exercise.muscleGroup, style: const TextStyle(color: Colors.white38, fontSize: 11)),
                  ],
                ),
                const Icon(Icons.info_outline, color: Colors.white24, size: 20),
              ],
            ),
          ),
          const Divider(color: Colors.white10, height: 1),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Table(
              columnWidths: const {
                0: FlexColumnWidth(1),
                1: FlexColumnWidth(2),
                2: FlexColumnWidth(2),
                3: FlexColumnWidth(1),
              },
              children: [
                const TableRow(
                  children: [
                    Text('SET', style: TextStyle(color: Colors.white24, fontSize: 10, fontWeight: FontWeight.bold)),
                    Text('REPS', style: TextStyle(color: Colors.white24, fontSize: 10, fontWeight: FontWeight.bold)),
                    Text('WEIGHT', style: TextStyle(color: Colors.white24, fontSize: 10, fontWeight: FontWeight.bold)),
                    Text('', style: TextStyle(color: Colors.white24, fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
                ...exercise.sets.map<TableRow>((set) => TableRow(
                  children: [
                    Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Text('${set.setNumber}', style: const TextStyle(color: Colors.white70, fontSize: 13))),
                    Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Text('${set.reps}', style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold))),
                    Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Text('${set.weight} kg', style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold))),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Icon(
                        set.isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
                        color: Colors.green,
                        size: 18,
                      ),
                    ),
                  ],
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

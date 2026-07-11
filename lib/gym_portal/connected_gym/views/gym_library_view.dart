import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/connected_gym_view_model.dart';

class GymLibraryView extends StatelessWidget {
  const GymLibraryView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ConnectedGymViewModel>(context);
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text('EXERCISE ENCYCLOPEDIA', style: TextStyle(fontSize: 14, letterSpacing: 2, fontWeight: FontWeight.w900))),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: viewModel.weekPlan[0].exercises.length,
        itemBuilder: (context, index) {
          final ex = viewModel.weekPlan[0].exercises[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(color: const Color(0xFF121212), borderRadius: BorderRadius.circular(24)),
            child: Theme(
              data: ThemeData(dividerColor: Colors.transparent, brightness: Brightness.dark),
              child: ExpansionTile(
                leading: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.menu_book, color: Colors.red)),
                title: Text(ex.name.toUpperCase(), style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900, letterSpacing: 1)),
                subtitle: Text(ex.targetMuscles.join(', '), style: const TextStyle(color: Colors.white38, fontSize: 11)),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSection('PROPER FORM', ex.trainerNotes),
                        _buildListSection('COMMON MISTAKES', ex.commonMistakes),
                        _buildListSection('SAFETY TIPS', ex.safetyTips),
                        _buildSection('EQUIPMENT', ex.equipment),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.red, fontSize: 9, fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          Text(content, style: const TextStyle(color: Colors.white70, fontSize: 12, height: 1.4)),
        ],
      ),
    );
  }

  Widget _buildListSection(String title, List<String> items) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.red, fontSize: 9, fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          ...items.map((i) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('• ', style: TextStyle(color: Colors.white24)),
                Expanded(child: Text(i, style: const TextStyle(color: Colors.white70, fontSize: 12))),
              ],
            ),
          )),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/connected_gym_view_model.dart';

class GymMealView extends StatelessWidget {
  const GymMealView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ConnectedGymViewModel>(context);
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text('NUTRITION GUIDE', style: TextStyle(fontSize: 14, letterSpacing: 2, fontWeight: FontWeight.w900))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDailyTotals(viewModel),
            const SizedBox(height: 30),
            const Text('DAILY SCHEDULE', style: TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 2)),
            const SizedBox(height: 20),
            ...viewModel.dailyMeals.map((period) => _buildMealSection(period)),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyTotals(ConnectedGymViewModel viewModel) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: const Color(0xFF121212), borderRadius: BorderRadius.circular(24)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStat('CALORIES', '${viewModel.caloriesCurrent}', 'kcal'),
              _buildStat('WATER', '${viewModel.waterCurrent}', 'L'),
              _buildStat('TARGET', '${viewModel.caloriesGoal}', 'kcal'),
            ],
          ),
          const SizedBox(height: 20),
          LinearProgressIndicator(value: viewModel.caloriesCurrent / viewModel.caloriesGoal, backgroundColor: Colors.white10, valueColor: const AlwaysStoppedAnimation<Color>(Colors.red), minHeight: 8),
        ],
      ),
    );
  }

  Widget _buildStat(String label, String value, String unit) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900)),
        Text(unit, style: const TextStyle(color: Colors.white24, fontSize: 10)),
      ],
    );
  }

  Widget _buildMealSection(dynamic period) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(color: const Color(0xFF121212), borderRadius: BorderRadius.circular(20)),
      child: Theme(
        data: ThemeData(dividerColor: Colors.transparent, brightness: Brightness.dark),
        child: ExpansionTile(
          title: Text(period.period.toUpperCase(), style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900, letterSpacing: 1)),
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  ...period.meals.map<Widget>((meal) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(meal.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            Text('Alternatives: ${meal.alternatives.join(", ")}', style: const TextStyle(color: Colors.white24, fontSize: 10)),
                          ],
                        ),
                        Text('${meal.calories} kcal', style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  )).toList(),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

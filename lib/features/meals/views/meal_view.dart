import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/meal_view_model.dart';

class MealView extends StatelessWidget {
  const MealView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MealViewModel(),
      child: Consumer<MealViewModel>(
        builder: (context, viewModel, _) {
          return Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
              title: const Text('DAILY NUTRITION', style: TextStyle(fontSize: 14, letterSpacing: 2)),
              backgroundColor: Colors.black,
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSummaryHeader(viewModel),
                  const SizedBox(height: 30),
                  const Text('MEAL ROUTINE', style: TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 2)),
                  const SizedBox(height: 20),
                  ...viewModel.dailyRoutines.map((routine) => _buildMealPeriod(routine)),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSummaryHeader(MealViewModel viewModel) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildMacroStat('CALORIES', '${viewModel.dailyTotalCalories}', 'kcal', Colors.red),
              _buildMacroStat('PROTEIN', '${viewModel.dailyTotalProtein.toInt()}', 'g', Colors.blue),
              _buildMacroStat('WATER', '3.2', 'L', Colors.cyan),
            ],
          ),
          const SizedBox(height: 20),
          LinearProgressIndicator(
            value: 0.8,
            backgroundColor: Colors.white10,
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.red),
            borderRadius: BorderRadius.circular(10),
          ),
        ],
      ),
    );
  }

  Widget _buildMacroStat(String label, String value, String unit, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(value, style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            Padding(
              padding: const EdgeInsets.only(bottom: 3, left: 2),
              child: Text(unit, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMealPeriod(dynamic routine) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Theme(
        data: ThemeData(dividerColor: Colors.transparent, brightness: Brightness.dark),
        child: ExpansionTile(
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
            child: Text(routine.icon, style: const TextStyle(fontSize: 20)),
          ),
          title: Text(routine.period, style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1)),
          subtitle: Text(routine.time, style: const TextStyle(color: Colors.white38, fontSize: 11)),
          trailing: Text('${routine.totalCalories} kcal', style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 12)),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Column(
                children: [
                  const Divider(color: Colors.white10),
                  const SizedBox(height: 10),
                  ...routine.items.map((item) => _buildMealItem(item)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildMealItem(dynamic item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item.name, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500)),
              Text(item.portion, style: const TextStyle(color: Colors.white38, fontSize: 11)),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('${item.calories} kcal', style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
              Text('P: ${item.protein.toInt()}g | C: ${item.carbs.toInt()}g', style: const TextStyle(color: Colors.white24, fontSize: 10)),
            ],
          ),
        ],
      ),
    );
  }
}

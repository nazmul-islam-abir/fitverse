import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../view_models/progress_view_model.dart';

class ProgressView extends StatelessWidget {
  const ProgressView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProgressViewModel(),
      child: Consumer<ProgressViewModel>(
        builder: (context, viewModel, _) {
          return Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
              title: const Text('DAILY ANALYSIS', style: TextStyle(fontSize: 16, letterSpacing: 2, fontWeight: FontWeight.bold)),
              actions: [
                IconButton(icon: const Icon(Icons.settings_outlined, size: 20), onPressed: () {}),
              ],
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildRestingTimer(),
                  const SizedBox(height: 30),
                  _buildAnalysisChart(viewModel),
                  const SizedBox(height: 30),
                  _buildStatsRow(viewModel),
                  const SizedBox(height: 30),
                  _buildEquipmentUtilization(viewModel),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildRestingTimer() {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            height: 180,
            width: 180,
            child: CircularProgressIndicator(
              value: 0.7,
              strokeWidth: 4,
              backgroundColor: Colors.white10,
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.red),
            ),
          ),
          const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('00:42', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
              Text('RESTING', style: TextStyle(color: Colors.white38, fontSize: 10, letterSpacing: 2)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildAnalysisChart(ProgressViewModel viewModel) {
    return Container(
      height: 250,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('INTENSITY & CALORIC LOAD', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
              Text('LIVE DATA', style: TextStyle(color: Colors.red, fontSize: 8, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: 1,
                barTouchData: BarTouchData(enabled: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                gridData: const FlGridData(show: false),
                barGroups: viewModel.weeklyActivity.asMap().entries.map((e) {
                  return BarChartGroupData(
                    x: e.key,
                    barRods: [
                      BarChartRodData(
                        toY: e.value,
                        color: Colors.red.withValues(alpha: 0.6),
                        width: 20,
                        borderRadius: BorderRadius.circular(4),
                        backDrawRodData: BackgroundBarChartRodData(
                          show: true,
                          toY: 1,
                          color: Colors.white10,
                        ),
                      )
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text('CHEST', style: TextStyle(color: Colors.white24, fontSize: 8)),
              Text('LEGS', style: TextStyle(color: Colors.white24, fontSize: 8)),
              Text('BACK', style: TextStyle(color: Colors.white24, fontSize: 8)),
              Text('ARMS', style: TextStyle(color: Colors.white24, fontSize: 8)),
              Text('CORE', style: TextStyle(color: Colors.white24, fontSize: 8)),
              Text('CARDIO', style: TextStyle(color: Colors.white24, fontSize: 8)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildStatsRow(ProgressViewModel viewModel) {
    return Row(
      children: [
        _buildStatCard('HEART RATE', '${viewModel.currentHeartRate}', 'BPM', Icons.favorite, Colors.red),
        const SizedBox(width: 16),
        _buildStatCard('BURNED TODAY', '${viewModel.caloriesBurnedToday}', 'KCAL', Icons.local_fire_department, Colors.orange),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, String unit, IconData icon, Color iconColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: const Color(0xFF121212), borderRadius: BorderRadius.circular(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(label, style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold)),
                Icon(icon, color: iconColor.withValues(alpha: 0.5), size: 16),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(value, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(width: 4),
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(unit, style: const TextStyle(color: Colors.white24, fontSize: 10)),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildEquipmentUtilization(ProgressViewModel viewModel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('EQUIPMENT UTILIZATION', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1)),
        const SizedBox(height: 20),
        ...viewModel.equipmentUtilization.entries.map((e) => _buildUtilizationBar(e.key, e.value)),
      ],
    );
  }

  Widget _buildUtilizationBar(String name, double progress) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: const TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.bold)),
              Text('${progress.toInt()}%', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress / 100,
            backgroundColor: Colors.white10,
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.red),
            borderRadius: BorderRadius.circular(2),
          ),
        ],
      ),
    );
  }
}

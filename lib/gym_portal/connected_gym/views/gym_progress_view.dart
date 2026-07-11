import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../view_models/connected_gym_view_model.dart';

class GymProgressView extends StatelessWidget {
  const GymProgressView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ConnectedGymViewModel>(context);
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text('BODY EVOLUTION', style: TextStyle(fontSize: 14, letterSpacing: 2, fontWeight: FontWeight.w900))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWeightChart(viewModel),
            const SizedBox(height: 30),
            _buildSectionTitle('LATEST MEASUREMENTS'),
            const SizedBox(height: 20),
            _buildMeasurementGrid(viewModel),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildWeightChart(ConnectedGymViewModel viewModel) {
    return Container(
      height: 220,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xFF121212), borderRadius: BorderRadius.circular(24)),
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          titlesData: const FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: const [FlSpot(0, 85), FlSpot(1, 84.2), FlSpot(2, 83.5), FlSpot(3, 82.5)],
              isCurved: true,
              color: Colors.red,
              barWidth: 4,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(show: true, color: Colors.red.withValues(alpha: 0.1)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: const TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 2));
  }

  Widget _buildMeasurementGrid(ConnectedGymViewModel viewModel) {
    final last = viewModel.logs.last;
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      childAspectRatio: 1.8,
      children: [
        _buildMeasureBox('WAIST', '${last.waist} in'),
        _buildMeasureBox('CHEST', '${last.chest} in'),
        _buildMeasureBox('ARMS', '${last.arms} in'),
        _buildMeasureBox('BMI', last.bmi.toStringAsFixed(1)),
        _buildMeasureBox('BODY FAT', '${last.bodyFat}%'),
        _buildMeasureBox('MUSCLE', '${last.muscleMass}kg'),
      ],
    );
  }

  Widget _buildMeasureBox(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF121212), borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
          const Spacer(),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/connected_gym_view_model.dart';

class GymAttendanceView extends StatelessWidget {
  const GymAttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ConnectedGymViewModel>(context);
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text('ATTENDANCE TRACKER', style: TextStyle(fontSize: 14, letterSpacing: 2, fontWeight: FontWeight.w900))),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildStatsHeader(viewModel),
            const SizedBox(height: 30),
            _buildCalendarMock(),
            const SizedBox(height: 30),
            _buildLegend(),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsHeader(ConnectedGymViewModel viewModel) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStatCircle('ATTENDED', '${viewModel.attendedDays}', Colors.green),
        _buildStatCircle('MISSED', '${viewModel.missedDays}', Colors.red),
        _buildStatCircle('STREAK', '${viewModel.streak}', Colors.orange),
      ],
    );
  }

  Widget _buildStatCircle(String label, String value, Color color) {
    return Column(
      children: [
        Container(
          height: 70,
          width: 70,
          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: color.withValues(alpha: 0.3), width: 3)),
          alignment: Alignment.center,
          child: Text(value, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
        ),
        const SizedBox(height: 10),
        Text(label, style: const TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildCalendarMock() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xFF121212), borderRadius: BorderRadius.circular(24)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('OCTOBER 2024', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              Icon(Icons.chevron_right, color: Colors.white),
            ],
          ),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7, mainAxisSpacing: 10, crossAxisSpacing: 10),
            itemCount: 31,
            itemBuilder: (context, index) {
              bool attended = index % 3 != 0;
              bool missed = index == 6 || index == 15;
              return Container(
                decoration: BoxDecoration(
                  color: missed ? Colors.red.withValues(alpha: 0.2) : (attended ? Colors.green.withValues(alpha: 0.2) : Colors.white10),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text('${index + 1}', style: TextStyle(color: missed ? Colors.red : (attended ? Colors.green : Colors.white38), fontSize: 12, fontWeight: FontWeight.bold)),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLegend() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildLegendItem('Attended', Colors.green),
        const SizedBox(width: 20),
        _buildLegendItem('Missed', Colors.red),
        const SizedBox(width: 20),
        _buildLegendItem('Rest', Colors.white10),
      ],
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(height: 10, width: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(color: Colors.white38, fontSize: 10)),
      ],
    );
  }
}

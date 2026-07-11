import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/connected_gym_view_model.dart';
import 'gym_workout_view.dart';
import 'gym_meal_view.dart';
import 'gym_progress_view.dart';
import 'gym_attendance_view.dart';
import 'gym_library_view.dart';

class ConnectedGymDashboard extends StatefulWidget {
  const ConnectedGymDashboard({super.key});

  @override
  State<ConnectedGymDashboard> createState() => _ConnectedGymDashboardState();
}

class _ConnectedGymDashboardState extends State<ConnectedGymDashboard> {
  @override
  Widget build(BuildContext context) {
    // VM is now provided at the root in main.dart
    return Consumer<ConnectedGymViewModel>(
      builder: (context, viewModel, _) {
        return Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            title: Text(viewModel.gymName, style: const TextStyle(fontSize: 16, letterSpacing: 2, fontWeight: FontWeight.w900)),
            actions: [
              IconButton(icon: const Icon(Icons.notifications_none, color: Colors.white70), onPressed: () {}),
              Builder(
                builder: (context) => IconButton(
                  icon: const Icon(Icons.menu_rounded, color: Colors.red),
                  onPressed: () => Scaffold.of(context).openEndDrawer(),
                ),
              ),
            ],
          ),
          endDrawer: _buildGlassDrawer(context, viewModel),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('👋 WELCOME BACK, ${viewModel.userName.toUpperCase()}', style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
                const SizedBox(height: 30),
                _buildQuickStats(viewModel),
                const SizedBox(height: 30),
                _buildSectionTitle('TODAY\'S MISSIONS'),
                const SizedBox(height: 20),
                _buildMissionCard('WORKOUT', 'LEG DAY • INTENSE', Icons.fitness_center, Colors.red, () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const GymWorkoutView()));
                }),
                _buildMissionCard('NUTRITION', 'OATS, CHICKEN, SALMON', Icons.restaurant_menu, Colors.blue, () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const GymMealView()));
                }),
                const SizedBox(height: 30),
                _buildGoalProgress(viewModel),
                const SizedBox(height: 30),
                _buildSectionTitle('ANNOUNCEMENTS'),
                const SizedBox(height: 15),
                ...viewModel.announcements.map((a) => _buildAnnouncementTile(a)),
                const SizedBox(height: 40),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildGlassDrawer(BuildContext context, ConnectedGymViewModel viewModel) {
    return Drawer(
      backgroundColor: Colors.transparent,
      child: Stack(
        children: [
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
            child: Container(color: Colors.black.withValues(alpha: 0.8)),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildDrawerHeader(viewModel),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      _buildDrawerItem(context, Icons.dashboard_outlined, 'DASHBOARD', null),
                      _buildDrawerItem(context, Icons.fitness_center, 'WORKOUT PLAN', const GymWorkoutView()),
                      _buildDrawerItem(context, Icons.restaurant_menu, 'MEAL PLAN', const GymMealView()),
                      _buildDrawerItem(context, Icons.analytics_outlined, 'PROGRESS', const GymProgressView()),
                      _buildDrawerItem(context, Icons.calendar_today_outlined, 'ATTENDANCE', const GymAttendanceView()),
                      _buildDrawerItem(context, Icons.menu_book_outlined, 'EXERCISE LIBRARY', const GymLibraryView()),
                    ],
                  ),
                ),
                _buildExitButton(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerHeader(ConnectedGymViewModel viewModel) {
    return Container(
      padding: const EdgeInsets.all(30),
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(viewModel.gymName.split(' ')[0], style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900, letterSpacing: 4)),
          Text(viewModel.gymName.split(' ').length > 1 ? viewModel.gymName.split(' ')[1] : 'PORTAL', style: const TextStyle(color: Colors.red, fontSize: 24, fontWeight: FontWeight.w900, letterSpacing: 2)),
          const SizedBox(height: 10),
          const Text('MEMBER ID: #4429', style: TextStyle(color: Colors.white24, fontSize: 10, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context, IconData icon, String title, Widget? destination) {
    return ListTile(
      leading: Icon(icon, color: Colors.white70, size: 22),
      title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 1)),
      onTap: () {
        Navigator.pop(context);
        if (destination != null) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => destination));
        }
      },
    );
  }

  Widget _buildExitButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: TextButton.icon(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.logout_rounded, color: Colors.white38, size: 18),
        label: const Text('EXIT PORTAL', style: TextStyle(color: Colors.white38, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 2)),
      ),
    );
  }

  Widget _buildQuickStats(ConnectedGymViewModel viewModel) {
    return Row(
      children: [
        Expanded(child: _buildStatCard('WEIGHT', '${viewModel.currentWeight}kg', Icons.monitor_weight_outlined)),
        const SizedBox(width: 15),
        Expanded(child: _buildStatCard('STREAK', '${viewModel.streak} DAYS', Icons.bolt)),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xFF121212), borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.red, size: 20),
          const SizedBox(height: 12),
          Text(label, style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold)),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: const TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 2));
  }

  Widget _buildMissionCard(String title, String subtitle, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: const Color(0xFF121212), borderRadius: BorderRadius.circular(20), border: Border.all(color: color.withValues(alpha: 0.1))),
        child: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold)),
                  Text(subtitle, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.white10, size: 14),
          ],
        ),
      ),
    );
  }

  Widget _buildGoalProgress(ConnectedGymViewModel viewModel) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.red.withValues(alpha: 0.2))),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('MEMBERSHIP STATUS', style: TextStyle(color: Colors.red, fontSize: 10, fontWeight: FontWeight.bold)),
              Text('${viewModel.daysLeft} DAYS LEFT', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(value: viewModel.daysLeft / 30, backgroundColor: Colors.white10, valueColor: const AlwaysStoppedAnimation<Color>(Colors.red), minHeight: 6),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('ACTIVE', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
              const Text('RENEW SOON', style: TextStyle(color: Colors.white24, fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildAnnouncementTile(String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF1A1A1A), borderRadius: BorderRadius.circular(15)),
      child: Row(
        children: [
          const Icon(Icons.campaign_outlined, color: Colors.orange, size: 20),
          const SizedBox(width: 15),
          Expanded(child: Text(text, style: const TextStyle(color: Colors.white70, fontSize: 12))),
        ],
      ),
    );
  }
}

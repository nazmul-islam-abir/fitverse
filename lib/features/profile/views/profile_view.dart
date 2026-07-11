import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/profile_view_model.dart';
import '../../dashboard/view_models/dashboard_view_model.dart';
import '../../subscription/views/subscription_view.dart';
import '../../progress/views/progress_view.dart';
import '../../meals/views/meal_view.dart';
import '../../workout_tracker/views/workout_tracker_view.dart';
import '../../tasks/views/tasks_view.dart';
import '../../gyms/views/explore_gym_view.dart';
import '../../auth/views/login_view.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProfileViewModel()),
      ],
      child: Consumer2<ProfileViewModel, DashboardViewModel>(
        builder: (context, profileVM, dashVM, _) {
          return Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
              title: const Text('SOLDIER PROFILE', style: TextStyle(fontSize: 14, letterSpacing: 1.5, fontWeight: FontWeight.w900)),
              automaticallyImplyLeading: false,
              actions: [
                Builder(
                  builder: (context) => IconButton(
                    icon: const Icon(Icons.menu_rounded, color: Colors.red),
                    onPressed: () => Scaffold.of(context).openEndDrawer(),
                  ),
                ),
              ],
            ),
            endDrawer: _buildGlassDrawer(context),
            body: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProfileHeader(profileVM),
                  const SizedBox(height: 30),
                  _buildDailyGoalCard(dashVM),
                  const SizedBox(height: 30),
                  _buildStatsGrid(profileVM),
                  const SizedBox(height: 40),
                  _buildSectionHeader('RECENT ACHIEVEMENTS'),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      _buildAchievement('Iron Lung', '30m HIIT Ace', Icons.timer_outlined),
                      const SizedBox(width: 16),
                      _buildAchievement('Steel Mover', '400lbs DL Club', Icons.fitness_center),
                    ],
                  ),
                  const SizedBox(height: 40),
                  _buildNotificationSettings(profileVM),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDailyGoalCard(DashboardViewModel viewModel) {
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
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    height: 100,
                    width: 100,
                    child: CircularProgressIndicator(
                      value: viewModel.dailyGoalProgress,
                      strokeWidth: 8,
                      backgroundColor: Colors.white10,
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.red),
                    ),
                  ),
                  Text(
                    '${(viewModel.dailyGoalProgress * 100).toInt()}%',
                    style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900),
                  ),
                ],
              ),
              const SizedBox(width: 30),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('DAILY GOAL', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(
                      'You have completed most of your daily tasks. Keep it up!',
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 11),
                    ),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildGoalStat('${viewModel.kcalBurned}', 'KCAL'),
              _buildGoalStat('${viewModel.activeMinutes}', 'MINS'),
              _buildGoalStat('3.2', 'LITERS'),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildGoalStat(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900)),
        Text(label, style: const TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildGlassDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.transparent,
      child: Stack(
        children: [
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
            child: Container(
              color: Colors.black.withValues(alpha: 0.7),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildDrawerHeader(),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      _buildDrawerItem(context, Icons.analytics_outlined, 'DAILY ANALYSIS', const ProgressView()),
                      _buildDrawerItem(context, Icons.fitness_center, 'WORKOUT STATION', const WorkoutTrackerView()),
                      _buildDrawerItem(context, Icons.restaurant_menu, 'MEAL ROUTINE', const MealView()),
                      _buildDrawerItem(context, Icons.task_alt_rounded, 'DAILY MISSIONS', const TasksView(), isNew: true),
                      _buildDrawerItem(context, Icons.explore_outlined, 'ELITE GYMS', const ExploreGymView()),
                      _buildDrawerItem(context, Icons.star_outline, 'MEMBERSHIP', const SubscriptionView()),
                      _buildDrawerItem(context, Icons.settings_outlined, 'SETTINGS', const Scaffold(body: Center(child: Text('Settings')))),
                      _buildLogoutButton(context),
                    ],
                  ),
                ),
                SizedBox(height: 100,)

              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerHeader() {
    return Container(
      padding: const EdgeInsets.all(30),
      alignment: Alignment.centerLeft,
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('MUSCLE', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900, letterSpacing: 4)),
          Text('POWER', style: TextStyle(color: Colors.red, fontSize: 24, fontWeight: FontWeight.w900, letterSpacing: 2)),
          SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context, IconData icon, String title, Widget destination, {bool isNew = false}) {
    return ListTile(
      onTap: () {
        Navigator.pop(context);
        Navigator.push(context, MaterialPageRoute(builder: (context) => destination));
      },
      leading: Icon(icon, color: Colors.white70, size: 22),
      title: Row(
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 1)),
          if (isNew) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(4)),
              child: const Text('NEW', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)),
            ),
          ]
        ],
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 8),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      child: TextButton.icon(
        onPressed: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const LoginView()),
            (route) => false,
          );
        },
        icon: const Icon(Icons.logout_rounded, color: Colors.red, size: 18),
        label: const Text('LOGOUT', style: TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 2)),
      ),
    );
  }

  Widget _buildProfileHeader(ProfileViewModel viewModel) {
    return Row(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              height: 90,
              width: 90,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                image: const DecorationImage(
                  image: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRS-83fDemTfOKUqUigqE92EvX_-hj239FrPJyXjxJtCjBIuvtryan-geWR&s=10'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(4)),
              child: Text('LVL ${viewModel.level}', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(viewModel.name, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
              Text(viewModel.title, style: const TextStyle(color: Colors.white38, fontSize: 13)),
              const SizedBox(height: 12),
              _buildSmallBtn('EDIT PROFILE', isPrimary: true),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildStatsGrid(ProfileViewModel viewModel) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.8,
      children: viewModel.stats.entries.map((e) => _buildStatBox(e.key, e.value)).toList(),
    );
  }

  Widget _buildStatBox(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF121212), borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
          const Spacer(),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(title, style: const TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5));
  }

  Widget _buildAchievement(String title, String subtitle, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: const Color(0xFF121212), borderRadius: BorderRadius.circular(20)),
        child: Column(
          children: [
            Icon(icon, color: Colors.red.withValues(alpha: 0.5), size: 30),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
            Text(subtitle, style: const TextStyle(color: Colors.white24, fontSize: 10)),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationSettings(ProfileViewModel viewModel) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xFF121212), borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          const Row(
            children: [
              Icon(Icons.notifications_none, color: Colors.white24),
              SizedBox(width: 16),
              const Text('NOTIFICATIONS', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 20),
          _buildSwitchRow('Workout Reminders', viewModel.workoutReminders, viewModel.toggleReminders),
          const SizedBox(height: 12),
          _buildSwitchRow('Progress Reports', viewModel.progressReports, viewModel.toggleReports),
        ],
      ),
    );
  }

  Widget _buildSwitchRow(String label, bool value, Function(bool) onChanged) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12)),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: Colors.red,
          activeTrackColor: Colors.red.withValues(alpha: 0.2),
          inactiveThumbColor: Colors.white24,
          inactiveTrackColor: Colors.white10,
        ),
      ],
    );
  }

  Widget _buildSmallBtn(String text, {bool isPrimary = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isPrimary ? Colors.red : Colors.white10,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
    );
  }
}

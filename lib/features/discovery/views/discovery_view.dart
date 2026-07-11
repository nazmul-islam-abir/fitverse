import 'package:flutter/material.dart';
import '../../../gym_portal/trainers/views/trainers_view.dart';
import '../../gyms/views/explore_gym_view.dart';

class DiscoveryView extends StatefulWidget {
  const DiscoveryView({super.key});

  @override
  State<DiscoveryView> createState() => _DiscoveryViewState();
}

class _DiscoveryViewState extends State<DiscoveryView> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('DISCOVERY HUB', style: TextStyle(fontSize: 16, letterSpacing: 4, fontWeight: FontWeight.w900)),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.red,
          labelColor: Colors.red,
          dividerColor: Colors.transparent, // Fix: explicitly remove the white line
          unselectedLabelColor: Colors.white38,
          labelStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2),
          tabs: const [
            Tab(text: 'NEARBY GYMS'), // Reordered
            Tab(text: 'COMMUNITY'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          ExploreGymView(), // Reordered
          TrainersView(),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'gym_details_view.dart';

class ExploreGymView extends StatelessWidget {
  const ExploreGymView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        _buildHeader(),
        _buildGymList(),
        const SliverToBoxAdapter(child: SizedBox(height: 100)),
      ],
    );
  }

  Widget _buildHeader() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('EXPLORE', style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.bold)),
            const Text('NEARBY GYMS', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
          ],
        ),
      ),
    );
  }

  Widget _buildGymList() {
    final List<Map<String, dynamic>> gyms = [
      {'name': 'TITANS FORGE', 'image': 'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=1000', 'distance': '0.8 miles away', 'rating': 4.9, 'price': '\$45/mo'},
      {'name': 'IRON VAULT', 'image': 'https://images.unsplash.com/photo-1540497077202-7c8a3999166f?q=80&w=1000', 'distance': '1.2 miles away', 'rating': 4.7, 'price': '\$35/mo'},
    ];

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) => _buildGymCard(context, gyms[index]),
          childCount: gyms.length,
        ),
      ),
    );
  }

  Widget _buildGymCard(BuildContext context, Map<String, dynamic> gym) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => GymDetailsView(gym: gym))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 25),
        decoration: BoxDecoration(color: const Color(0xFF121212), borderRadius: BorderRadius.circular(20)),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: Image.network(gym['image'], height: 180, width: double.infinity, fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(gym['name'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    Text(gym['distance'], style: const TextStyle(color: Colors.white38, fontSize: 12)),
                  ]),
                  Text(gym['price'], style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

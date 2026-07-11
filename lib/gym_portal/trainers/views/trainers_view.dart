import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/trainers_view_model.dart';
import '../models/trainer_models.dart';

class TrainersView extends StatelessWidget {
  const TrainersView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TrainersViewModel(),
      child: Consumer<TrainersViewModel>(
        builder: (context, viewModel, _) {
          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              _buildHeader(),
              _buildTopTrainers(viewModel),
              _buildFeed(viewModel),
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeader() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('COMMUNITY', style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.bold)),
            const Text('ELITE TRAINERS', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
          ],
        ),
      ),
    );
  }

  Widget _buildTopTrainers(TrainersViewModel viewModel) {
    return SliverToBoxAdapter(
      child: SizedBox(
        height: 140,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.only(left: 20),
          itemCount: viewModel.topTrainers.length,
          itemBuilder: (context, index) {
            final trainer = viewModel.topTrainers[index];
            return Container(
              width: 110,
              margin: const EdgeInsets.only(right: 15),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        radius: 35,

                        child: Padding(
                          padding: const EdgeInsets.all(2),
                          child: CircleAvatar(
                            radius: 33,
                            backgroundImage: NetworkImage(trainer.avatar),
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
                        child: const Icon(Icons.check, color: Colors.white, size: 10),
                      )
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(trainer.name.split(' ')[0], style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                  Text(trainer.specialty.split(' ')[0], style: const TextStyle(color: Colors.white38, fontSize: 10)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFeed(TrainersViewModel viewModel) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final post = viewModel.posts[index];
          return _buildPostCard(post);
        },
        childCount: viewModel.posts.length,
      ),
    );
  }

  Widget _buildPostCard(TrainerPost post) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(backgroundImage: NetworkImage(post.trainerAvatar)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(post.trainerName.toUpperCase(), style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    Text(post.timeAgo, style: const TextStyle(color: Colors.white38, fontSize: 10)),
                  ],
                ),
              ),
              IconButton(icon: const Icon(Icons.more_horiz, color: Colors.white38), onPressed: () {}),
            ],
          ),
          const SizedBox(height: 16),
          Text(post.content, style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.5)),
          if (post.image != null) ...[
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(post.image!, width: double.infinity, height: 200, fit: BoxFit.cover),
            ),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              _buildInteraction(Icons.favorite, '${post.likes}', Colors.red),
              const SizedBox(width: 20),
              _buildInteraction(Icons.chat_bubble_outline, '${post.comments}', Colors.white70),
              const Spacer(),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.withValues(alpha: 0.1),
                  foregroundColor: Colors.red,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: BorderSide(color: Colors.red.withValues(alpha: 0.2))),
                ),
                child: const Text('HIRE', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildInteraction(IconData icon, String count, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 6),
        Text(count, style: const TextStyle(color: Colors.white54, fontSize: 12)),
      ],
    );
  }
}

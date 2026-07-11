import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/marketplace_view_model.dart';
import '../models/marketplace_model.dart';

class MarketplaceView extends StatefulWidget {
  const MarketplaceView({super.key});

  @override
  State<MarketplaceView> createState() => _MarketplaceViewState();
}

class _MarketplaceViewState extends State<MarketplaceView> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MarketplaceViewModel(),
      child: Consumer<MarketplaceViewModel>(
        builder: (context, viewModel, _) {
          return Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
              title: const Text('SUPER MARKET', style: TextStyle(fontSize: 16, letterSpacing: 4, fontWeight: FontWeight.w900)),
              bottom: TabBar(
                controller: _tabController,
                indicatorColor: Colors.red,
                labelColor: Colors.red,
                dividerColor: Colors.transparent, // Fix: explicitly remove the white line
                unselectedLabelColor: Colors.white38,
                labelStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1),
                tabs: const [
                  Tab(text: 'FEED'),
                  Tab(text: 'SUPP LAB'),
                  Tab(text: 'BATTLE PLAN'),
                ],
              ),
            ),
            body: TabBarView(
              controller: _tabController,
              children: [
                _buildProductFeed(viewModel),
                _buildSupplementLab(viewModel),
                _buildGroceryPlan(viewModel),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductFeed(MarketplaceViewModel viewModel) {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: viewModel.productFeed.length + 1, // Add one for the bottom gap
      itemBuilder: (context, index) {
        if (index == viewModel.productFeed.length) {
          return const SizedBox(height: 120); // Fix: Add gap at the bottom for visibility
        }
        final post = viewModel.productFeed[index];
        return _buildProductCard(post);
      },
    );
  }

  Widget _buildProductCard(ProductPost post) {
    return Container(
      margin: const EdgeInsets.only(bottom: 25),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: post.isSponsored ? Colors.red.withValues(alpha: 0.3) : Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(backgroundImage: NetworkImage(post.brandLogo), radius: 18),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(post.brandName, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 1)),
                    if (post.isSponsored) const Text('SPONSORED', style: TextStyle(color: Colors.red, fontSize: 8, fontWeight: FontWeight.bold)),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_vert, color: Colors.white38),
              ],
            ),
          ),
          Image.network(post.image, height: 250, width: double.infinity, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(post.title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900)),
                    Text('\$${post.price}', style: const TextStyle(color: Colors.red, fontSize: 18, fontWeight: FontWeight.w900)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(post.description, style: const TextStyle(color: Colors.white54, fontSize: 12, height: 1.4)),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    child: const Text('BUY NOW', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 2)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSupplementLab(MarketplaceViewModel viewModel) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF121212),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.red.withValues(alpha: 0.2)),
            ),
            child: Column(
              children: [
                const Icon(Icons.biotech, color: Colors.red, size: 48),
                const SizedBox(height: 16),
                const Text('SUPPLEMENT SCIENTIST', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                const Text('Scan your bottles to optimize your daily stack based on clinical data.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white38, fontSize: 12)),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.qr_code_scanner,color: Colors.white,),
                  label: const Text('SCAN NEW BOTTLE',style: TextStyle(color: Colors.white),),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red, padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12)),
                )
              ],
            ),
          ),
          const SizedBox(height: 30),
          const Text('YOUR ACTIVE STACK', style: TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 2)),
          const SizedBox(height: 20),
          ...viewModel.activeStack.map((s) => _buildSuppCard(s)),
          const SizedBox(height: 100), // Existing gap
        ],
      ),
    );
  }

  Widget _buildSuppCard(SupplementStack s) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xFF121212), borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 14)),
                const SizedBox(height: 4),
                Text('Timing: ${s.timing}', style: const TextStyle(color: Colors.red, fontSize: 10, fontWeight: FontWeight.bold)),
                Text('Benefit: ${s.benefit}', style: const TextStyle(color: Colors.white38, fontSize: 11)),
              ],
            ),
          ),
          Column(
            children: [
              const Text('SCIENCE SCORE', style: TextStyle(color: Colors.white24, fontSize: 8, fontWeight: FontWeight.bold)),
              Text('${s.scienceScore}', style: TextStyle(color: s.scienceScore > 80 ? Colors.green : Colors.orange, fontSize: 24, fontWeight: FontWeight.w900)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildGroceryPlan(MarketplaceViewModel viewModel) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(24)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('WEEKLY BATTLE PLAN', style: TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
                  Text('ESTIMATED COST', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900)),
                ],
              ),
              Text('\$${viewModel.totalEstimatedCost.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: viewModel.shoppingList.length + 1, // Add one for the bottom gap
            itemBuilder: (context, index) {
              if (index == viewModel.shoppingList.length) {
                return const SizedBox(height: 120);
              }
              final item = viewModel.shoppingList[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF121212),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: item.isBought ? Colors.green.withValues(alpha: 0.3) : Colors.white10),
                ),
                child: Row(
                  children: [
                    Checkbox(
                      value: item.isBought,
                      activeColor: Colors.green,
                      onChanged: (_) => viewModel.toggleGrocery(index),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.name, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, decoration: item.isBought ? TextDecoration.lineThrough : null)),
                          Text('${item.quantity} | Aisle: ${item.aisle}', style: const TextStyle(color: Colors.white38, fontSize: 11)),
                        ],
                      ),
                    ),
                    Text('\$${item.estimatedPrice.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

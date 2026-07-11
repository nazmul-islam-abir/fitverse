import 'package:flutter/material.dart';
import '../models/marketplace_model.dart';

class MarketplaceViewModel extends ChangeNotifier {
  // Feed Data
  final List<ProductPost> productFeed = [
    ProductPost(
      brandName: 'OPTIMUM ELITE',
      brandLogo: 'https://img.magnific.com/free-photo/protein-gym_23-2151980058.jpg?semt=ais_hybrid&w=740&q=80',
      title: 'HYDRO-WHEY ISOLATE V2',
      description: 'The purest protein on the planet. 30g protein per scoop, 0g sugar. Built for extreme recovery.',
      image: 'https://img.magnific.com/free-photo/protein-gym_23-2151980058.jpg?semt=ais_hybrid&w=740&q=80',
      price: 64.99,
      rating: 4.9,
      isSponsored: true,
    ),
    ProductPost(
      brandName: 'ROGUE COMBAT',
      brandLogo: 'https://images.unsplash.com/photo-1540497077202-7c8a3999166f?q=80&w=100',
      title: 'STEEL GRIP LEVER BELT',
      description: 'Hand-crafted 13mm lever belt for maximum intra-abdominal pressure. LIFETIME WARRANTY.',
      image: 'https://t4.ftcdn.net/jpg/05/14/12/43/360_F_514124389_orkHaVz5PojbSa2tBqN5KHkmIWGBE3K4.jpg',
      price: 120.00,
      rating: 4.8,
    ),
  ];

  // Supplement Lab Data
  final List<SupplementStack> activeStack = [
    SupplementStack(
      name: 'Creatine Monohydrate',
      dosage: '5g',
      timing: 'Post-Workout (Immediate)',
      benefit: 'Maximum ATP Resynthesis',
      scienceScore: 98,
    ),
    SupplementStack(
      name: 'Pre-Workout (Stim-Heavy)',
      dosage: '1 scoop',
      timing: '15m Before Training',
      benefit: 'Vascularity & Focus',
      scienceScore: 72,
    ),
  ];

  // Grocery Battle Plan Data
  final List<GroceryItem> shoppingList = [
    GroceryItem(name: 'Chicken Breast', quantity: '2kg', aisle: 'MEAT & POULTRY', estimatedPrice: 22.00),
    GroceryItem(name: 'Sweet Potatoes', quantity: '3kg', aisle: 'PRODUCE', estimatedPrice: 8.50),
    GroceryItem(name: 'Greek Yogurt', quantity: '4 tubs', aisle: 'DAIRY', estimatedPrice: 12.00),
    GroceryItem(name: 'Spinach', quantity: '2 bags', aisle: 'PRODUCE', estimatedPrice: 5.00),
  ];

  void toggleGrocery(int index) {
    shoppingList[index].isBought = !shoppingList[index].isBought;
    notifyListeners();
  }

  double get totalEstimatedCost => shoppingList.fold(0, (sum, item) => sum + item.estimatedPrice);
}

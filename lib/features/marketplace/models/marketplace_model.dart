class ProductPost {
  final String brandName;
  final String brandLogo;
  final String title;
  final String description;
  final String image;
  final double price;
  final double rating;
  final bool isSponsored;

  ProductPost({
    required this.brandName,
    required this.brandLogo,
    required this.title,
    required this.description,
    required this.image,
    required this.price,
    required this.rating,
    this.isSponsored = false,
  });
}

class SupplementStack {
  final String name;
  final String dosage;
  final String timing;
  final String benefit;
  final int scienceScore; // 1-100

  SupplementStack({
    required this.name,
    required this.dosage,
    required this.timing,
    required this.benefit,
    required this.scienceScore,
  });
}

class GroceryItem {
  final String name;
  final String quantity;
  final String aisle;
  final double estimatedPrice;
  bool isBought;

  GroceryItem({
    required this.name,
    required this.quantity,
    required this.aisle,
    required this.estimatedPrice,
    this.isBought = false,
  });
}

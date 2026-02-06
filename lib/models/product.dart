class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double originalPrice;
  final double rating;
  final int reviewCount;
  final List<String> images;
  final List<String> colors;
  final List<String> sizes;
  final String sellerName;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.originalPrice,
    required this.rating,
    required this.reviewCount,
    required this.images,
    required this.colors,
    required this.sizes,
    required this.sellerName,
  });

  double get discountPercentage => ((originalPrice - price) / originalPrice) * 100;
}

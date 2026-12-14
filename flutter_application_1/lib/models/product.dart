class Product {
  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.imageUrl,
    this.rating = 4.9,
    this.label,
  });

  final String id;
  final String name;
  final String description;
  final int price;
  final String category;
  final String imageUrl;
  final double rating;
  final String? label;
}

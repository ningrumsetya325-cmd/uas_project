class ProductItem {
  final String id;
  final String name;
  final String category;
  final int price;
  final int stock;
  final int sold;
  final String trend;
  final double rating;
  final String image;
  final String description;

  const ProductItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.stock,
    required this.sold,
    required this.trend,
    required this.rating,
    required this.image,
    required this.description,
  });

  factory ProductItem.fromJson(Map<String, dynamic> json) {
    return ProductItem(
      id: json["id"],
      name: json["name"],
      category: json["category"],
      price: json["price"],
      stock: json["stock"],
      sold: json["sold"],
      trend: json["trend"],
      rating: (json["rating"] as num).toDouble(),
      image: json["image"],
      description: json["description"],
    );
  }
}
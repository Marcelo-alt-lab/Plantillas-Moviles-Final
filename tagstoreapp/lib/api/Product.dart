class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final List<String> tags;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.tags,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: int.tryParse(json['id'].toString()) ?? 0,
      title: json['title'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      image: json['thumbnail'] ?? '',
      tags: List<String>.from(json['tags'] ?? []),
    );
  }
}

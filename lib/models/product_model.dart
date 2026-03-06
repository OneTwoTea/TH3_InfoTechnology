class Product {
  final String title;
  final double price;
  final String thumbnail;
  final String description;

  Product({
    required this.title,
    required this.price,
    required this.thumbnail,
    required this.description,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      title: (json['title'] as String?)?.trim() ?? 'Untitled',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      thumbnail: (json['thumbnail'] as String?) ?? '',
      description: (json['description'] as String?)?.trim() ?? '',
    );
  }
}

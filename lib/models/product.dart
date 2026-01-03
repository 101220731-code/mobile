class Product {
  final String id;
  final String name;
  final double price;
  final String size;
  final String? description; // optional
  final String? imagePath; // optional, path to product image

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.size,
    this.description,
    this.imagePath,
  });
}

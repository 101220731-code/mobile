import 'product.dart';
import 'category.dart';

class Business {
  final String id;
  final String name;
  final CategoryType category;
  final List<Product> products;

  Business({
    required this.id,
    required this.name,
    required this.category,
    required this.products,
  });
}

import '../models/category.dart';

final List<Category> allCategories = [
  Category(
    type: CategoryType.foodandbeverages,
    title: 'Food & Beverages',
    iconPath: 'assets/images/food.png',
  ),
  Category(
    type: CategoryType.craftsandhandmade,
    title: 'Crafts & Handmade',
    iconPath: 'assets/images/crafts.png',
  ),
  Category(
    type: CategoryType.books,
    title: 'Books',
    iconPath: 'assets/images/books.png',
  ),
  Category(
    type: CategoryType.beautyandskincare,
    title: 'Beauty & Skincare',
    iconPath: 'assets/images/beauty.png',
  ),
  Category(
    type: CategoryType.mouneh,
    title: 'Mouneh',
    iconPath: 'assets/images/handmade.png',
  ),
];

import '../models/business.dart';
import '../models/category.dart';
import '../models/product.dart';

final List<Business> allBusinesses = [
  Business(
    id: 'b1',
    name: 'su tiramisu',
    category: CategoryType.foodandbeverages,
    products: [
      Product(
        id: 'p1',
        name: 'tiramisu cake',
        price: 25,
        size: 'medium',
        imagePath: 'assets/images/cake.png',
      ),
      Product(
        id: 'p3',
        name: 'tiramisu cup',
        price: 15,
        size: 'medium',
        imagePath: 'assets/images/cup.png',
      ),
      Product(
        id: 'p4',
        name: 'tiramisu bites',
        price: 3,
        size: 'small',
        imagePath: 'assets/images/bites.png',
      ),
      Product(
        id: 'p5',
        name: 'petite box (1 prs)',
        price: 4,
        size: 'small',
        imagePath: 'assets/images/petite.png',
      ),
      Product(
        id: 'p6',
        name: 'amore box (2 to 3 prs)',
        price: 7,
        size: 'medium',
        imagePath: 'assets/images/amore.png',
      ),
      Product(
        id: 'p7',
        name: 'mango su',
        price: 5,
        size: 'large',
        imagePath: 'assets/images/mango.png',
      ),
    ],
  ),
  Business(
    id: 'b2',
    name: 'timory',
    category: CategoryType.craftsandhandmade,
    products: [
      Product(id: 'p2', name: 'Scrapbook', price: 25, size: '20 to 30 pics'),
      Product(id: 'p3', name: 'timory cake', price: 20, size: '8 to 14 pics'),
    ],
  ),
  Business(
    id: 'b3',
    name: 'Rosella Castle',
    category: CategoryType.craftsandhandmade,
    products: [
      Product(id: 'p1', name: 'Sun package ()', price: 30, size: 'Standard'),
      Product(id: 'p2', name: 'plush', price: 40, size: 'Standard'),
      Product(id: 'p3', name: 'pouch', price: 12, size: 'Standard'),
    ],
  ),
  Business(
    id: 'b5',
    name: 'cakely',
    category: CategoryType.foodandbeverages,
    products: [
      Product(id: 'p1', name: 'Chocolate Cake', price: 30, size: 'Large'),
    ],
  ),

  Business(
    id: 'b6',
    name: 'mr.crepe',
    category: CategoryType.foodandbeverages,
    products: [
      Product(id: 'p1', name: 'Chocolate Cake', price: 30, size: 'Large'),
    ],
  ),

  Business(
    id: 'b7',
    name: 'coffee guide',
    category: CategoryType.foodandbeverages,
    products: [
      Product(id: 'p1', name: 'Chocolate Cake', price: 30, size: 'Large'),
    ],
  ),

  Business(
    id: 'b8',
    name: 'choco shake',
    category: CategoryType.foodandbeverages,
    products: [
      Product(id: 'p1', name: 'Chocolate Cake', price: 30, size: 'Large'),
    ],
  ),
];

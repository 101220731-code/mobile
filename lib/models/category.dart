enum CategoryType {
  foodandbeverages,
  craftsandhandmade,
  books,
  beautyandskincare,
  mouneh,
}

class Category {
  final CategoryType type;
  final String title;
  final String iconPath;

  const Category({
    required this.type,
    required this.title,
    required this.iconPath,
  });
}

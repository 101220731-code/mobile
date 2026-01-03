class CartItem {
  final String id; // Product ID
  final String name; // Product name
  final double price; // Product price
  final int quantity; // Quantity added to cart

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    required this.quantity,
  });

  // Convert CartItem to Map for database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'quantity': quantity,
    };
  }

  // Create CartItem from database Map
  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      id: map['id'],
      name: map['name'],
      price: map['price'],
      quantity: map['quantity'],
    );
  }
}

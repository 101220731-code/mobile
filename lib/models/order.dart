import 'dart:convert';
import 'cart.dart';

class Order {
  final String id; // Unique order ID
  final String customerName;
  final String phone;
  final String address;
  final double totalPrice;
  final List<CartItem> items; // List of items in the order

  Order({
    required this.id,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.totalPrice,
    required this.items,
  });

  // Convert Order to Map for database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'customerName': customerName,
      'phone': phone,
      'address': address,
      'totalPrice': totalPrice,
      'items': jsonEncode(items.map((i) => i.toMap()).toList()),
    };
  }

  // Create Order from Map
  factory Order.fromMap(Map<String, dynamic> map) {
    List<CartItem> orderItems = [];
    if (map['items'] != null) {
      List<dynamic> jsonList = jsonDecode(map['items']);
      orderItems = jsonList.map((item) => CartItem.fromMap(item)).toList();
    }

    return Order(
      id: map['id'] as String,
      customerName: map['customerName'] as String,
      phone: map['phone'] as String,
      address: map['address'] as String,
      totalPrice: map['totalPrice'] is int
          ? (map['totalPrice'] as int).toDouble()
          : map['totalPrice'] as double,
      items: orderItems,
    );
  }

  // Convert items list to JSON string (helper)
  static String itemsToJson(List<CartItem> items) {
    return jsonEncode(items.map((i) => i.toMap()).toList());
  }
}

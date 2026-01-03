import 'package:flutter/material.dart';
import '../models/cart.dart';

class CartItemCard extends StatelessWidget {
  final CartItem cartItem;
  final VoidCallback onRemove;

  const CartItemCard({
    super.key,
    required this.cartItem,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.brown,
          child: Text(
            cartItem.quantity.toString(),
            style: const TextStyle(color: Colors.white),
          ),
        ),
        title: Text(cartItem.name),
        subtitle: Text('\$${cartItem.price.toStringAsFixed(2)} each'),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onRemove, // calls the DB remove function from CartScreen
        ),
      ),
    );
  }
}

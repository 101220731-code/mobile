import 'package:flutter/material.dart';
import 'package:souqna/widgets/drawer.dart';
import '../db/database.dart';
import '../models/cart.dart';
import '../widgets/cartItemCard.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<CartItem> _cartItems = [];

  @override
  void initState() {
    super.initState();
    _loadCart();
  }

  Future<void> _loadCart() async {
    final items = await DBHelper.instance.getAllCartItems();
    setState(() => _cartItems = items);
  }

  Future<void> _removeItem(String id) async {
    await DBHelper.instance.deleteCartItem(id);
    await _loadCart();
  }

  double get totalPrice =>
      _cartItems.fold(0, (sum, item) => sum + item.price * item.quantity);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 245, 245, 215),
      appBar: AppBar(
          title: const Text(
            'Cart',
            style: TextStyle(
                color: Color.fromARGB(255, 245, 245, 215), fontSize: 18),
          ),
          backgroundColor: Colors.brown),
      drawer: const AppDrawer(),
      body: _cartItems.isEmpty
          ? const Center(child: Text('Cart is empty'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: _cartItems.length,
                    itemBuilder: (context, index) {
                      final item = _cartItems[index];
                      return CartItemCard(
                        cartItem: item,
                        onRemove: () => _removeItem(item.id),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.brown),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CheckoutScreen(cartItems: _cartItems),
                        ),
                      );
                    },
                    child: Text(
                      'Checkout (\$${totalPrice.toStringAsFixed(2)})',
                      style:
                          TextStyle(color: Color.fromARGB(255, 245, 245, 215)),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

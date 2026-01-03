import 'package:flutter/material.dart';
import 'package:souqna/widgets/drawer.dart';
import '../models/business.dart';
import '../models/cart.dart';
import '../widgets/productCard.dart';
import '../screens/cart_screen.dart';
import '../db/database.dart';

class BusinessDetailsScreen extends StatefulWidget {
  final Business business;

  const BusinessDetailsScreen({super.key, required this.business});

  @override
  State<BusinessDetailsScreen> createState() => _BusinessDetailsScreenState();
}

class _BusinessDetailsScreenState extends State<BusinessDetailsScreen> {
  Set<String> _cartProductIds = {};

  @override
  void initState() {
    super.initState();
    _loadCartProducts();
  }

  Future<void> _loadCartProducts() async {
    final cartItems = await DBHelper.instance.getAllCartItems();
    setState(() {
      _cartProductIds = cartItems.map((item) => item.id).toSet();
    });
  }

  Future<void> _addToCart(CartItem item) async {
    await DBHelper.instance.insertCartItem(item);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${item.name} added to cart!')),
    );
    await _loadCartProducts();
  }

  bool _isInCart(String productId) {
    return _cartProductIds.contains(productId);
  }

  @override
  Widget build(BuildContext context) {
    final products = widget.business.products;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 245, 245, 215),
      appBar: AppBar(
        title: Text(
          widget.business.name,
          style: const TextStyle(
              color: Color.fromARGB(255, 245, 245, 215), fontSize: 18),
        ),
        backgroundColor: Colors.brown,
      ),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 4,
                  crossAxisSpacing: 2,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, index) {
                  final product = products[index];
                  final cartItem = CartItem(
                    id: product.id,
                    name: product.name,
                    price: product.price,
                    quantity: 1,
                  );

                  return ProductCard(
                    product: product,
                    // Fix: wrap in a null-safe function
                    onAddToCart: _isInCart(product.id)
                        ? null
                        : () => _addToCart(cartItem),
                  );
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: 160,
              height: 40,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.brown),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  );
                  // Refresh cart after returning from CartScreen
                  _loadCartProducts();
                },
                child: const Text(
                  'Go to Cart',
                  style: TextStyle(color: Color.fromARGB(255, 245, 245, 215)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

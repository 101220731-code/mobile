import 'package:flutter/material.dart';
import 'package:souqna/screens/category_screen.dart';
import 'package:souqna/widgets/drawer.dart';
import '../models/cart.dart';
import '../models/user.dart';
import '../db/database.dart';

class CheckoutScreen extends StatefulWidget {
  final List<CartItem> cartItems;

  const CheckoutScreen({super.key, required this.cartItems});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  User? _currentUser;

  @override
  void initState() {
    super.initState();
    _loadCurrentUser();
  }

  Future<void> _loadCurrentUser() async {
    final user = await DBHelper.instance.getLastSignedInUser();
    if (user != null) {
      setState(() {
        _currentUser = user;
        _nameController.text = user.name;
        _phoneController.text = user.phone ?? '';
        _addressController.text = user.address ?? '';
      });
    }
  }

  Future<void> _placeOrder() async {
    if (!_formKey.currentState!.validate()) return;

    // Save order
    await DBHelper.instance.insertOrder(
      name: _nameController.text,
      phone: _phoneController.text,
      address: _addressController.text,
      items: widget.cartItems,
    );

    // Update user info (important!)
    if (_currentUser != null) {
      final updatedUser = User(
        name: _nameController.text,
        email: _currentUser!.email,
        password: _currentUser!.password,
        phone: _phoneController.text,
        address: _addressController.text,
      );

      await DBHelper.instance.insertOrUpdateUser(updatedUser);
    }

    await DBHelper.instance.clearCart();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Order placed successfully!')),
    );

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const CategoryScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 245, 245, 215),
      appBar: AppBar(
        title: const Text(
          'Checkout',
          style: TextStyle(
              color: Color.fromARGB(255, 245, 245, 215), fontSize: 18),
        ),
        backgroundColor: Colors.brown,
      ),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (val) =>
                    val == null || val.isEmpty ? 'Enter your name' : null,
              ),
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(labelText: 'Phone'),
                validator: (val) =>
                    val == null || val.isEmpty ? 'Enter your phone' : null,
              ),
              TextFormField(
                controller: _addressController,
                decoration: const InputDecoration(labelText: 'Address'),
                validator: (val) =>
                    val == null || val.isEmpty ? 'Enter your address' : null,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: 160,
                height: 40,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown,
                  ),
                  onPressed: _placeOrder,
                  child: const Text(
                    'Place Order',
                    style: TextStyle(
                      color: Color.fromARGB(255, 245, 245, 215),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

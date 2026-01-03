import 'package:flutter/material.dart';
import 'package:souqna/screens/signin_screen.dart';
import '../db/database.dart';
import '../models/user.dart';
// Make sure this import is correct

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  User? _user;
  List<Map<String, dynamic>> _orders = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserAndOrders();
  }

  Future<void> _loadUserAndOrders() async {
    try {
      final user = await DBHelper.instance.getUser();
      final orders = await DBHelper.instance.getAllOrders();

      // For each order, fetch the items
      List<Map<String, dynamic>> ordersWithItems = [];
      for (var order in orders) {
        final items = await DBHelper.instance.getOrderItems(order['id']);
        // Add items list to the order map
        ordersWithItems.add({
          ...order,
          'items': items,
        });
      }

      setState(() {
        _user = user;
        _orders = ordersWithItems;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading profile: $e')),
      );
    }
  }

  Future<void> _logout() async {
    await DBHelper.instance.clearUser(); // <-- Remove the last signed-in user
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => SignInScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_user == null) {
      return Scaffold(
        backgroundColor: const Color.fromARGB(255, 245, 245, 215),
        appBar: AppBar(
          title: const Text(
            'Profile',
            style: TextStyle(
                color: Color.fromARGB(255, 245, 245, 215), fontSize: 18),
          ),
          backgroundColor: Colors.brown,
        ),
        body: const Center(
          child: Text('No user data found'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.brown,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _info('Name', _user!.name),
            _info('Email', _user!.email),
            _info('Address', _user!.address ?? ''),
            const SizedBox(height: 20),
            const Text('Orders:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Expanded(
              child: _orders.isEmpty
                  ? const Center(child: Text('No orders yet'))
                  : ListView.builder(
                      itemCount: _orders.length,
                      itemBuilder: (context, index) {
                        final order = _orders[index];

                        // Get items count safely
                        final items = order['items'];
                        final itemCount = (items is List) ? items.length : 0;

                        // Parse order date
                        String orderDate = '';
                        if (order['date'] != null && order['date'] != '') {
                          final dt = DateTime.tryParse(order['date']);
                          if (dt != null) {
                            orderDate =
                                "${dt.day}/${dt.month}/${dt.year} ${dt.hour}:${dt.minute}";
                          }
                        }

                        // Return the widget
                        return Card(
                          child: ListTile(
                            title: Text('Order ID: ${order['id']}'),
                            subtitle: Text(
                                'Date: $orderDate\nItems count: $itemCount'),
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: _logout,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  foregroundColor: const Color.fromARGB(255, 245, 245, 215),
                  minimumSize: const Size(200, 50),
                ),
                child: const Text('Logout'),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _info(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(
        '$label: $value',
        style: const TextStyle(fontSize: 18),
      ),
    );
  }
}

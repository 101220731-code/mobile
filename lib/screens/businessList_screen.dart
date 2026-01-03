import 'package:flutter/material.dart';
import 'package:souqna/data/business_data.dart';
import 'package:souqna/data/category_data.dart';
import 'package:souqna/models/category.dart';
import 'package:souqna/screens/businessDetails_screen.dart';
import 'package:souqna/widgets/businessCard.dart';
import 'package:souqna/widgets/drawer.dart';

class BusinessListScreen extends StatelessWidget {
  final CategoryType category; // CategoryType sent from CategoryScreen

  const BusinessListScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    // Filter businesses by selected category
    final filteredBusinesses = allBusinesses
        .where((business) => business.category == category)
        .toList();

    // Get display title from category
    final categoryTitle =
        allCategories.firstWhere((cat) => cat.type == category).title;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 245, 245, 215),
      appBar: AppBar(
        title: Text(
          categoryTitle, // <-- now shows proper name
          style: const TextStyle(
              color: Color.fromARGB(255, 245, 245, 215), fontSize: 18),
        ),
        backgroundColor: Colors.brown,
      ),
      drawer: const AppDrawer(),
      body: filteredBusinesses.isEmpty
          ? const Center(
              child: Text(
                'No businesses found in this category',
                style: TextStyle(fontSize: 20, color: Colors.brown),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: filteredBusinesses.length,
              itemBuilder: (context, index) {
                final business = filteredBusinesses[index];
                return BusinessCard(
                  business: business,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            BusinessDetailsScreen(business: business),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}

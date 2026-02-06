import 'package:flutter/material.dart';
import 'package:testproject/theme.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {"name": "Electronics", "icon": Icons.devices},
      {"name": "Fashion", "icon": Icons.checkroom},
      {"name": "Home & Garden", "icon": Icons.home},
      {"name": "Beauty", "icon": Icons.face},
      {"name": "Sports", "icon": Icons.sports_soccer},
      {"name": "Toys", "icon": Icons.smart_toy},
      {"name": "Automotive", "icon": Icons.directions_car},
      {"name": "Groceries", "icon": Icons.local_grocery_store},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Categories", style: TextStyle(color: AbbruColors.textDark, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 100,
            color: Colors.grey[100],
            child: ListView.builder(
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return Container(
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
                  decoration: BoxDecoration(
                    color: index == 0 ? Colors.white : Colors.transparent,
                    border: index == 0 ? const Border(left: BorderSide(color: AbbruColors.primary, width: 4)) : null,
                  ),
                  child: Column(
                    children: [
                      Icon(categories[index]['icon'] as IconData, color: index == 0 ? AbbruColors.primary : Colors.grey),
                      const SizedBox(height: 8),
                      Text(
                        categories[index]['name'] as String,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: index == 0 ? FontWeight.bold : FontWeight.normal,
                          color: index == 0 ? AbbruColors.primary : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          // Content
          Expanded(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Popular in Electronics", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        childAspectRatio: 0.8,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                      ),
                      itemCount: 9,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            Container(
                              height: 60,
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Center(child: Icon(Icons.category_outlined, color: Colors.grey)),
                            ),
                            const SizedBox(height: 4),
                            const Text("Subcat", style: TextStyle(fontSize: 12)),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

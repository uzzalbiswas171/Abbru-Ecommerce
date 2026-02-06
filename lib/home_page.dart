import 'package:flutter/material.dart';
import 'package:testproject/theme.dart';
import 'package:testproject/models/product.dart';
import 'package:testproject/product_details_page.dart';
import 'package:testproject/cart_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock Data
    final mockProduct = Product(
      id: "1",
      name: "Wireless Noise Cancelling Earbuds",
      description: "Experience world-class noise cancellation and premium sound quality with the new Abbru SoundSync Pro. Features include 30-hour battery life, touch controls, and water resistance.",
      price: 1299.0,
      originalPrice: 2999.0,
      rating: 4.8,
      reviewCount: 1240,
      images: [],
      colors: ["Midnight Black", "Arctic White", "Ocean Blue"],
      sizes: ["Standard"],
      sellerName: "Abbru Official Store",
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
          ),
          child: const TextField(
            decoration: InputDecoration(
              hintText: 'Search in Abbru...',
              prefixIcon: Icon(Icons.search, color: AbbruColors.textLight),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 10),
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: AbbruColors.textDark),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: AbbruColors.textDark),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartPage())),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Banner
            Container(
              height: 180,
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AbbruColors.primary,
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [AbbruColors.primary, Color(0xFFFF8C00)],
                ),
              ),
              child: const Center(
                child: Text(
                  "MEGA SALE\nUP TO 70% OFF",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // Category Icons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 4,
                children: [
                  _categoryIcon(Icons.flash_on, "Flash Sale"),
                  _categoryIcon(Icons.shopping_bag, "Fashion"),
                  _categoryIcon(Icons.smartphone, "Tech"),
                  _categoryIcon(Icons.home, "Home"),
                  _categoryIcon(Icons.health_and_safety, "Beauty"),
                  _categoryIcon(Icons.sports_soccer, "Sports"),
                  _categoryIcon(Icons.toys, "Toys"),
                  _categoryIcon(Icons.more_horiz, "All"),
                ],
              ),
            ),

            // Flash Sale Section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Flash Sale",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AbbruColors.primary,
                    ),
                  ),
                  const Text(
                    "Ends in 02:45:12",
                    style: TextStyle(color: AbbruColors.textLight),
                  ),
                ],
              ),
            ),

            // Flash Sale Horizontal List
            SizedBox(
              height: 220,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 16),
                children: [
                  _productCard(context, mockProduct),
                  _productCard(context, mockProduct),
                  _productCard(context, mockProduct),
                ],
              ),
            ),

            // Trust Signals
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.symmetric(vertical: 20),
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _trustInfo(Icons.verified_user, "100% Genuine"),
                  _trustInfo(Icons.replay, "14 Days Return"),
                  _trustInfo(Icons.local_shipping, "Free Delivery"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _categoryIcon(IconData icon, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          backgroundColor: Colors.grey[100],
          child: Icon(icon, color: AbbruColors.secondary),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _productCard(BuildContext context, Product product) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ProductDetailsPage(product: product)),
      ),
      child: Container(
        width: 150,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: const Center(child: Icon(Icons.image, color: Colors.grey)),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Text("₹${product.price.toInt()}", style: const TextStyle(color: AbbruColors.primary, fontWeight: FontWeight.bold)),
                  Text("₹${product.originalPrice.toInt()}", style: const TextStyle(decoration: TextDecoration.lineThrough, color: AbbruColors.textLight, fontSize: 10)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _trustInfo(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AbbruColors.accent),
        const SizedBox(width: 4),
        Text(text, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

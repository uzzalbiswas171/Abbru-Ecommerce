import 'package:flutter/material.dart';
import 'package:testproject/theme.dart';

class OffersPage extends StatelessWidget {
  const OffersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Exclusive Offers",
          style: TextStyle(color: AbbruColors.textDark, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _offerBanner("Summer Splash Sale", "Up to 50% OFF", AbbruColors.primary),
          const SizedBox(height: 16),
          _offerBanner("Bank Offer", "10% Instant Discount on HDFC Cards", AbbruColors.secondary),
          const SizedBox(height: 16),
          _offerBanner("New User Special", "Flat ₹200 OFF on your first order", Colors.green),
          const SizedBox(height: 24),
          const Text("Hot Coupons", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          _couponItem("ABBRU100", "₹100 OFF on orders above ₹999"),
          _couponItem("FREESHIP", "Free Shipping on all orders"),
        ],
      ),
    );
  }

  Widget _offerBanner(String title, String subtitle, Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 16)),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: color),
            child: const Text("Claim Now"),
          ),
        ],
      ),
    );
  }

  Widget _couponItem(String code, String description) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(code, style: const TextStyle(fontWeight: FontWeight.bold, color: AbbruColors.primary)),
        subtitle: Text(description),
        trailing: TextButton(onPressed: () {}, child: const Text("COPY")),
      ),
    );
  }
}

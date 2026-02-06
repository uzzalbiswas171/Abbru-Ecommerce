import 'package:flutter/material.dart';
import 'package:testproject/theme.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AbbruColors.background,
      appBar: AppBar(
        title: const Text("My Account", style: TextStyle(color: AbbruColors.textDark, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: AbbruColors.textDark),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // User Header
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: AbbruColors.primary,
                    child: Icon(Icons.person, size: 50, color: Colors.white),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("John Doe", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const Text("john.doe@example.com", style: TextStyle(color: AbbruColors.textLight)),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: AbbruColors.secondary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          "Abbru Gold Member",
                          style: TextStyle(color: AbbruColors.secondary, fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // My Orders Section
            _buildSection(
              title: "My Orders",
              trailing: "View All",
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _orderStatusIcon(Icons.payment, "To Pay"),
                  _orderStatusIcon(Icons.inventory_2_outlined, "To Ship"),
                  _orderStatusIcon(Icons.local_shipping_outlined, "To Receive"),
                  _orderStatusIcon(Icons.rate_review_outlined, "To Review"),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // My Services Section
            _buildSection(
              title: "My Services",
              child: Column(
                children: [
                  _menuItem(Icons.favorite_border, "Wishlist", "12 Items"),
                  _menuItem(Icons.account_balance_wallet_outlined, "Abbru Wallet", "₹5,400.00"),
                  _menuItem(Icons.confirmation_number_outlined, "Vouchers", "5 Available"),
                  _menuItem(Icons.location_on_outlined, "Address Management", ""),
                  _menuItem(Icons.help_outline, "Help Center", ""),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pushReplacementNamed(context, '/'),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.red),
                    foregroundColor: Colors.red,
                  ),
                  child: const Text("LOGOUT"),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, String? trailing, required Widget child}) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                if (trailing != null)
                  Text(trailing, style: const TextStyle(color: AbbruColors.primary, fontSize: 14)),
              ],
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: child,
          ),
        ],
      ),
    );
  }

  Widget _orderStatusIcon(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: AbbruColors.textLight, size: 28),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12, color: AbbruColors.textDark)),
      ],
    );
  }

  Widget _menuItem(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Icon(icon, color: AbbruColors.secondary),
      title: Text(title),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (subtitle.isNotEmpty)
            Text(subtitle, style: const TextStyle(color: AbbruColors.textLight, fontSize: 12)),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
      onTap: () {},
    );
  }
}

import 'package:flutter/material.dart';
import 'package:testproject/theme.dart';

class SellerDashboard extends StatelessWidget {
  const SellerDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Seller Center", style: TextStyle(color: Colors.white)),
        backgroundColor: AbbruColors.secondary,
        actions: [
          IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: AbbruColors.secondary),
              accountName: Text("Abbru Official Store"),
              accountEmail: Text("seller@abbru.com"),
              currentAccountPicture: CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.store, color: AbbruColors.secondary)),
            ),
            _drawerItem(Icons.dashboard, "Dashboard"),
            _drawerItem(Icons.inventory, "Product Management"),
            _drawerItem(Icons.shopping_basket, "Orders"),
            _drawerItem(Icons.local_shipping, "Shipping Setup"),
            _drawerItem(Icons.campaign, "Promotions"),
            _drawerItem(Icons.account_balance_wallet, "Earnings & Payouts"),
            _drawerItem(Icons.analytics, "Analytics"),
            const Divider(),
            _drawerItem(Icons.logout, "Logout"),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Overview", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Row(
              children: [
                _statCard("Total Sales", "₹1,24,500", Icons.trending_up, Colors.green),
                _statCard("Orders", "142", Icons.shopping_cart, Colors.blue),
              ],
            ),
            Row(
              children: [
                _statCard("Pending", "12", Icons.timer, Colors.orange),
                _statCard("Rating", "4.8", Icons.star, Colors.amber),
              ],
            ),
            const SizedBox(height: 24),
            const Text("Recent Orders", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _orderTile("#ORD-7721", "Wireless Earbuds", "₹1,299", "Pending"),
            _orderTile("#ORD-7720", "Smart Watch", "₹3,499", "Shipped"),
            _orderTile("#ORD-7719", "Coffee Beans", "₹450", "Delivered"),
            const SizedBox(height: 24),
            const Text("Stock Alerts", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            _stockAlert("Premium Coffee Bean", 5),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: AbbruColors.primary,
        icon: const Icon(Icons.add),
        label: const Text("Add Product"),
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {},
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
        ),
        child: Column(
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _orderTile(String id, String item, String price, String status) {
    return Card(
      child: ListTile(
        title: Text(item),
        subtitle: Text("Order ID: $id | $price"),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: _getStatusColor(status).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(status, style: TextStyle(color: _getStatusColor(status), fontSize: 12, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case "Pending": return Colors.orange;
      case "Shipped": return Colors.blue;
      case "Delivered": return Colors.green;
      default: return Colors.grey;
    }
  }

  Widget _stockAlert(String name, int stock) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.red[50], borderRadius: BorderRadius.circular(8)),
      child: Row(
        children: [
          const Icon(Icons.warning, color: Colors.red),
          const SizedBox(width: 12),
          Text("Low Stock: $name ($stock left)", style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

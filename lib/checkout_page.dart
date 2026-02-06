import 'package:flutter/material.dart';
import 'package:testproject/theme.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  int _currentStep = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout", style: TextStyle(color: AbbruColors.textDark, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: AbbruColors.textDark),
      ),
      body: Stepper(
        type: StepperType.horizontal,
        currentStep: _currentStep,
        onStepContinue: () {
          if (_currentStep < 2) {
            setState(() => _currentStep += 1);
          } else {
            _showOrderSuccess(context);
          }
        },
        onStepCancel: () {
          if (_currentStep > 0) {
            setState(() => _currentStep -= 1);
          }
        },
        steps: [
          Step(
            title: const Text("Shipping"),
            isActive: _currentStep >= 0,
            content: Column(
              children: [
                _addressCard("Home", "123 Abbru Street, Tech City, 560001", true),
                const SizedBox(height: 16),
                _addressCard("Office", "456 Commerce Towers, Business Bay, 560002", false),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text("Add New Address"),
                ),
              ],
            ),
          ),
          Step(
            title: const Text("Payment"),
            isActive: _currentStep >= 1,
            content: Column(
              children: [
                _paymentOption("Abbru Wallet", "Balance: ₹5,400", Icons.account_balance_wallet, true),
                _paymentOption("Credit / Debit Card", "Visa, Mastercard, etc.", Icons.credit_card, false),
                _paymentOption("UPI / Net Banking", "GPay, PhonePe, Paytm", Icons.account_balance, false),
                _paymentOption("Cash on Delivery", "Pay when you receive", Icons.payments, false),
              ],
            ),
          ),
          Step(
            title: const Text("Review"),
            isActive: _currentStep >= 2,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Order Summary", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                const Divider(),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text("Items (2)"), Text("₹2,598")],
                ),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text("Shipping Fee"), Text("FREE")],
                ),
                const Divider(),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Total", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    Text("₹2,598", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AbbruColors.primary)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _addressCard(String title, String address, bool isSelected) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: isSelected ? AbbruColors.primary : Colors.grey[300]!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(isSelected ? Icons.radio_button_checked : Icons.radio_button_off, color: isSelected ? AbbruColors.primary : Colors.grey),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(address, style: const TextStyle(color: AbbruColors.textLight, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _paymentOption(String title, String subtitle, IconData icon, bool isSelected) {
    return ListTile(
      leading: Icon(icon, color: AbbruColors.secondary),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Icon(isSelected ? Icons.check_circle : Icons.circle_outlined, color: isSelected ? AbbruColors.primary : Colors.grey),
    );
  }

  void _showOrderSuccess(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: AbbruColors.accent, size: 80),
            const SizedBox(height: 24),
            const Text("Order Confirmed!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text("Your order #AB-99231 has been placed successfully.", textAlign: TextAlign.center),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pushReplacementNamed('/home');
              },
              child: const Text("CONTINUE SHOPPING"),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:testproject/database_helper.dart';
import 'package:testproject/models/product.dart';

class CartProvider with ChangeNotifier {
  List<Map<String, dynamic>> _items = [];
  List<Map<String, dynamic>> get items => _items;

  double get totalAmount {
    double total = 0.0;
    for (var item in _items) {
      total += (item['price'] * item['quantity']);
    }
    return total;
  }

  Future<void> fetchCartItems() async {
    _items = await DatabaseHelper().getCartItems();
    notifyListeners();
  }

  Future<void> addToCart(Product product) async {
    await DatabaseHelper().addToCart(product);
    await fetchCartItems();
  }

  Future<void> updateQuantity(String id, int currentQuantity, int change) async {
    int newQuantity = currentQuantity + change;
    if (newQuantity > 0) {
      await DatabaseHelper().updateQuantity(id, newQuantity);
    } else {
      await DatabaseHelper().removeFromCart(id);
    }
    await fetchCartItems();
  }

  Future<void> clearCart() async {
    await DatabaseHelper().clearCart();
    await fetchCartItems();
  }
}

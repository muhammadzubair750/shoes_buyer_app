import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:shoes_buyer_app/model/add_to_cart_model.dart';
import 'package:shoes_buyer_app/model/get_all_product_model.dart';
import 'package:shoes_buyer_app/services/apis/local/secure_storage_service.dart';

class CartProvider with ChangeNotifier {

  bool isLoading = false;

  List<CartItem> _items = [];

  List<CartItem> get items => _items;

  final String baseUrl = "https://shoes-shop-backend-practice-production.up.railway.app/api/user/cart";
  final String token = SecureStorageService.instance.toString(); // Replace with actual token

  // Add to cart
  Future<void> addToCart(Product product) async {
    // Check if product already in cart
    var existing = _items.indexWhere((item) => item.product.id == product.id);
    if (existing >= 0) {
      _items[existing].quantity += 1;
    } else {
      _items.add(CartItem(product: product, quantity: 1));
    }
    notifyListeners();


    // API call
    try {
      var response = await http.post(
        Uri.parse(baseUrl),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
        body: json.encode({"product": product.id, "quantity": 1}),
      );
      print("Add to Cart Response: ${response.body}");
    } catch (e) {
      print("Add to Cart Error: $e");
    }
  }

  // Remove item
  void removeItem(String productId) {
    _items.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  // Increment quantity
  void increment(String productId) {
    var index = _items.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      _items[index].quantity += 1;
      notifyListeners();
    }
  }

  // Decrement quantity
  void decrement(String productId) {
    var index = _items.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity -= 1;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  // Clear cart
  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  double get totalPrice {
    double total = 0;
    for (var item in _items) {
      total += (item.product.price?.toDouble() ?? 0) * item.quantity;
    }
    return total;
  }
}
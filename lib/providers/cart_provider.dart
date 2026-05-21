import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  List<CartItem> carts = [];

  void addToCart(Product product) {
    final index = carts.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index != -1) {
      carts[index].qty++;
    } else {
      carts.add(CartItem(product: product));
    }

    notifyListeners();
  }

  void removeCart(int index) {
    carts.removeAt(index);
    notifyListeners();
  }

  int get total {
    int result = 0;

    for (var item in carts) {
      result += item.subtotal;
    }

    return result;
  }

  void clearCart() {
    carts.clear();
    notifyListeners();
  }
}
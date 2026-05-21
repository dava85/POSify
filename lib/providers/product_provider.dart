import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/product.dart';

class ProductProvider extends ChangeNotifier {
  List<Product> products = [];

  Future<void> getAllProducts() async {
    products = await DatabaseHelper.instance.getProducts();
    notifyListeners();
  }

  Future<void> addProduct(Product product) async {
    await DatabaseHelper.instance.insertProduct(product);
    await getAllProducts();
  }

  Future<void> deleteProduct(int id) async {
    await DatabaseHelper.instance.deleteProduct(id);
    await getAllProducts();
  }
  Future<void> updateProduct(Product product) async {
    await DatabaseHelper.instance.updateProduct(product);

    await getAllProducts();
  }
}
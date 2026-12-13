import 'package:flutter/foundation.dart';

import 'product.dart';

class WishlistStore extends ChangeNotifier {
  WishlistStore._();

  static final WishlistStore instance = WishlistStore._();

  final List<Product> _products = [];

  List<Product> get products => List.unmodifiable(_products);

  bool contains(Product product) {
    return _products.any((savedProduct) => savedProduct.name == product.name);
  }

  void add(Product product) {
    if (contains(product)) return;

    _products.add(product);
    notifyListeners();
  }

  void remove(Product product) {
    final index = _products.indexWhere(
      (savedProduct) => savedProduct.name == product.name,
    );
    if (index == -1) return;

    _products.removeAt(index);
    notifyListeners();
  }

  void clear() {
    if (_products.isEmpty) return;

    _products.clear();
    notifyListeners();
  }
}

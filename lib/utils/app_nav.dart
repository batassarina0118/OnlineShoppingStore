import 'package:flutter/material.dart';
import '../view/home_view.dart';
import '../view/products_view.dart';

// One place that knows how to go Home -> Women -> Category.
class AppNav {
  static void _reset(BuildContext context, Widget page) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => page),
      (route) => false,
    );
  }

  static void toHome(BuildContext context) =>
      _reset(context, const HomeView());

  // "Women" = the page with all products
  static void toWomen(BuildContext context) =>
      _reset(context, const ProductsView());

  // e.g. "Dresses" = products filtered by that category
  static void toCategory(BuildContext context, String category) =>
      _reset(context, ProductsView(category: category));
}
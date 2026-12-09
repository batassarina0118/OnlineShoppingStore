import 'package:flutter/material.dart';
import '../../model/product.dart';

// Shows the product photo. If the product has no image yet,
// it shows a colored box with an icon instead.
class ProductImage extends StatelessWidget {
  final Product product;
  final Color? overrideColor;

  const ProductImage({super.key, required this.product, this.overrideColor});

  @override
  Widget build(BuildContext context) {
    if (product.image != null) {
      return Image.asset(
        product.image!,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      );
    }
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: overrideColor ?? product.color,
      child: const Center(
        child: Icon(Icons.checkroom, size: 48, color: Colors.white70),
      ),
    );
  }
}
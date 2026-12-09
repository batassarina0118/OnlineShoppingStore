import 'package:flutter/material.dart';

// A Product is just a bundle of information about one item.
class Product {
  final String name;
  final int price;
  final double rating;
  final int reviews;
  final Color color; // placeholder color used until you add a real image
  final String? image; // example: 'assets/images/dress.jpg' (optional)

  const Product({
    required this.name,
    required this.price,
    this.rating = 4.5,
    this.reviews = 100,
    required this.color,
    this.image,
  });
}

// Static (fake) data. Later, real data can come from an API instead.
const List<Product> sampleProducts = [
  Product(name: 'Floral Maxi Dress', price: 1999, rating: 4.6, reviews: 128, color: Color(0xFFEADBC8)),
  Product(name: 'Cotton Kurta Set', price: 1499, rating: 4.4, reviews: 96, color: Color(0xFFE3A9A0)),
  Product(name: 'Oversized Shirt', price: 1299, rating: 4.5, reviews: 110, color: Color(0xFFD9C7B0)),
  Product(name: 'Linen Top', price: 1099, rating: 4.3, reviews: 78, color: Color(0xFFB5C9A6)),
  Product(name: 'Tan Shoulder Bag', price: 1599, rating: 4.7, reviews: 63, color: Color(0xFFB98B63)),
  Product(name: 'Embroidered Kurta', price: 1799, rating: 4.5, reviews: 84, color: Color(0xFFEFE0CF)),
  Product(name: 'Basic Black Top', price: 899, rating: 4.2, reviews: 150, color: Color(0xFF8E8E8E)),
  Product(name: 'High Waist Jeans', price: 1699, rating: 4.4, reviews: 92, color: Color(0xFF9DB4CE)),
  Product(name: 'Trench Coat', price: 2499, rating: 4.8, reviews: 54, color: Color(0xFFD2B896)),
  Product(name: 'A-Line Kurta', price: 1399, rating: 4.3, reviews: 71, color: Color(0xFFA9BC95)),
];
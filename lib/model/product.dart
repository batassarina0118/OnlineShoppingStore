import 'package:flutter/material.dart';

// A Product is just a bundle of information about one item.
class Product {
  final String name;
  final int price;
  final double rating;
  final int reviews;
  final Color color; // placeholder color used if there is no image
  final String? image; // example: 'assets/images/dress.jpg'
  final String category; // Dresses, Tops, Bottoms, Kurtas, Outerwear, Bags...

  const Product({
    required this.name,
    required this.price,
    this.rating = 4.5,
    this.reviews = 100,
    required this.color,
    this.image,
    this.category = 'Dresses',
  });
}

// Static (fake) data. Later, real data can come from an API instead.
const List<Product> sampleProducts = [
  Product(
    name: 'Floral Maxi Dress',
    price: 1999,
    rating: 4.6,
    reviews: 128,
    color: Color(0xFFEADBC8),
    image: 'assets/images/floral_maxi_dress.jpg',
    category: 'Dresses',
  ),
  Product(
    name: 'Cotton Kurta Set',
    price: 1499,
    rating: 4.4,
    reviews: 96,
    color: Color(0xFFE3A9A0),
    image: 'assets/images/cotton_kurta_set.jpg',
    category: 'Kurtas',
  ),
  Product(
    name: 'Oversized Shirt',
    price: 1299,
    rating: 4.5,
    reviews: 110,
    color: Color(0xFFD9C7B0),
    image: 'assets/images/oversized_shirt.jpg',
    category: 'Tops',
  ),
  Product(
    name: 'Linen Top',
    price: 1099,
    rating: 4.3,
    reviews: 78,
    color: Color(0xFFB5C9A6),
    image: 'assets/images/linen_top.jpg',
    category: 'Tops',
  ),
  Product(
    name: 'Tan Shoulder Bag',
    price: 1599,
    rating: 4.7,
    reviews: 63,
    color: Color(0xFFB98B63),
    image: 'assets/images/tan_shoulder_bag.jpg',
    category: 'Bags',
  ),
  Product(
    name: 'Embroidered Kurta',
    price: 1799,
    rating: 4.5,
    reviews: 84,
    color: Color(0xFFEFE0CF),
    image: 'assets/images/embroidered_kurta.jpg',
    category: 'Kurtas',
  ),
  Product(
    name: 'Basic Black Top',
    price: 899,
    rating: 4.2,
    reviews: 150,
    color: Color(0xFF8E8E8E),
    image: 'assets/images/basic_black_top.jpg',
    category: 'Tops',
  ),
  Product(
    name: 'High Waist Jeans',
    price: 1699,
    rating: 4.4,
    reviews: 92,
    color: Color(0xFF9DB4CE),
    image: 'assets/images/high_waist_jeans.jpg',
    category: 'Bottoms',
  ),
  Product(
    name: 'Trench Coat',
    price: 2499,
    rating: 4.8,
    reviews: 54,
    color: Color(0xFFD2B896),
    image: 'assets/images/trench_coat.jpg',
    category: 'Outerwear',
  ),
  Product(
    name: 'A-Line Kurta',
    price: 1399,
    rating: 4.3,
    reviews: 71,
    color: Color(0xFFA9BC95),
    image: 'assets/images/a_line_kurta.jpg',
    category: 'Kurtas',
  ),
];
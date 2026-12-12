
import 'package:flutter/material.dart';
import 'package:online_shopping/view/cart_view.dart';
import 'package:online_shopping/view/home_view.dart';
import 'package:online_shopping/view/login_view.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Poshak',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF936B46),
        ),
        useMaterial3: true,
      ),
      home: const CartView(),
    );
  }
}

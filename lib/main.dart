import 'package:flutter/material.dart';
import 'view/home_view.dart';
import 'utils/app_colors.dart';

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
        useMaterial3: true,
        colorSchemeSeed: AppColors.brown,
      ),
      home: const HomeView(),
    );
  }
}
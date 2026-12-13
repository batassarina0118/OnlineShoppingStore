import 'dart:ui';
import 'package:flutter/material.dart';
<<<<<<< HEAD
//import 'package:online_shopping/view/cart_view.dart';
=======
import 'package:online_shopping/view/cart_view.dart';
import 'package:online_shopping/view/home_view.dart';
>>>>>>> main
import 'package:online_shopping/view/login_view.dart';
import 'view/home_view.dart';


void main() {
  runApp(const MyApp());
}

// Lets the lists be dragged with a mouse as well as a finger
class AppScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.stylus,
      };
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Poshak',
      scrollBehavior: AppScrollBehavior(),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF936B46),
        ),
        useMaterial3: true,
      ),
      home: const LoginView(),
    );
  }
}
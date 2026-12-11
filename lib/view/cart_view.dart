import 'package:flutter/material.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  static const Color backgroundColor = Color(0xFFFAF8F3);
  static const Color primaryColor = Color(0xFF936B46);
  static const Color textColor = Color(0xFF493722);
  static const Color lightBrown = Color(0xFFEDE3D5);

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:CartView.backgroundColor,
      appBar: AppBar(
        backgroundColor: const Color(0xFFF0E5D5),
        elevation: 0,
        title: const Row(
          children: [
            Icon(Icons.shopping_bag_outlined,
            color: CartView.textColor),
            SizedBox(width:10),
            Text("Poshak",style: TextStyle(
              color: CartView.textColor,
              fontSize:23,
              fontWeight: FontWeight.bold
            ),)


          ],
        ),
        actions: [
          Icon(Icons.notifications_none,color: CartView.textColor),
          SizedBox(width:18),
          CircleAvatar(
            radius: 17,
            backgroundColor: CartView.primaryColor,
            child:Text("S",
            style: TextStyle(color: Colors.white),
            ),
          ),
          SizedBox(width: 16,)
        ],
      ),
      body: SafeArea(child: SingleChildScrollView(
        padding: EdgeInsets.all(18),
        child:Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //cart Heading
            Row(
              children: [
                Icon(Icons.arrow_back,
                color: CartView.textColor,
                ),
                SizedBox(width: 12),
                Text('My Cart',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: CartView.textColor
                ),
                ),
              ],
            )
          ],
        )
      )),
    );
  }
}
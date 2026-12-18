import 'package:flutter/material.dart';

import 'notification_view.dart';

import 'package:online_shopping/view/checkout_view.dart';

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
  final TextEditingController _couponController = TextEditingController();
  bool _couponApplied = false;

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  void _applyCoupon() {
    String couponCode = _couponController.text.trim();

    if (couponCode.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a coupon code')),
      );
      return;
    }

    setState(() {
      _couponApplied = true;
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Coupon "$couponCode" applied')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CartView.backgroundColor,
      appBar: AppBar(
        backgroundColor: const Color(0xFFF0E5D5),
        elevation: 0,
        title: const Row(
          children: [
            Icon(Icons.checkroom_outlined, color: CartView.textColor),
            SizedBox(width: 10),
            Text(
              'Poshak',
              style: TextStyle(
                color: CartView.textColor,
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationView()),
              );
            },
            icon: Icon(Icons.notifications_none, color: CartView.textColor),
          ),
          SizedBox(width: 18),
          CircleAvatar(
            radius: 17,
            backgroundColor: CartView.primaryColor,
            child: Text('S', style: TextStyle(color: Colors.white)),
          ),
          SizedBox(width: 16),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'My Cart',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: CartView.textColor,
                    ),
                  ),
                  Spacer(),
                  Text(
                    '2 Items',
                    style: TextStyle(
                      fontSize: 14,
                      color: CartView.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 22),
              // Product 1
              _productCard(
                name: "Women's Summer Dress",
                color: 'White',
                size: 'M',
                price: 'Rs. 1,500',
                quantity: '1',
                icon: Icons.checkroom,
                imageColor: const Color(0xFFE8DED0),
              ),

              const SizedBox(height: 16),

              // Product Two
              _productCard(
                name: 'Casual Shirt',
                color: 'Black',
                size: 'L',
                price: 'Rs. 1,200',
                quantity: '2',
                icon: Icons.dry_cleaning_outlined,
                imageColor: const Color(0xFFD9D1C7),
              ),

              const SizedBox(height: 24),

              // Coupon section
              const Text(
                'Apply Coupon',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: CartView.textColor,
                ),
              ),
              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: CartView.lightBrown),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.local_offer_outlined,
                      color: CartView.primaryColor,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _couponController,
                        decoration: const InputDecoration(
                          hintText: 'Enter coupon code',
                          hintStyle: TextStyle(color: Colors.grey),
                          isDense: true,
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: _applyCoupon,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: CartView.primaryColor,
                        foregroundColor: Colors.white,
                        elevation: 0,
                      ),
                      child: const Text('Apply'),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Order summary
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: CartView.lightBrown),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Order Summary',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: CartView.textColor,
                      ),
                    ),
                    const SizedBox(height: 18),
                    _summaryRow('Subtotal', 'Rs. 3,900'),
                    const SizedBox(height: 12),
                    if (_couponApplied) ...[
                      _summaryRow('Coupon Discount', '- Rs. 40'),
                      const SizedBox(height: 12),
                    ],
                    _summaryRow('Shipping', 'Rs. 100'),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Divider(color: CartView.lightBrown),
                    ),
                    _summaryRow(
                      'Total',
                      _couponApplied ? 'Rs. 3,960' : 'Rs. 4,000',
                      isTotal: true,
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const CheckoutView(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: CartView.primaryColor,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Proceed to Checkout',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _productCard({
    required String name,
    required String color,
    required String size,
    required String price,
    required String quantity,
    required IconData icon,
    required Color imageColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: CartView.lightBrown),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product image placeholder
          Container(
            width: 95,
            height: 100,
            decoration: BoxDecoration(
              color: imageColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 42, color: CartView.primaryColor),
          ),

          const SizedBox(width: 12),

          // Product details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: CartView.textColor,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.delete_outline,
                      color: Colors.redAccent,
                      size: 20,
                    ),
                  ],
                ),
                const SizedBox(height: 7),
                Text(
                  'Color: $color  |  Size: $size',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: CartView.primaryColor,
                  ),
                ),
                const SizedBox(height: 8),

                // Quantity controls
                Row(
                  children: [
                    _quantityButton(Icons.remove),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        quantity,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: CartView.textColor,
                        ),
                      ),
                    ),
                    _quantityButton(Icons.add),
                    const Spacer(),
                    const Text(
                      'In Stock',
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _quantityButton(IconData icon) {
    return Container(
      width: 25,
      height: 25,
      decoration: BoxDecoration(
        color: CartView.lightBrown,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Icon(icon, size: 16, color: CartView.textColor),
    );
  }

  Widget _summaryRow(String label, String amount, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 17 : 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            color: CartView.textColor,
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            fontSize: isTotal ? 18 : 14,
            fontWeight: FontWeight.bold,
            color: isTotal ? CartView.primaryColor : CartView.textColor,
          ),
        ),
      ],
    );
  }
}

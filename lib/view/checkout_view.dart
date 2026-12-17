import 'package:flutter/material.dart';
import 'package:online_shopping/view/payment_page.dart';

import '../features/orders/models/order.dart';

class CheckoutView extends StatelessWidget {
  const CheckoutView({super.key, this.orderItems, this.address});

  final List<OrderItem>? orderItems;
  final ShippingAddress? address;

  static const Color background = Color(0xFFFAF8F3);
  static const Color brown = Color(0xFF936B46);
  static const Color darkBrown = Color(0xFF493722);
  static const Color lightBrown = Color(0xFFEDE3D5);
  static const Color borderColor = Color(0xFFE8DED0);

  static const List<OrderItem> defaultItems = [
    OrderItem(
      productId: 'summer-dress',
      name: "Women's Summer Sleeveless Dress",
      size: 'M',
      color: 'White',
      unitPrice: 1500,
      quantity: 1,
    ),
    OrderItem(
      productId: 'casual-shirt',
      name: 'Casual Shirt',
      size: 'L',
      color: 'Black',
      unitPrice: 1200,
      quantity: 2,
    ),
  ];

  ShippingAddress get checkoutAddress =>
      address ??
      const ShippingAddress(
        fullName: 'Samrina Prajapati',
        phone: '9801234567',
        province: 'Bagmati',
        district: 'Kathmandu',
        municipality: 'Kathmandu Metropolitan',
        street: 'Ward 3, Lazimpat',
      );

  List<OrderItem> get checkoutItems => orderItems ?? defaultItems;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(context),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(18),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 850),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // BACK BUTTON AND CHECKOUT TITLE
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                Navigator.maybePop(context);
                              },
                              icon: const Icon(
                                Icons.arrow_back,
                                color: darkBrown,
                                size: 21,
                              ),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              'Checkout',
                              style: TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.bold,
                                color: darkBrown,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 22),

                        // SHIPPING ADDRESS
                        _sectionTitle('1', 'Shipping Address'),

                        const SizedBox(height: 16),

                        _formCard(
                          child: Column(
                            children: [
                              const _CheckoutTextField(
                                label: 'Full Name *',
                                hint: 'Enter your full name',
                              ),

                              const SizedBox(height: 15),

                              const _CheckoutTextField(
                                label: 'Phone Number *',
                                hint: '+977 98XXXXXXXX',
                              ),

                              const SizedBox(height: 15),

                              LayoutBuilder(
                                builder: (context, constraints) {
                                  if (constraints.maxWidth < 450) {
                                    return const Column(
                                      children: [
                                        _CheckoutTextField(
                                          label: 'Province *',
                                          hint: 'Select Province',
                                          dropdown: true,
                                        ),
                                        SizedBox(height: 15),
                                        _CheckoutTextField(
                                          label: 'District *',
                                          hint: 'Select district',
                                          dropdown: true,
                                        ),
                                      ],
                                    );
                                  }

                                  return const Row(
                                    children: [
                                      Expanded(
                                        child: _CheckoutTextField(
                                          label: 'Province *',
                                          hint: 'Select Province',
                                          dropdown: true,
                                        ),
                                      ),
                                      SizedBox(width: 15),
                                      Expanded(
                                        child: _CheckoutTextField(
                                          label: 'District *',
                                          hint: 'Select district',
                                          dropdown: true,
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),

                              const SizedBox(height: 15),

                              LayoutBuilder(
                                builder: (context, constraints) {
                                  if (constraints.maxWidth < 450) {
                                    return const Column(
                                      children: [
                                        _CheckoutTextField(
                                          label: 'Municipality *',
                                          hint: 'Select municipality',
                                          dropdown: true,
                                        ),
                                        SizedBox(height: 15),
                                        _CheckoutTextField(
                                          label: 'Street Address *',
                                          hint:
                                              'House number, street, ward no.',
                                        ),
                                      ],
                                    );
                                  }

                                  return const Row(
                                    children: [
                                      Expanded(
                                        child: _CheckoutTextField(
                                          label: 'Municipality *',
                                          hint: 'Select municipality',
                                          dropdown: true,
                                        ),
                                      ),
                                      SizedBox(width: 15),
                                      Expanded(
                                        child: _CheckoutTextField(
                                          label: 'Street Address *',
                                          hint:
                                              'House number, street, ward no.',
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 28),

                        // ORDER SUMMARY
                        _sectionTitle('2', 'Order Summary'),

                        const SizedBox(height: 16),

                        _formCard(
                          child: Column(
                            children: [
                              const Row(
                                children: [
                                  Expanded(
                                    flex: 4,
                                    child: Text(
                                      'Product',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: darkBrown,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Text(
                                      'Price',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: darkBrown,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Qty',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: darkBrown,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Text(
                                      'Total',
                                      textAlign: TextAlign.end,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: darkBrown,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const Divider(height: 25),

                              for (
                                int i = 0;
                                i < checkoutItems.length;
                                i++
                              ) ...[
                                if (i > 0) const Divider(height: 20),
                                _ProductRow(
                                  name: checkoutItems[i].name,
                                  price:
                                      'Rs. ${checkoutItems[i].unitPrice.toInt()}',
                                  quantity: '${checkoutItems[i].quantity}',
                                  total:
                                      'Rs. ${checkoutItems[i].lineTotal.toInt()}',
                                ),
                              ],

                              const Divider(height: 25),

                              _priceRow(
                                'Subtotal',
                                'Rs. ${checkoutItems.fold<double>(0, (sum, item) => sum + item.lineTotal).toInt()}',
                              ),

                              const SizedBox(height: 9),

                              _priceRow('Shipping', 'Rs. 100'),

                              const Divider(height: 25),

                              _priceRow(
                                'Total',
                                'Rs. ${(checkoutItems.fold<double>(0, (sum, item) => sum + item.lineTotal) + 100).toInt()}',
                                bold: true,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 25),

                        // PROCEED TO PAYMENT BUTTON
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: () {
                              final total =
                                  checkoutItems.fold<double>(
                                    0,
                                    (sum, item) => sum + item.lineTotal,
                                  ) +
                                  100;
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => PaymentPage(
                                    totalAmount: 'Rs. ${total.toInt()}',
                                    orderItems: checkoutItems,
                                    address: checkoutAddress,
                                  ),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: brown,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(7),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Proceed to Payment',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Icon(Icons.arrow_forward, size: 18),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // POSHAK TOP HEADER

  Widget _buildTopBar(BuildContext context) {
    return Container(
      height: 62,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: const BoxDecoration(color: Color(0xFFF0E5D5)),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool showSearchBar = constraints.maxWidth > 500;

          return Row(
            children: [
              const Icon(Icons.checkroom_outlined, color: brown, size: 25),

              const SizedBox(width: 7),

              const Text(
                'Poshak',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: darkBrown,
                ),
              ),

              const Spacer(),

              // DESKTOP SEARCH BAR
              if (showSearchBar)
                SizedBox(
                  width: constraints.maxWidth * 0.32,
                  height: 36,
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search for clothes, brands...',
                      hintStyle: const TextStyle(fontSize: 11),
                      prefixIcon: const Icon(
                        Icons.search,
                        size: 18,
                        color: brown,
                      ),
                      filled: true,
                      fillColor: background,
                      contentPadding: EdgeInsets.zero,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                )
              // MOBILE SEARCH ICON
              else
                IconButton(
                  tooltip: 'Search',
                  onPressed: () {
                    _showSearchDialog(context);
                  },
                  icon: const Icon(Icons.search, color: brown, size: 25),
                ),

              const SizedBox(width: 8),

              // NOTIFICATION
              const Icon(Icons.notifications_none, color: brown, size: 24),

              const SizedBox(width: 16),

              // PROFILE
              const CircleAvatar(
                radius: 16,
                backgroundColor: brown,
                child: Text(
                  'S',
                  style: TextStyle(color: Colors.white, fontSize: 13),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // MOBILE SEARCH DIALOG

  void _showSearchDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: background,
          title: const Text(
            'Search Products',
            style: TextStyle(color: darkBrown),
          ),
          content: const TextField(
            autofocus: true,
            decoration: InputDecoration(
              hintText: 'Search for clothes, brands...',
              prefixIcon: Icon(Icons.search, color: brown),
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Close', style: TextStyle(color: brown)),
            ),
          ],
        );
      },
    );
  }

  // SECTION TITLE

  static Widget _sectionTitle(String number, String title) {
    return Row(
      children: [
        CircleAvatar(
          radius: 12,
          backgroundColor: brown,
          child: Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            color: darkBrown,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // FORM CARD

  static Widget _formCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: borderColor),
      ),
      child: child,
    );
  }

  // PRICE ROW

  static Widget _priceRow(String label, String amount, {bool bold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        SizedBox(
          width: 110,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: darkBrown,
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
        SizedBox(
          width: 110,
          child: Text(
            amount,
            textAlign: TextAlign.end,
            style: TextStyle(
              fontSize: 13,
              color: darkBrown,
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ],
    );
  }
}

// CHECKOUT TEXT FIELD

class _CheckoutTextField extends StatelessWidget {
  final String label;
  final String hint;
  final bool dropdown;

  const _CheckoutTextField({
    required this.label,
    required this.hint,
    this.dropdown = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: CheckoutView.darkBrown,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 7),

        SizedBox(
          height: 42,
          child: TextField(
            readOnly: dropdown,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.grey, fontSize: 11),
              suffixIcon: dropdown
                  ? const Icon(Icons.keyboard_arrow_down, size: 19)
                  : null,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              filled: true,
              fillColor: Colors.white,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: CheckoutView.borderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: CheckoutView.brown),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// PRODUCT ROW

class _ProductRow extends StatelessWidget {
  final String name;
  final String price;
  final String quantity;
  final String total;

  const _ProductRow({
    required this.name,
    required this.price,
    required this.quantity,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 4,
          child: Row(
            children: [
              Container(
                height: 42,
                width: 38,
                decoration: BoxDecoration(
                  color: CheckoutView.lightBrown,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: const Icon(
                  Icons.checkroom,
                  color: CheckoutView.brown,
                  size: 20,
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: Text(
                  name,
                  style: const TextStyle(
                    fontSize: 10,
                    color: CheckoutView.darkBrown,
                  ),
                ),
              ),
            ],
          ),
        ),

        Expanded(
          flex: 2,
          child: Text(
            price,
            style: const TextStyle(fontSize: 10, color: CheckoutView.darkBrown),
          ),
        ),

        Expanded(
          child: Text(
            quantity,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, color: CheckoutView.darkBrown),
          ),
        ),

        Expanded(
          flex: 2,
          child: Text(
            total,
            textAlign: TextAlign.end,
            style: const TextStyle(fontSize: 10, color: CheckoutView.darkBrown),
          ),
        ),
      ],
    );
  }
}

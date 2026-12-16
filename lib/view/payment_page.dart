import 'package:flutter/material.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key, this.totalAmount = 'Rs. 4000'});

  final String totalAmount;

  static const Color background = Color(0xFFFAF8F3);
  static const Color brown = Color(0xFF936B46);
  static const Color darkBrown = Color(0xFF493722);
  static const Color borderColor = Color(0xFFE8DED0);

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String _selectedMethod = 'eSewa';

  static const _methods = [
    ('eSewa', Icons.account_balance_wallet_outlined, Color(0xFF55A95A)),
    ('Khalti', Icons.account_balance_wallet_outlined, Color(0xFFD63855)),
    ('Fonepay', Icons.payment_outlined, Color(0xFFC94343)),
    ('Cash On Delivery', Icons.payments_outlined, PaymentPage.darkBrown),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PaymentPage.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(18),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 850),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              onPressed: () => Navigator.maybePop(context),
                              icon: const Icon(
                                Icons.arrow_back,
                                color: PaymentPage.darkBrown,
                              ),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              'Payment',
                              style: TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.bold,
                                color: PaymentPage.darkBrown,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        _sectionCard(
                          title: 'Select Payment Method',
                          icon: Icons.credit_card_outlined,
                          child: RadioGroup<String>(
                            groupValue: _selectedMethod,
                            onChanged: (value) {
                              if (value != null) {
                                setState(() => _selectedMethod = value);
                              }
                            },
                            child: Column(
                              children: _methods.map((method) {
                                final (name, icon, color) = method;
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 9),
                                  child: InkWell(
                                    onTap: () {
                                      setState(() => _selectedMethod = name);
                                    },
                                    borderRadius: BorderRadius.circular(8),
                                    child: Container(
                                      height: 49,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                      ),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: PaymentPage.borderColor,
                                        ),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Row(
                                        children: [
                                          Radio<String>(
                                            value: name,
                                            activeColor: PaymentPage.brown,
                                          ),
                                          Icon(icon, color: color, size: 22),
                                          const SizedBox(width: 14),
                                          Text(
                                            name,
                                            style: const TextStyle(
                                              color: PaymentPage.darkBrown,
                                              fontSize: 13,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        _sectionCard(
                          title: 'Payment Details',
                          icon: Icons.account_balance_wallet_outlined,
                          child: Column(
                            children: [
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 13,
                                  vertical: 15,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF5F0E9),
                                  borderRadius: BorderRadius.circular(7),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      'Total Amount',
                                      style: TextStyle(
                                        color: PaymentPage.darkBrown,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      widget.totalAmount,
                                      style: const TextStyle(
                                        color: PaymentPage.darkBrown,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 15),
                              SizedBox(
                                width: double.infinity,
                                height: 48,
                                child: ElevatedButton(
                                  onPressed: _showPaymentSuccess,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: PaymentPage.brown,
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
                                        'Confirm Payment',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Icon(Icons.arrow_forward, size: 18),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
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

  Widget _buildTopBar() {
    return Container(
      height: 62,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: const BoxDecoration(color: Color(0xFFF0E5D5)),
      child: Row(
        children: [
          const Icon(
            Icons.checkroom_outlined,
            color: PaymentPage.brown,
            size: 25,
          ),
          const SizedBox(width: 7),
          const Text(
            'Poshak',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: PaymentPage.darkBrown,
            ),
          ),
          const Spacer(),
          if (MediaQuery.sizeOf(context).width > 500) ...[
            SizedBox(
              width: MediaQuery.sizeOf(context).width * 0.3,
              height: 36,
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search for clothes, brands...',
                  hintStyle: const TextStyle(fontSize: 11),
                  prefixIcon: const Icon(
                    Icons.search,
                    size: 18,
                    color: PaymentPage.brown,
                  ),
                  filled: true,
                  fillColor: PaymentPage.background,
                  contentPadding: EdgeInsets.zero,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
          ],
          const Icon(
            Icons.notifications_none,
            color: PaymentPage.brown,
            size: 24,
          ),
          const SizedBox(width: 16),
          const CircleAvatar(
            radius: 16,
            backgroundColor: PaymentPage.brown,
            child: Text('S', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _sectionCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: PaymentPage.background,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: PaymentPage.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: PaymentPage.darkBrown, size: 18),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  color: PaymentPage.darkBrown,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          child,
        ],
      ),
    );
  }

  void _showPaymentSuccess() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: PaymentPage.background,
        icon: const Icon(
          Icons.check_circle,
          color: PaymentPage.brown,
          size: 42,
        ),
        title: const Text(
          'Payment Done',
          style: TextStyle(color: PaymentPage.darkBrown),
        ),
        content: const Text(
          'Your payment has been completed successfully.',
          textAlign: TextAlign.center,
          style: TextStyle(color: PaymentPage.darkBrown),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK', style: TextStyle(color: PaymentPage.brown)),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils/formatters.dart';
import '../controllers/order_controller.dart';
import '../../../view/home_view.dart';
import 'order_detail_page.dart';
import 'orders_page.dart';

class OrderConfirmationPage extends StatefulWidget {
  const OrderConfirmationPage({super.key, required this.orderId});
  final String orderId;

  @override
  State<OrderConfirmationPage> createState() => _OrderConfirmationPageState();
}

class _OrderConfirmationPageState extends State<OrderConfirmationPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.snackbar(
        'Order Confirmed',
        'Your order has been placed successfully.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = getOrderController();
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.check_circle, size: 96, color: scheme.primary),
                const SizedBox(height: 16),
                Text(
                  'Order Placed!',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Obx(() {
                  final order = controller.orderById(widget.orderId);
                  if (order == null) {
                    return const Text('Loading order details...');
                  }
                  return Column(
                    children: [
                      Text('Order #${order.orderNumber}'),
                      Text('Total: ${formatNpr(order.total)}'),
                      Text(
                        'Estimated delivery: '
                        '${formatDate(order.estimatedDelivery)}',
                      ),
                    ],
                  );
                }),
                const SizedBox(height: 32),
                FilledButton(
                  onPressed: () =>
                      Get.to(() => OrderDetailPage(orderId: widget.orderId)),
                  child: const Text('View Order'),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: () => Get.to(() => const OrdersPage()),
                  child: const Text('View Order History'),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: () => Get.offAll(() => const HomeView()),
                  child: const Text('Continue Shopping'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

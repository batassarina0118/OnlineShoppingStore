import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils/formatters.dart';
import '../controllers/order_controller.dart';
import '../models/order.dart';
import 'widgets/tracking_timeline.dart';

class OrderTrackingPage extends StatelessWidget {
  const OrderTrackingPage({super.key, required this.orderId});
  final String orderId;

  @override
  Widget build(BuildContext context) {
    final controller = getOrderController();

    return Scaffold(
      appBar: AppBar(title: const Text('Order Tracking')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.errorMessage.isNotEmpty) {
          return const Center(child: Text('Something went wrong.'));
        }

        final order = controller.orderById(orderId);
        if (order == null) {
          return const Center(child: Text('Order not found.'));
        }
        final theme = Theme.of(context);

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Order #${order.orderNumber}',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Text('Placed on ${formatDate(order.placedAt)}'),
            const SizedBox(height: 20),
            if (order.status == OrderStatus.cancelled)
              Card(
                color: theme.colorScheme.errorContainer,
                child: const ListTile(
                  leading: Icon(Icons.cancel_outlined),
                  title: Text('Order status update'),
                  subtitle: Text('This order was cancelled'),
                ),
              )
            else
              TrackingTimeline(order: order),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: const Icon(Icons.inventory_2_outlined),
                title: const Text('Current status'),
                subtitle: Text(order.status.message),
              ),
            ),
            if (order.status != OrderStatus.cancelled &&
                order.status != OrderStatus.delivered)
              Card(
                child: ListTile(
                  leading: const Icon(Icons.event_outlined),
                  title: const Text('Estimated delivery'),
                  subtitle: Text(formatDate(order.estimatedDelivery)),
                ),
              ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.place_outlined),
                title: const Text('Delivery address'),
                subtitle: Text(
                  '${order.address.fullName}\n${order.address.formatted}\n${order.address.phone}',
                ),
                isThreeLine: true,
              ),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Support chat coming soon.')),
              ),
              icon: const Icon(Icons.headset_mic_outlined),
              label: const Text('Contact Support'),
            ),
          ],
        );
      }),
    );
  }
}

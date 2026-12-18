import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils/formatters.dart';
import '../../notifications/data/mock_notification_repository.dart';
import '../../notifications/models/app_notification.dart';
import '../controllers/order_controller.dart';
import '../models/order.dart';
import 'widgets/cancel_order_dialog.dart';
import 'widgets/status_chip.dart';
import 'order_tracking_page.dart';
import 'orders_page.dart';

class OrderDetailPage extends StatelessWidget {
  const OrderDetailPage({super.key, required this.orderId});
  final String orderId;

  Future<void> _cancel(
    BuildContext context,
    OrderController controller,
    Order order,
  ) async {
    final reason = await showDialog<String>(
      context: context,
      builder: (_) => const CancelOrderDialog(),
    );
    if (reason == null) return;

    try {
      await controller.cancelOrder(order.id, reason: reason);
      await MockNotificationRepository.instance.add(
        AppNotification.orderStatusUpdate(
          orderId: order.id,
          orderNumber: order.orderNumber,
          statusLabel: 'Cancelled',
        ),
      );
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Order status update: Order cancelled')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.toString())));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = getOrderController();

    return Scaffold(
      appBar: AppBar(title: const Text('Order Details')),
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '#${order.orderNumber}',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                StatusChip(order.status),
              ],
            ),
            Text('Placed on ${formatDate(order.placedAt)}'),
            const SizedBox(height: 16),
            if (order.status == OrderStatus.cancelled)
              Card(
                color: theme.colorScheme.errorContainer,
                child: const ListTile(
                  leading: Icon(Icons.cancel_outlined),
                  title: Text('Order status update'),
                  subtitle: Text('Cancelled'),
                ),
              ),
            _Section(
              title: 'Items',
              child: Column(
                children: [
                  for (final item in order.items)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.checkroom),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.name),
                                Text(
                                  '${item.color} | ${item.size} | Qty ${item.quantity}',
                                  style: theme.textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          Text(formatNpr(item.lineTotal)),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            _Section(
              title: 'Delivery Address',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order.address.fullName,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(order.address.formatted),
                  Text(order.address.phone),
                ],
              ),
            ),
            _Section(
              title: 'Payment',
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(order.paymentMethod.label),
                  Text(order.isPaid ? 'Paid' : 'Pay on delivery'),
                ],
              ),
            ),
            _Section(
              title: 'Price Summary',
              child: Column(
                children: [
                  _row('Subtotal', formatNpr(order.subtotal)),
                  _row('Shipping', formatNpr(order.shippingCost)),
                  const Divider(),
                  _row('Total', formatNpr(order.total), bold: true),
                ],
              ),
            ),
            if (order.status == OrderStatus.cancelled &&
                order.cancelReason != null)
              _Section(
                title: 'Cancellation reason',
                child: Text(order.cancelReason!),
              ),
            const SizedBox(height: 8),
            if (order.status != OrderStatus.cancelled)
              FilledButton.icon(
                onPressed: () =>
                    Get.to(() => OrderTrackingPage(orderId: order.id)),
                icon: const Icon(Icons.local_shipping_outlined),
                label: const Text('Track Order'),
              ),
            if (order.canCancel) ...[
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: controller.isCancelling.value
                    ? null
                    : () => _cancel(context, controller, order),
                icon: const Icon(Icons.cancel_outlined),
                label: const Text('Cancel Order'),
              ),
            ],
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => Get.to(() => const OrdersPage()),
              icon: const Icon(Icons.receipt_long_outlined),
              label: const Text('View Order History'),
            ),
          ],
        );
      }),
    );
  }

  Widget _row(String l, String r, {bool bold = false}) {
    final style = TextStyle(
      fontWeight: bold ? FontWeight.w700 : FontWeight.normal,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(l, style: style),
          Text(r, style: style),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

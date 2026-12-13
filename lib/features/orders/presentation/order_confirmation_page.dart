import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/formatters.dart';
import '../providers/order_providers.dart';

class OrderConfirmationPage extends ConsumerWidget {
  const OrderConfirmationPage({super.key, required this.orderId});
  final String orderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final order = ref.watch(orderByIdProvider(orderId)).value;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.check_circle, size: 96, color: scheme.primary),
              const SizedBox(height: 16),
              Text('Order Placed!',
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 8),
              if (order != null) ...[
                Text('Order #${order.orderNumber}'),
                Text('Total: ${formatNpr(order.total)}'),
                Text(
                    'Estimated delivery: ${formatDate(order.estimatedDelivery)}'),
              ],
              const SizedBox(height: 32),
              FilledButton(
                onPressed: () => context.go('/orders/$orderId'),
                child: const Text('View Order'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () => context.go('/'),
                child: const Text('Continue Shopping'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
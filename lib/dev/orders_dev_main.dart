import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../features/orders/models/order.dart';
import '../features/orders/orders_routes.dart';
import '../features/orders/providers/order_providers.dart';

// TEMPORARY router for running the orders module alone.
final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (_, _) => const _DevHome()),
    ...orderRoutes,
  ],
);

void main() {
  runApp(
    ProviderScope(
      child: MaterialApp.router(
        title: 'Orders (dev)',
        routerConfig: _router,
        theme: ThemeData(
          colorSchemeSeed: const Color(0xFF936B46),
          useMaterial3: true,
        ),
      ),
    ),
  );
}

class _DevHome extends ConsumerWidget {
  const _DevHome();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Orders module (dev home)')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton(
              onPressed: () => context.push('/orders'),
              child: const Text('Open My Orders'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () async {
                final order = await ref.read(ordersProvider.notifier).place(
                      const PlaceOrderRequest(
                        items: [
                          OrderItem(
                            productId: 'dev1',
                            name: 'Test Kurta',
                            size: 'M',
                            color: 'Pink',
                            unitPrice: 1499,
                            quantity: 2,
                          ),
                        ],
                        address: ShippingAddress(
                          fullName: 'Test User',
                          phone: '9800000000',
                          province: 'Bagmati',
                          district: 'Kathmandu',
                          municipality: 'Kathmandu Metropolitan',
                          street: 'Ward 1',
                        ),
                        paymentMethod: PaymentMethod.cod,
                      ),
                    );
                if (context.mounted) {
                  context.go('/order-confirmation/${order.id}');
                }
              },
              child: const Text('Simulate: Place a test order'),
            ),
          ],
        ),
      ),
    );
  }
}
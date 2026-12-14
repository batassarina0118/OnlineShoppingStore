import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../features/orders/controllers/order_controller.dart';
import '../features/orders/models/order.dart';
import '../features/orders/orders_routes.dart';

// TEMPORARY router for running the orders module alone.
final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (_, _) => const _DevHome()),
    ...orderRoutes,
  ],
);

void main() {
  Get.put<OrderController>(OrderController(), permanent: true);
  runApp(
    GetMaterialApp.router(
      title: 'Orders (dev)',
      routeInformationProvider: _router.routeInformationProvider,
      routeInformationParser: _router.routeInformationParser,
      routerDelegate: _router.routerDelegate,
      backButtonDispatcher: _router.backButtonDispatcher,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF936B46),
        useMaterial3: true,
      ),
    ),
  );
}

class _DevHome extends StatelessWidget {
  const _DevHome();

  @override
  Widget build(BuildContext context) {
    final controller = getOrderController();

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
                final order = await controller.placeOrder(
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

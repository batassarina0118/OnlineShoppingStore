import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../features/notifications/models/app_notification.dart';
import '../features/notifications/notifications_routes.dart';
import '../features/notifications/presentation/widgets/notification_bell.dart';
import '../features/notifications/providers/notification_providers.dart';

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (_, _) => const _DevHome()),
    ...notificationRoutes,
    // Stand-in so tapping an order notification does not crash in dev.
    GoRoute(
      path: '/orders/:id',
      builder: (_, s) => Scaffold(
        appBar: AppBar(title: const Text('Order (dev stub)')),
        body: Center(child: Text('Order ${s.pathParameters['id']}')),
      ),
    ),
  ],
);

void main() {
  runApp(
    ProviderScope(
      child: MaterialApp.router(
        title: 'Notifications (dev)',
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
    final notifier = ref.read(notificationsProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications module (dev)'),
        actions: const [NotificationBell(), SizedBox(width: 16)],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            OutlinedButton(
              onPressed: () => notifier.add(AppNotification.orderConfirmation(
                orderId: 'o3',
                orderNumber: 'ORD-25455',
              )),
              child: const Text('Simulate: order placed'),
            ),
            OutlinedButton(
              onPressed: () => notifier.add(AppNotification.paymentConfirmation(
                orderId: 'o3',
                orderNumber: 'ORD-25455',
                method: 'Khalti',
                success: true,
              )),
              child: const Text('Simulate: payment success'),
            ),
            OutlinedButton(
              onPressed: () => notifier.add(AppNotification.orderStatusUpdate(
                orderId: 'o1',
                orderNumber: 'ORD-25391',
                statusLabel: 'Delivered',
              )),
              child: const Text('Simulate: order delivered'),
            ),
            OutlinedButton(
              onPressed: () => notifier.add(AppNotification.promotion(
                title: 'Weekend offer',
                message: 'Free shipping on orders above Rs. 3,000.',
              )),
              child: const Text('Simulate: promotion'),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.push('/notifications'),
              child: const Text('Open Notifications'),
            ),
          ],
        ),
      ),
    );
  }
}
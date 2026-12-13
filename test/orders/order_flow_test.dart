import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:online_shopping/features/orders/data/mock_order_repository.dart';
import 'package:online_shopping/features/orders/models/order.dart';
import 'package:online_shopping/features/orders/presentation/order_tracking_page.dart';
import 'package:online_shopping/features/orders/providers/order_providers.dart';

void main() {
  test('canCancel is true only before shipping', () async {
    final repo = MockOrderRepository(delay: Duration.zero);
    final orders = await repo.getOrders();
    final byId = {for (final o in orders) o.id: o};
    expect(byId['o3']!.canCancel, true); // placed
    expect(byId['o1']!.canCancel, false); // shipped
    expect(byId['o2']!.canCancel, false); // delivered
  });

  test('cancelled order stores its reason', () async {
    final repo = MockOrderRepository(delay: Duration.zero);
    final updated = await repo.cancelOrder('o3', reason: 'Ordered by mistake');
    expect(updated.cancelReason, 'Ordered by mistake');
    expect(updated.statusDates.containsKey(OrderStatus.cancelled), true);
  });

  testWidgets('tracking page shows all 4 steps', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          orderRepositoryProvider
              .overrideWithValue(MockOrderRepository(delay: Duration.zero)),
        ],
        child: const MaterialApp(home: OrderTrackingPage(orderId: 'o1')),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Order Placed'), findsOneWidget);
    expect(find.text('Packed'), findsOneWidget);
    expect(find.text('Shipped'), findsOneWidget);
    expect(find.text('Delivered'), findsOneWidget);
  });
}
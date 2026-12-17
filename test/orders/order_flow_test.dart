import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:online_shopping/features/orders/data/mock_order_repository.dart';
import 'package:online_shopping/features/orders/controllers/order_controller.dart';
import 'package:online_shopping/features/orders/models/order.dart';
import 'package:online_shopping/features/orders/presentation/order_tracking_page.dart';
import 'package:online_shopping/model/product.dart';
import 'package:online_shopping/view/product_detail_view.dart';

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

  test('controller places and cancels an order', () async {
    final controller = OrderController(
      repository: MockOrderRepository(delay: Duration.zero),
    );
    await controller.loadOrders();

    const request = PlaceOrderRequest(
      items: [
        OrderItem(
          productId: 'p',
          name: 'Test Shirt',
          size: 'M',
          color: 'Blue',
          unitPrice: 1200,
          quantity: 1,
        ),
      ],
      address: ShippingAddress(
        fullName: 'Test',
        phone: '9800000000',
        province: 'Bagmati',
        district: 'Kathmandu',
        municipality: 'KMC',
        street: 'Ward 1',
      ),
      paymentMethod: PaymentMethod.cod,
    );

    final placed = await controller.placeOrder(request);
    expect(controller.orderById(placed.id)?.status, OrderStatus.placed);

    await controller.cancelOrder(placed.id, reason: 'Ordered by mistake');
    expect(controller.orderById(placed.id)?.status, OrderStatus.cancelled);
  });

  testWidgets('tracking page shows all 4 steps', (tester) async {
    Get.reset();
    Get.put<OrderController>(
      OrderController(repository: MockOrderRepository(delay: Duration.zero)),
      permanent: true,
    );

    await tester.pumpWidget(
      const MaterialApp(home: OrderTrackingPage(orderId: 'o1')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Order Placed'), findsOneWidget);
    expect(find.text('Packed'), findsOneWidget);
    expect(find.text('Shipped'), findsOneWidget);
    expect(find.text('Delivered'), findsOneWidget);

    Get.reset();
  });

  testWidgets('buy now goes through checkout and payment', (tester) async {
    Get.reset();
    Get.put<OrderController>(
      OrderController(repository: MockOrderRepository(delay: Duration.zero)),
      permanent: true,
    );

    await tester.pumpWidget(
      GetMaterialApp(home: ProductDetailView(product: sampleProducts.first)),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Buy Now'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Buy Now'));
    await tester.pumpAndSettle();

    expect(find.text('Checkout'), findsOneWidget);

    await tester.ensureVisible(find.text('Proceed to Payment'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Proceed to Payment'));
    await tester.pumpAndSettle();

    expect(find.text('Payment'), findsOneWidget);

    await tester.ensureVisible(find.text('Confirm Payment'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm Payment'));
    await tester.pumpAndSettle();

    expect(find.text('Order Placed!'), findsOneWidget);
    expect(find.text('View Order History'), findsOneWidget);

    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    Get.reset();
  });
}

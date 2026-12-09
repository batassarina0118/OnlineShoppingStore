import 'package:flutter_test/flutter_test.dart';
import 'package:online_shopping/features/orders/data/mock_order_repository.dart';
import 'package:online_shopping/features/orders/models/order.dart';
void main() {
  late MockOrderRepository repo;
  const address = ShippingAddress(
    fullName: 'Test',
    phone: '9800000000',
    province: 'Bagmati',
    district: 'Kathmandu',
    municipality: 'KMC',
    street: 'Ward 1',
  );

  setUp(() => repo = MockOrderRepository(delay: Duration.zero));

  test('placeOrder calculates total with shipping', () async {
    final order = await repo.placeOrder(const PlaceOrderRequest(
      items: [
        OrderItem(
          productId: 'p',
          name: 'Shirt',
          size: 'L',
          color: 'Black',
          unitPrice: 1200,
          quantity: 2, imageUrl: 'https://example.com/shirt.jpg',
        ),
      ],
      address: address,
      paymentMethod: PaymentMethod.cod,
    ));
    expect(order.subtotal, 2400);
    expect(order.total, 2500);
    expect(order.status, OrderStatus.placed);
    expect(order.isPaid, false);
  });

  test('placeOrder with empty items throws', () {
    expect(
      () => repo.placeOrder(const PlaceOrderRequest(
        items: [],
        address: address,
        paymentMethod: PaymentMethod.cod,
      )),
      throwsArgumentError,
    );
  });

  test('can cancel a placed order', () async {
    final updated = await repo.cancelOrder('o3', reason: 'Ordered by mistake');
    expect(updated.status, OrderStatus.cancelled);
  });

  test('cannot cancel a delivered order', () {
    expect(() => repo.cancelOrder('o2'), throwsStateError);
  });
}
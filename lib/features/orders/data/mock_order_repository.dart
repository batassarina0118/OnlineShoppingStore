import '../models/order.dart';
import 'order_repository.dart';

class MockOrderRepository implements OrderRepository {
  MockOrderRepository({this.delay = const Duration(milliseconds: 700)});

  final Duration delay;

  static const _address = ShippingAddress(
    fullName: 'Samrina Prajapati',
    phone: '9801234567',
    province: 'Bagmati',
    district: 'Kathmandu',
    municipality: 'Kathmandu Metropolitan',
    street: 'Ward 3, Lazimpat',
  );

  final List<Order> _orders = [
    Order(
      id: 'o1',
      orderNumber: 'ORD-25391',
      items: const [
        OrderItem(
          productId: 'p1',
          name: "Women's Summer Sleeveless Dress",
          size: 'M',
          color: 'White',
          unitPrice: 1500,
          quantity: 1,
        ),
      ],
      address: _address,
      paymentMethod: PaymentMethod.khalti,
      isPaid: true,
      status: OrderStatus.shipped,
      placedAt: DateTime(2026, 9, 12),
      estimatedDelivery: DateTime(2026, 9, 15),
      shippingCost: 100,
      statusDates: {
        OrderStatus.placed: DateTime(2026, 9, 12),
        OrderStatus.packed: DateTime(2026, 9, 13),
        OrderStatus.shipped: DateTime(2026, 9, 14),
      },
    ),
    Order(
      id: 'o2',
      orderNumber: 'ORD-25102',
      items: const [
        OrderItem(
          productId: 'p2',
          name: 'Casual Shirt',
          size: 'L',
          color: 'Black',
          unitPrice: 1200,
          quantity: 2,
        ),
        OrderItem(
          productId: 'p3',
          name: 'Linen Top',
          size: 'S',
          color: 'Green',
          unitPrice: 1099,
          quantity: 1,
        ),
      ],
      address: _address,
      paymentMethod: PaymentMethod.cod,
      isPaid: false,
      status: OrderStatus.delivered,
      placedAt: DateTime(2026, 8, 28),
      estimatedDelivery: DateTime(2026, 8, 31),
      shippingCost: 100,
      statusDates: {
        OrderStatus.placed: DateTime(2026, 8, 28),
        OrderStatus.packed: DateTime(2026, 8, 29),
        OrderStatus.shipped: DateTime(2026, 8, 30),
        OrderStatus.delivered: DateTime(2026, 8, 31),
      },
    ),
    Order(
      id: 'o3',
      orderNumber: 'ORD-25455',
      items: const [
        OrderItem(
          productId: 'p4',
          name: 'Trench Coat',
          size: 'M',
          color: 'Beige',
          unitPrice: 2499,
          quantity: 1,
        ),
      ],
      address: _address,
      paymentMethod: PaymentMethod.esewa,
      isPaid: true,
      status: OrderStatus.placed,
      placedAt: DateTime(2026, 9, 16),
      estimatedDelivery: DateTime(2026, 9, 19),
      shippingCost: 100,
      statusDates: {OrderStatus.placed: DateTime(2026, 9, 16)},
    ),
  ];

  Future<void> _wait() => Future.delayed(delay);

  @override
  Future<List<Order>> getOrders() async {
    await _wait();
    final list = [..._orders]..sort((a, b) => b.placedAt.compareTo(a.placedAt));
    return list;
  }

  @override
  Future<Order> getOrder(String id) async {
    await _wait();
    return _orders.firstWhere((o) => o.id == id);
  }

  @override
  Future<Order> placeOrder(PlaceOrderRequest request) async {
    await _wait();
    if (request.items.isEmpty) {
      throw ArgumentError('Cannot place an order with no items.');
    }
    final now = DateTime.now();
    final order = Order(
      id: 'o${now.millisecondsSinceEpoch}',
      orderNumber: 'ORD-${25456 + _orders.length}',
      items: request.items,
      address: request.address,
      paymentMethod: request.paymentMethod,
      isPaid: request.paymentMethod != PaymentMethod.cod,
      status: OrderStatus.placed,
      placedAt: now,
      estimatedDelivery: now.add(const Duration(days: 3)),
      shippingCost: 100,
      statusDates: {OrderStatus.placed: now},
    );
    _orders.add(order);
    return order;
  }

  @override
  Future<Order> cancelOrder(String id, {String? reason}) async {
    await _wait();
    final index = _orders.indexWhere((o) => o.id == id);
    if (index == -1) throw StateError('Order not found.');
    final order = _orders[index];
    if (!order.canCancel) {
      throw StateError('This order can no longer be cancelled.');
    }
    final updated = order.copyWith(
      status: OrderStatus.cancelled,
      cancelReason: reason,
      statusDates: {...order.statusDates, OrderStatus.cancelled: DateTime.now()},
    );
    _orders[index] = updated;
    return updated;
  }
}

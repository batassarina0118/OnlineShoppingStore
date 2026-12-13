enum OrderStatus { placed, packed, shipped, delivered, cancelled }

extension OrderStatusX on OrderStatus {
  /// The 4 steps shown in the tracking timeline.
  static const trackingSteps = [
    OrderStatus.placed,
    OrderStatus.packed,
    OrderStatus.shipped,
    OrderStatus.delivered,
  ];

  String get label => switch (this) {
    OrderStatus.placed => 'Order Placed',
    OrderStatus.packed => 'Packed',
    OrderStatus.shipped => 'Shipped',
    OrderStatus.delivered => 'Delivered',
    OrderStatus.cancelled => 'Cancelled',
  };

  String get message => switch (this) {
    OrderStatus.placed => 'Your order has been placed successfully.',
    OrderStatus.packed => 'Your order has been packed and is ready to ship.',
    OrderStatus.shipped =>
      'Your order has been shipped and is on the way to your delivery address.',
    OrderStatus.delivered => 'Your order has been delivered.',
    OrderStatus.cancelled => 'This order was cancelled.',
  };
}

enum PaymentMethod { esewa, khalti, fonepay, cod }

extension PaymentMethodX on PaymentMethod {
  String get label => switch (this) {
    PaymentMethod.esewa => 'eSewa',
    PaymentMethod.khalti => 'Khalti',
    PaymentMethod.fonepay => 'Fonepay',
    PaymentMethod.cod => 'Cash on Delivery',
  };
}

class OrderItem {
  final String productId;
  final String name;
  final String imageUrl; // empty = show placeholder icon
  final String size;
  final String color;
  final double unitPrice;
  final int quantity;

  const OrderItem({
    required this.productId,
    required this.name,
    this.imageUrl = '',
    required this.size,
    required this.color,
    required this.unitPrice,
    required this.quantity,
  });

  double get lineTotal => unitPrice * quantity;
}

class ShippingAddress {
  final String fullName;
  final String phone;
  final String province;
  final String district;
  final String municipality;
  final String street;

  const ShippingAddress({
    required this.fullName,
    required this.phone,
    required this.province,
    required this.district,
    required this.municipality,
    required this.street,
  });

  String get formatted => '$street, $municipality, $district, $province';
}

/// What checkout sends when the user taps "Place Order".
class PlaceOrderRequest {
  final List<OrderItem> items;
  final ShippingAddress address;
  final PaymentMethod paymentMethod;

  const PlaceOrderRequest({
    required this.items,
    required this.address,
    required this.paymentMethod,
  });
}

class Order {
  final String id;
  final String orderNumber;
  final List<OrderItem> items;
  final ShippingAddress address;
  final PaymentMethod paymentMethod;
  final bool isPaid;
  final OrderStatus status;
  final DateTime placedAt;
  final DateTime estimatedDelivery;
  final double shippingCost;
  final Map<OrderStatus, DateTime> statusDates;
  final String? cancelReason;

  const Order({
    required this.id,
    required this.orderNumber,
    required this.items,
    required this.address,
    required this.paymentMethod,
    required this.isPaid,
    required this.status,
    required this.placedAt,
    required this.estimatedDelivery,
    required this.shippingCost,
    required this.statusDates,
    this.cancelReason,
  });

  double get subtotal => items.fold(0.0, (sum, i) => sum + i.lineTotal);
  double get total => subtotal + shippingCost;
  int get itemCount => items.fold(0, (sum, i) => sum + i.quantity);

  /// Business rule: customer can cancel only before it ships.
  bool get canCancel =>
      status == OrderStatus.placed || status == OrderStatus.packed;

  Order copyWith({
    OrderStatus? status,
    Map<OrderStatus, DateTime>? statusDates,
    String? cancelReason,
  }) => Order(
    id: id,
    orderNumber: orderNumber,
    items: items,
    address: address,
    paymentMethod: paymentMethod,
    isPaid: isPaid,
    status: status ?? this.status,
    placedAt: placedAt,
    estimatedDelivery: estimatedDelivery,
    shippingCost: shippingCost,
    statusDates: statusDates ?? this.statusDates,
    cancelReason: cancelReason ?? this.cancelReason,
  );
}

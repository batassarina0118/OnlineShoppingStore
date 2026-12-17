enum NotificationType {
  orderConfirmation,
  paymentConfirmation,
  orderStatusUpdate,
  promotion,
}

extension NotificationTypeX on NotificationType {
  String get label => switch (this) {
    NotificationType.orderConfirmation => 'Order confirmation',
    NotificationType.paymentConfirmation => 'Payment confirmation',
    NotificationType.orderStatusUpdate => 'Order update',
    NotificationType.promotion => 'Promotion',
  };
}

class AppNotification {
  final String id;
  final NotificationType type;
  final String title;
  final String message;
  final DateTime createdAt;
  final bool isRead;

  /// If set, tapping the notification opens the order detail page.
  final String? orderId;

  const AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.message,
    required this.createdAt,
    this.isRead = false,
    this.orderId,
  });

  AppNotification copyWith({bool? isRead}) => AppNotification(
    id: id,
    type: type,
    title: title,
    message: message,
    createdAt: createdAt,
    isRead: isRead ?? this.isRead,
    orderId: orderId,
  );

  static String _newId() => 'n${DateTime.now().microsecondsSinceEpoch}';

  // Factories other modules call. They take plain values,
  // so this module never imports the orders or payment modules.

  factory AppNotification.orderConfirmation({
    required String orderId,
    required String orderNumber,
  }) => AppNotification(
    id: _newId(),
    type: NotificationType.orderConfirmation,
    title: 'Order confirmed',
    message:
        'Your order #$orderNumber is confirmed and has been placed successfully.',
    createdAt: DateTime.now(),
    orderId: orderId,
  );

  factory AppNotification.paymentConfirmation({
    required String orderId,
    required String orderNumber,
    required String method,
    required bool success,
  }) => AppNotification(
    id: _newId(),
    type: NotificationType.paymentConfirmation,
    title: success ? 'Order confirmed' : 'Payment failed',
    message: success
        ? 'Payment received via $method. Order #$orderNumber is confirmed.'
        : 'Your $method payment for order #$orderNumber did not go through.',
    createdAt: DateTime.now(),
    orderId: orderId,
  );

  factory AppNotification.orderStatusUpdate({
    required String orderId,
    required String orderNumber,
    required String statusLabel,
  }) => AppNotification(
    id: _newId(),
    type: NotificationType.orderStatusUpdate,
    title: statusLabel == 'Cancelled'
        ? 'Order status update: Cancelled'
        : 'Order status update',
    message: statusLabel == 'Cancelled'
        ? 'Order #$orderNumber was cancelled.'
        : 'Order #$orderNumber is now: $statusLabel.',
    createdAt: DateTime.now(),
    orderId: orderId,
  );

  factory AppNotification.promotion({
    required String title,
    required String message,
  }) => AppNotification(
    id: _newId(),
    type: NotificationType.promotion,
    title: title,
    message: message,
    createdAt: DateTime.now(),
  );
}

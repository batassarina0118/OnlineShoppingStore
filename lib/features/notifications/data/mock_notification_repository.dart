import '../models/app_notification.dart';
import 'notification_repository.dart';

class MockNotificationRepository implements NotificationRepository {
  MockNotificationRepository({this.delay = const Duration(milliseconds: 500)});

  static final MockNotificationRepository instance =
      MockNotificationRepository();

  final Duration delay;

  final List<AppNotification> _items = [
    AppNotification(
      id: 'n1',
      type: NotificationType.orderStatusUpdate,
      title: 'Order Shipped',
      message: 'Order #ORD-25391 is now: Shipped.',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      orderId: 'o1',
    ),
    AppNotification(
      id: 'n2',
      type: NotificationType.paymentConfirmation,
      title: 'Payment received',
      message: 'We received your eSewa payment for order #ORD-25455.',
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      orderId: 'o3',
    ),
    AppNotification(
      id: 'n3',
      type: NotificationType.orderConfirmation,
      title: 'Order placed',
      message: 'Your order #ORD-25455 has been placed successfully.',
      createdAt: DateTime.now().subtract(const Duration(hours: 5, minutes: 2)),
      isRead: true,
      orderId: 'o3',
    ),
    AppNotification(
      id: 'n4',
      type: NotificationType.promotion,
      title: 'Dashain Sale',
      message: 'Up to 30% off on kurtas and festive wear. Limited time.',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  Future<void> _wait() => Future.delayed(delay);

  @override
  Future<List<AppNotification>> getAll() async {
    await _wait();
    final list = [..._items]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return list;
  }

  @override
  Future<void> add(AppNotification notification) async {
    _items.add(notification);
  }

  @override
  Future<void> markRead(String id) async {
    final i = _items.indexWhere((n) => n.id == id);
    if (i != -1) _items[i] = _items[i].copyWith(isRead: true);
  }

  @override
  Future<void> markAllRead() async {
    for (var i = 0; i < _items.length; i++) {
      _items[i] = _items[i].copyWith(isRead: true);
    }
  }

  @override
  Future<void> delete(String id) async {
    _items.removeWhere((n) => n.id == id);
  }
}

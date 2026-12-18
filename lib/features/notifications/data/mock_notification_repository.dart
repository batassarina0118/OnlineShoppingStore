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
      message: 'Your order #POS-2026-001 has been shipped and is on the way.',
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
      orderId: 'o1',
    ),
    AppNotification(
      id: 'n2',
      type: NotificationType.paymentConfirmation,
      title: 'Payment Received',
      message: 'We received your payment of Rs. 4000 via eSewa.',
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      orderId: 'o3',
    ),
    AppNotification(
      id: 'n3',
      type: NotificationType.orderConfirmation,
      title: 'Order Confirmed',
      message: 'Your order #POS-2026-001 has been placed successfully.',
      createdAt: DateTime.now().subtract(const Duration(minutes: 2)),
      orderId: 'o3',
    ),
    AppNotification(
      id: 'n4',
      type: NotificationType.promotion,
      title: 'Festive Offer',
      message: 'Use code POSHAK10 to get 10% off on your next order.',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    AppNotification(
      id: 'n5',
      type: NotificationType.orderStatusUpdate,
      title: 'Order Delivered',
      message: 'Your order #POS-2026-002 has been delivered. Enjoy!',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      isRead: true,
      orderId: 'o2',
    ),
    AppNotification(
      id: 'n6',
      type: NotificationType.promotion,
      title: 'New Arrivals',
      message: 'Fresh kurtas and dresses just landed. Check them out.',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      isRead: true,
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

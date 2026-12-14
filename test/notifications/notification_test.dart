import 'package:flutter_test/flutter_test.dart';
import 'package:online_shopping/features/notifications/data/mock_notification_repository.dart';
import 'package:online_shopping/features/notifications/models/app_notification.dart';

void main() {
  late MockNotificationRepository repo;
  setUp(() => repo = MockNotificationRepository(delay: Duration.zero));

  test('getAll returns newest first', () async {
    final list = await repo.getAll();
    expect(list.first.createdAt.isAfter(list.last.createdAt), true);
  });

  test('markRead marks one notification as read', () async {
    await repo.markRead('n1');
    final n = (await repo.getAll()).firstWhere((x) => x.id == 'n1');
    expect(n.isRead, true);
  });

  test('markAllRead leaves no unread', () async {
    await repo.markAllRead();
    final unread = (await repo.getAll()).where((n) => !n.isRead);
    expect(unread, isEmpty);
  });

  test('delete removes a notification', () async {
    await repo.delete('n4');
    final ids = (await repo.getAll()).map((n) => n.id);
    expect(ids.contains('n4'), false);
  });

  test('order confirmation factory links to the order', () {
    final n = AppNotification.orderConfirmation(
      orderId: 'o9',
      orderNumber: 'ORD-1',
    );
    expect(n.type, NotificationType.orderConfirmation);
    expect(n.orderId, 'o9');
    expect(n.isRead, false);
  });

  test('failed payment has a failure title', () {
    final n = AppNotification.paymentConfirmation(
      orderId: 'o9',
      orderNumber: 'ORD-1',
      method: 'eSewa',
      success: false,
    );
    expect(n.title, 'Payment failed');
  });
}
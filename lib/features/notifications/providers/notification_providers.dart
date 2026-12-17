import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/mock_notification_repository.dart';
import '../data/notification_repository.dart';
import '../models/app_notification.dart';

/// THE ONE LINE you change when the backend is ready.
final notificationRepositoryProvider = Provider<NotificationRepository>(
  (ref) => MockNotificationRepository.instance,
);

class NotificationsNotifier extends AsyncNotifier<List<AppNotification>> {
  NotificationRepository get _repo => ref.read(notificationRepositoryProvider);

  @override
  Future<List<AppNotification>> build() => _repo.getAll();

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  /// Other modules call this to create a notification.
  Future<void> add(AppNotification notification) async {
    final current = await future;
    await _repo.add(notification);
    state = AsyncData([notification, ...current]);
  }

  Future<void> markRead(String id) async {
    final current = await future;
    await _repo.markRead(id);
    state = AsyncData([
      for (final n in current)
        if (n.id == id) n.copyWith(isRead: true) else n,
    ]);
  }

  Future<void> markAllRead() async {
    final current = await future;
    await _repo.markAllRead();
    state = AsyncData([for (final n in current) n.copyWith(isRead: true)]);
  }

  Future<void> remove(String id) async {
    final current = await future;
    await _repo.delete(id);
    state = AsyncData([
      for (final n in current)
        if (n.id != id) n,
    ]);
  }
}

final notificationsProvider =
    AsyncNotifierProvider<NotificationsNotifier, List<AppNotification>>(
      NotificationsNotifier.new,
    );

final unreadCountProvider = Provider<int>((ref) {
  final list = ref.watch(notificationsProvider).value ?? const [];
  return list.where((n) => !n.isRead).length;
});

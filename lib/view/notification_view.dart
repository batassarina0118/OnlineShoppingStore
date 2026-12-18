import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/notifications/models/app_notification.dart';
import '../features/notifications/providers/notification_providers.dart';

enum NotificationFilter { all, orders, payments, offers }

class NotificationView extends ConsumerStatefulWidget {
  const NotificationView({super.key});

  @override
  ConsumerState<NotificationView> createState() => _NotificationViewState();
}

class _NotificationViewState extends ConsumerState<NotificationView> {
  NotificationFilter _selectedFilter = NotificationFilter.all;

  bool _matchesFilter(AppNotification notification) {
    switch (_selectedFilter) {
      case NotificationFilter.all:
        return true;
      case NotificationFilter.orders:
        return notification.type == NotificationType.orderConfirmation ||
            notification.type == NotificationType.orderStatusUpdate;
      case NotificationFilter.payments:
        return notification.type == NotificationType.paymentConfirmation;
      case NotificationFilter.offers:
        return notification.type == NotificationType.promotion;
    }
  }

  String _timeAgo(DateTime date) {
    final difference = DateTime.now().difference(date);
    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inMinutes < 60) return '${difference.inMinutes} min ago';
    if (difference.inHours < 24) return '${difference.inHours} h ago';
    if (difference.inDays < 7) return '${difference.inDays} days ago';
    return '${difference.inDays} days ago';
  }

  IconData _iconFor(NotificationType type) {
    switch (type) {
      case NotificationType.orderConfirmation:
        return Icons.shopping_bag_outlined;
      case NotificationType.paymentConfirmation:
        return Icons.account_balance_wallet_outlined;
      case NotificationType.orderStatusUpdate:
        return Icons.local_shipping_outlined;
      case NotificationType.promotion:
        return Icons.sell_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final notifications = ref.watch(notificationsProvider);
    final unreadCount = ref.watch(unreadCountProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF32251A),
        elevation: 0,
        scrolledUnderElevation: 0,
        titleSpacing: 4,
        title: const Text(
          'Notifications',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 21,
            color: Color(0xFF32251A),
          ),
        ),
        actions: [
          TextButton(
            onPressed: unreadCount == 0
                ? null
                : () => ref.read(notificationsProvider.notifier).markAllRead(),
            child: const Text(
              'Mark all read',
              style: TextStyle(
                color: Color(0xFF936B46),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            height: 58,
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 10),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final filter in NotificationFilter.values)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(switch (filter) {
                        NotificationFilter.all => 'All',
                        NotificationFilter.orders => 'Orders',
                        NotificationFilter.payments => 'Payments',
                        NotificationFilter.offers => 'Offers',
                      }),
                      selected: _selectedFilter == filter,
                      onSelected: (_) {
                        setState(() => _selectedFilter = filter);
                      },
                      selectedColor: const Color(0xFF936B46),
                      backgroundColor: const Color(0xFFF4F0EA),
                      side: BorderSide(
                        color: _selectedFilter == filter
                            ? const Color(0xFF936B46)
                            : const Color(0xFFE6DED2),
                      ),
                      labelStyle: TextStyle(
                        color: _selectedFilter == filter
                            ? Colors.white
                            : const Color(0xFF32251A),
                        fontWeight: FontWeight.w600,
                      ),
                      showCheckmark: false,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: notifications.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) =>
                  const Center(child: Text('Could not load notifications')),
              data: (allNotifications) {
                final items = allNotifications.where(_matchesFilter).toList();
                if (items.isEmpty) {
                  return const Center(child: Text('No notifications'));
                }

                return ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final notification = items[index];
                    return Dismissible(
                      key: ValueKey(notification.id),
                      direction: DismissDirection.endToStart,
                      onDismissed: (_) {
                        ref
                            .read(notificationsProvider.notifier)
                            .remove(notification.id);
                      },
                      background: Container(
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20),
                        color: const Color(0xFFB85C50),
                        child: const Icon(
                          Icons.delete_outline,
                          color: Colors.white,
                        ),
                      ),
                      child: InkWell(
                        onTap: () {
                          ref
                              .read(notificationsProvider.notifier)
                              .markRead(notification.id);
                        },
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          constraints: const BoxConstraints(minHeight: 96),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: notification.isRead
                                ? Colors.white
                                : const Color(0xFFF0E7DC),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: const Color(0xFFE8DED2)),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF3EAE0),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(
                                  _iconFor(notification.type),
                                  color: const Color(0xFFA26F3F),
                                  size: 23,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      notification.title,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF32251A),
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      notification.message,
                                      style: const TextStyle(
                                        height: 1.28,
                                        fontSize: 13,
                                        color: Color(0xFF756E65),
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      _timeAgo(notification.createdAt),
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF9A958C),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (!notification.isRead)
                                Container(
                                  margin: const EdgeInsets.only(
                                    left: 8,
                                    top: 8,
                                  ),
                                  width: 7,
                                  height: 7,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFA77A48),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

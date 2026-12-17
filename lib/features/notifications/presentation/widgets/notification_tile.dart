import 'package:flutter/material.dart';
import '../../models/app_notification.dart';

String timeAgo(DateTime d) {
  final diff = DateTime.now().difference(d);
  if (diff.inMinutes < 1) return 'Just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
  if (diff.inHours < 24) return '${diff.inHours} h ago';
  if (diff.inDays < 7) return '${diff.inDays} d ago';
  return '${d.day}/${d.month}/${d.year}';
}

IconData _iconFor(NotificationType t) => switch (t) {
      NotificationType.orderConfirmation => Icons.shopping_bag_outlined,
      NotificationType.paymentConfirmation => Icons.payments_outlined,
      NotificationType.orderStatusUpdate => Icons.local_shipping_outlined,
      NotificationType.promotion => Icons.local_offer_outlined,
    };

class NotificationTile extends StatelessWidget {
  const NotificationTile({
    super.key,
    required this.notification,
    required this.onTap,
  });

  final AppNotification notification;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unread = !notification.isRead;

    return Card(
      margin: EdgeInsets.zero,
      color: unread ? theme.colorScheme.primaryContainer.withValues(alpha: 0.35) : null,
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primaryContainer,
          child: Icon(_iconFor(notification.type),
              color: theme.colorScheme.onPrimaryContainer),
        ),
        title: Text(
          notification.title,
          style: TextStyle(
            fontWeight: unread ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(notification.message),
            const SizedBox(height: 4),
            Text(timeAgo(notification.createdAt),
                style: theme.textTheme.bodySmall),
          ],
        ),
        isThreeLine: true,
        trailing: unread
            ? Icon(Icons.circle, size: 10, color: theme.colorScheme.primary)
            : null,
      ),
    );
  }
}
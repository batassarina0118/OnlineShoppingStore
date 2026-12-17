import 'package:flutter/material.dart';
import '../../../../core/utils/formatters.dart';
import '../../models/order.dart';

class TrackingTimeline extends StatelessWidget {
  const TrackingTimeline({super.key, required this.order});
  final Order order;

  @override
  Widget build(BuildContext context) {
    final steps = OrderStatusX.trackingSteps;
    final currentIndex = steps.indexOf(order.status);

    return Column(
      children: [
        for (var i = 0; i < steps.length; i++)
          _TimelineTile(
            label: steps[i].label,
            date: order.statusDates[steps[i]],
            isDone: i <= currentIndex,
            isCurrent: i == currentIndex,
            isLast: i == steps.length - 1,
          ),
      ],
    );
  }
}

class _TimelineTile extends StatelessWidget {
  const _TimelineTile({
    required this.label,
    required this.date,
    required this.isDone,
    required this.isCurrent,
    required this.isLast,
  });

  final String label;
  final DateTime? date;
  final bool isDone;
  final bool isCurrent;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = isDone ? scheme.primary : scheme.outlineVariant;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 32,
            child: Column(
              children: [
                Container(
                  width: isCurrent ? 24 : 18,
                  height: isCurrent ? 24 : 18,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isDone ? color : Colors.transparent,
                    border: Border.all(color: color, width: 2),
                  ),
                  child: isDone
                      ? Icon(Icons.check, size: 12, color: scheme.onPrimary)
                      : null,
                ),
                if (!isLast) Expanded(child: Container(width: 2, color: color)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontWeight:
                          isCurrent ? FontWeight.w700 : FontWeight.w500,
                      color: isDone ? null : scheme.outline,
                    ),
                  ),
                  if (date != null)
                    Text(formatDate(date!),
                        style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

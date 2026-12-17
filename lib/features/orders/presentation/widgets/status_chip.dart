import 'package:flutter/material.dart';
import '../../models/order.dart';

class StatusChip extends StatelessWidget {
  const StatusChip(this.status, {super.key});
  final OrderStatus status;

  // Semantic status colors. Ask the lead to move these into the theme later.
  Color get _color => switch (status) {
        OrderStatus.delivered => Colors.green.shade700,
        OrderStatus.cancelled => Colors.red.shade700,
        OrderStatus.shipped => Colors.blue.shade700,
        _ => Colors.orange.shade800,
      };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          color: _color,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}

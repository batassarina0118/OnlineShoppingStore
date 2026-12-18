import 'package:flutter/material.dart';

import 'admin_drawer.dart';
import 'admin_theme.dart';

enum PaymentStatus { pending, paid, refunded }

class _PaymentRecord {
  final String id;
  final String customer;
  final String detail;
  final String date;
  final int amount;
  PaymentStatus status;

  _PaymentRecord({
    required this.id,
    required this.customer,
    required this.detail,
    required this.date,
    required this.amount,
    required this.status,
  });
}

class PaymentManagementView extends StatefulWidget {
  const PaymentManagementView({super.key});

  @override
  State<PaymentManagementView> createState() => _PaymentManagementViewState();
}

class _PaymentManagementViewState extends State<PaymentManagementView> {
  PaymentStatus? _filter;

  final List<_PaymentRecord> _payments = [
    _PaymentRecord(
      id: 'ORD-25391',
      customer: 'Samrina Prajwal',
      detail: 'eSewa',
      date: '2026-12-12',
      amount: 1600,
      status: PaymentStatus.paid,
    ),
    _PaymentRecord(
      id: 'ORD-25390',
      customer: 'Kripa Dongol',
      detail: 'Cash on Delivery',
      date: '2026-12-11',
      amount: 4000,
      status: PaymentStatus.pending,
    ),
    _PaymentRecord(
      id: 'ORD-25388',
      customer: 'Kripa Bista',
      detail: 'eSewa',
      date: '2026-12-08',
      amount: 5800,
      status: PaymentStatus.paid,
    ),
    _PaymentRecord(
      id: 'ORD-25387',
      customer: 'Sahana Karki',
      detail: 'Cash on Delivery',
      date: '2026-12-06',
      amount: 2600,
      status: PaymentStatus.refunded,
    ),
  ];

  int get _collected => _payments
      .where((payment) => payment.status == PaymentStatus.paid)
      .fold(0, (sum, payment) => sum + payment.amount);

  int get _awaiting => _payments
      .where((payment) => payment.status == PaymentStatus.pending)
      .fold(0, (sum, payment) => sum + payment.amount);

  int get _refunded => _payments
      .where((payment) => payment.status == PaymentStatus.refunded)
      .fold(0, (sum, payment) => sum + payment.amount);

  List<_PaymentRecord> get _shown => _filter == null
      ? List<_PaymentRecord>.of(_payments)
      : _payments.where((payment) => payment.status == _filter).toList();

  String _statusLabel(PaymentStatus status) {
    switch (status) {
      case PaymentStatus.pending:
        return 'Pending';
      case PaymentStatus.paid:
        return 'Paid';
      case PaymentStatus.refunded:
        return 'Refunded';
    }
  }

  Color _statusColor(PaymentStatus status) {
    switch (status) {
      case PaymentStatus.pending:
        return const Color(0xFFB87963);
      case PaymentStatus.paid:
        return const Color(0xFF5E7A64);
      case PaymentStatus.refunded:
        return const Color(0xFF8B5A2B);
    }
  }

  Widget _summaryCard({
    required IconData icon,
    required String label,
    required int amount,
  }) {
    return SizedBox(
      width: 160,
      height: 150,
      child: Card(
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: kAdminBrown,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: Colors.white, size: 18),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: const TextStyle(color: Colors.black54, fontSize: 12),
              ),
              const SizedBox(height: 3),
              Text(
                'NPR ${_formatAmount(amount)}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _filterChip(String label, PaymentStatus? status) {
    final selected = _filter == status;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      selectedColor: const Color(0xFFFFE7DF),
      side: BorderSide(
        color: selected ? const Color(0xFFF1A99A) : const Color(0xFFE0CDBF),
      ),
      labelStyle: TextStyle(
        color: selected ? const Color(0xFFB35F4A) : Colors.black87,
        fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
        fontSize: 13,
      ),
      avatar: selected
          ? const Icon(Icons.check, size: 16, color: Color(0xFFB35F4A))
          : null,
      onSelected: (_) => setState(() => _filter = status),
    );
  }

  String _formatAmount(int amount) {
    final text = amount.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < text.length; i++) {
      final position = text.length - i;
      if (i > 0 && position % 3 == 0) buffer.write(',');
      buffer.write(text[i]);
    }
    return buffer.toString();
  }

  Widget _statusBadge(PaymentStatus status) {
    final color = _statusColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: status == PaymentStatus.pending
            ? const Color(0xFFF2C8B8)
            : status == PaymentStatus.paid
            ? const Color(0xFFE2EEE5)
            : const Color(0xFFEFE1D7),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        _statusLabel(status),
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _paymentCard(_PaymentRecord payment) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Color(0xFFE8CFC2)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        payment.id,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${payment.customer} \u2022 ${payment.detail}',
                        style: const TextStyle(
                          color: Colors.black87,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Order ${payment.status == PaymentStatus.pending
                            ? 'pending'
                            : payment.status == PaymentStatus.paid
                            ? 'paid'
                            : 'refunded'} \u2022 ${payment.date}',
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'NPR ${_formatAmount(payment.amount)}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    _statusBadge(payment.status),
                  ],
                ),
              ],
            ),
            if (payment.status != PaymentStatus.refunded) ...[
              const SizedBox(height: 8),
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: kAdminBrown,
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: () {
                  setState(() {
                    payment.status = payment.status == PaymentStatus.pending
                        ? PaymentStatus.paid
                        : PaymentStatus.refunded;
                  });
                },
                child: Text(
                  payment.status == PaymentStatus.pending
                      ? 'Mark as paid'
                      : 'Mark as refunded',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kAdminCream,
      drawer: const AdminDrawer(current: 'Payments'),
      appBar: AppBar(
        backgroundColor: kAdminCream,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        leadingWidth: 48,
        title: const Text(
          'Payments',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            children: [
              const Text(
                'Payment Management',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Track payments and refunds for each order.',
                style: TextStyle(color: Colors.black54, fontSize: 12),
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _summaryCard(
                    icon: Icons.check_circle_outline,
                    label: 'Collected',
                    amount: _collected,
                  ),
                  _summaryCard(
                    icon: Icons.schedule,
                    label: 'Awaiting payment',
                    amount: _awaiting,
                  ),
                  _summaryCard(
                    icon: Icons.undo,
                    label: 'Total refunded',
                    amount: _refunded,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _filterChip('All', null),
                    const SizedBox(width: 8),
                    _filterChip('Pending', PaymentStatus.pending),
                    const SizedBox(width: 8),
                    _filterChip('Paid', PaymentStatus.paid),
                    const SizedBox(width: 8),
                    _filterChip('Refunded', PaymentStatus.refunded),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              if (_shown.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 60),
                  child: Center(child: Text('No payments found')),
                )
              else
                for (final payment in _shown) _paymentCard(payment),
            ],
          ),
        ),
      ),
    );
  }
}

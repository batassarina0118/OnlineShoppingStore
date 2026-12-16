import 'package:flutter/material.dart';
import '../../model/admin_order_model.dart';
import 'admin_drawer.dart';
import 'admin_theme.dart';
import 'manage_orders_view.dart'; // for orderStatusColor

class ReportsView extends StatelessWidget {
  const ReportsView({super.key});

  static const List<String> _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  Widget _statCard({
    required IconData icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: color.withValues(alpha: 0.15),
              child: Icon(icon, color: color, size: 20),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                Text(label,
                    style:
                        const TextStyle(fontSize: 12, color: Colors.black54)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _section(String title, List<Widget> children) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  // One table row: first column wide, the rest on the right
  Widget _tableRow(List<String> cells, {bool header = false}) {
    final style = TextStyle(
      fontSize: 13,
      fontWeight: header ? FontWeight.bold : FontWeight.normal,
      color: header ? Colors.black54 : Colors.black87,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(flex: 3, child: Text(cells[0], style: style)),
          for (int i = 1; i < cells.length; i++)
            Expanded(
              flex: 2,
              child: Text(cells[i], style: style, textAlign: TextAlign.right),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final orders = AdminOrders.all;

    // Sales only count orders that are shipped or delivered
    final counted =
        orders.where((o) => o.status != OrderStatus.pending).toList();
    final totalSales = counted.fold<double>(0, (s, o) => s + o.total);
    final avgOrder = counted.isEmpty ? 0.0 : totalSales / counted.length;
    final pendingCount =
        orders.where((o) => o.status == OrderStatus.pending).length;
    final deliveredCount =
        orders.where((o) => o.status == OrderStatus.delivered).length;

    // Top products by quantity sold
    final Map<String, int> qtyByProduct = {};
    final Map<String, double> salesByProduct = {};
    for (final o in counted) {
      for (final i in o.items) {
        qtyByProduct[i.name] = (qtyByProduct[i.name] ?? 0) + i.qty;
        salesByProduct[i.name] = (salesByProduct[i.name] ?? 0) + i.total;
      }
    }
    final top = qtyByProduct.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    // Sales by month (key "2026-12" so it sorts correctly)
    final Map<String, double> monthSales = {};
    final Map<String, int> monthOrders = {};
    for (final o in counted) {
      final key =
          '${o.date.year}-${o.date.month.toString().padLeft(2, '0')}';
      monthSales[key] = (monthSales[key] ?? 0) + o.total;
      monthOrders[key] = (monthOrders[key] ?? 0) + 1;
    }
    final monthKeys = monthSales.keys.toList()
      ..sort((a, b) => b.compareTo(a)); // newest first

    return Scaffold(
      backgroundColor: kAdminCream,
      drawer: const AdminDrawer(current: 'Reports'),
      appBar: AppBar(
        backgroundColor: kAdminCream,
        elevation: 0,
        iconTheme: const IconThemeData(color: kAdminBrown),
        title: const Text('Sales & Order Reports',
            style: TextStyle(color: kAdminBrown, fontWeight: FontWeight.bold)),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Summary cards
              LayoutBuilder(
                builder: (context, c) {
                  final cols = c.maxWidth > 600 ? 3 : 2;
                  return GridView.count(
                    crossAxisCount: cols,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: cols == 3 ? 1.7 : 1.35,
                    children: [
                      _statCard(
                        icon: Icons.payments_outlined,
                        value: 'Rs. ${AdminOrders.money(totalSales)}',
                        label: 'Total Sales',
                        color: Colors.green,
                      ),
                      _statCard(
                        icon: Icons.receipt_long_outlined,
                        value: '${orders.length}',
                        label: 'Total Orders',
                        color: kAdminBrown,
                      ),
                      _statCard(
                        icon: Icons.trending_up,
                        value: 'Rs. ${AdminOrders.money(avgOrder)}',
                        label: 'Average Order',
                        color: Colors.indigo,
                      ),
                      _statCard(
                        icon: Icons.hourglass_bottom,
                        value: '$pendingCount',
                        label: 'Pending Orders',
                        color: Colors.orange,
                      ),
                      _statCard(
                        icon: Icons.check_circle_outline,
                        value: '$deliveredCount',
                        label: 'Delivered Orders',
                        color: Colors.teal,
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),

              // Orders by status
              _section('Orders by Status', [
                for (final s in OrderStatus.values)
                  Builder(builder: (context) {
                    final list = orders.where((o) => o.status == s).toList();
                    final amount =
                        list.fold<double>(0, (sum, o) => sum + o.total);
                    final fraction =
                        orders.isEmpty ? 0.0 : list.length / orders.length;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text('${s.label} (${list.length})',
                                    style: const TextStyle(fontSize: 13)),
                              ),
                              Text('Rs. ${AdminOrders.money(amount)}',
                                  style: const TextStyle(fontSize: 13)),
                            ],
                          ),
                          const SizedBox(height: 6),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: LinearProgressIndicator(
                              value: fraction,
                              minHeight: 8,
                              color: orderStatusColor(s),
                              backgroundColor: Colors.black12,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
              ]),

              // Top selling products
              _section('Top Selling Products', [
                _tableRow(['Product', 'Qty', 'Sales'], header: true),
                const Divider(height: 1),
                if (top.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text('No sales yet'),
                  ),
                for (final e in top.take(5))
                  _tableRow([
                    e.key,
                    '${e.value}',
                    'Rs. ${AdminOrders.money(salesByProduct[e.key] ?? 0)}',
                  ]),
              ]),

              // Sales by month
              _section('Sales by Month', [
                _tableRow(['Month', 'Orders', 'Sales'], header: true),
                const Divider(height: 1),
                if (monthKeys.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text('No sales yet'),
                  ),
                for (final k in monthKeys)
                  _tableRow([
                    '${_months[int.parse(k.substring(5)) - 1]} ${k.substring(0, 4)}',
                    '${monthOrders[k]}',
                    'Rs. ${AdminOrders.money(monthSales[k] ?? 0)}',
                  ]),
              ]),

              const Padding(
                padding: EdgeInsets.only(bottom: 16),
                child: Text(
                  'Sales count shipped and delivered orders. Pending orders are not included.',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
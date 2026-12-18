import 'package:flutter/material.dart';
import '../../model/admin_order_model.dart';
import 'admin_drawer.dart';
import 'admin_theme.dart';

// Colour used for each status (the Reports page uses it too)
Color orderStatusColor(OrderStatus s) {
  switch (s) {
    case OrderStatus.pending:
      return Colors.orange;
    case OrderStatus.shipped:
      return Colors.blue;
    case OrderStatus.delivered:
      return Colors.green;
  }
}

class ManageOrdersView extends StatefulWidget {
  const ManageOrdersView({super.key});

  @override
  State<ManageOrdersView> createState() => _ManageOrdersViewState();
}

class _ManageOrdersViewState extends State<ManageOrdersView> {
  OrderStatus? _filter; // null = show all

  List<AdminOrder> get _shown {
    final list = _filter == null
        ? List<AdminOrder>.of(AdminOrders.all)
        : AdminOrders.all.where((o) => o.status == _filter).toList();
    list.sort((a, b) => b.date.compareTo(a.date)); // newest first
    return list;
  }

  int _count(OrderStatus? s) => s == null
      ? AdminOrders.all.length
      : AdminOrders.all.where((o) => o.status == s).length;

  Future<void> _openDetails(AdminOrder order) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => OrderDetailsView(order: order)),
    );
    if (mounted) setState(() {}); // status may have changed
  }

  Widget _chip(String label, OrderStatus? status) {
    final selected = _filter == status;
    return ChoiceChip(
      label: Text('$label (${_count(status)})'),
      selected: selected,
      selectedColor: kAdminBrown,
      labelStyle: TextStyle(
        color: selected ? Colors.white : Colors.black87,
        fontSize: 13,
      ),
      onSelected: (_) => setState(() => _filter = status),
    );
  }

  Widget _statusBadge(OrderStatus s) {
    final color = orderStatusColor(s);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        s.label,
        style: TextStyle(
            fontSize: 12, fontWeight: FontWeight.w600, color: color),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final orders = _shown;

    return Scaffold(
      backgroundColor: kAdminCream,
      drawer: const AdminDrawer(current: 'Orders'),
      appBar: AppBar(
        backgroundColor: kAdminCream,
        elevation: 0,
        iconTheme: const IconThemeData(color: kAdminBrown),
        title: const Text('Manage Orders',
            style: TextStyle(color: kAdminBrown, fontWeight: FontWeight.bold)),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _chip('All', null),
                  _chip('Pending', OrderStatus.pending),
                  _chip('Shipped', OrderStatus.shipped),
                  _chip('Delivered', OrderStatus.delivered),
                ],
              ),
              const SizedBox(height: 16),
              if (orders.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 60),
                  child: Center(child: Text('No orders found')),
                )
              else
                for (final o in orders)
                  Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => _openDetails(o),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(o.id,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15)),
                                  const SizedBox(height: 4),
                                  Text(o.customerName),
                                  const SizedBox(height: 2),
                                  Text(
'${AdminOrders.dateText(o.date)}  •  ${o.itemCount} ${o.itemCount == 1 ? 'item' : 'items'}',
                                    style: const TextStyle(
                                        fontSize: 12, color: Colors.black54),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text('Rs. ${AdminOrders.money(o.total)}',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold)),
                                const SizedBox(height: 6),
                                _statusBadge(o.status),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------
// Order details: customer info, items, total and the status dropdown
// ---------------------------------------------------------------
class OrderDetailsView extends StatefulWidget {
  final AdminOrder order;
  const OrderDetailsView({super.key, required this.order});

  @override
  State<OrderDetailsView> createState() => _OrderDetailsViewState();
}

class _OrderDetailsViewState extends State<OrderDetailsView> {
  AdminOrder get _order => widget.order;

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
            const SizedBox(height: 10),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(label,
                style: const TextStyle(color: Colors.black54, fontSize: 13)),
          ),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 13))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kAdminCream,
      appBar: AppBar(
        backgroundColor: kAdminCream,
        elevation: 0,
        iconTheme: const IconThemeData(color: kAdminBrown),
        title: Text('Order ${_order.id}',
            style: const TextStyle(
                color: kAdminBrown, fontWeight: FontWeight.bold)),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _section('Order Status', [
                DropdownButtonFormField<OrderStatus>(
                  initialValue: _order.status,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8)),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                  ),
                  items: OrderStatus.values
                      .map((s) => DropdownMenuItem(
                            value: s,
                            child: Row(
                              children: [
                                Icon(Icons.circle,
                                    size: 10, color: orderStatusColor(s)),
                                const SizedBox(width: 8),
                                Text(s.label),
                              ],
                            ),
                          ))
                      .toList(),
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() => _order.status = value);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text('Status changed to ${value.label}')),
                    );
                  },
                ),
              ]),
              _section('Customer', [
                _infoRow('Name', _order.customerName),
                _infoRow('Email', _order.email),
                _infoRow('Phone', _order.phone),
                _infoRow('Address', _order.address),
              ]),
              _section('Order Info', [
                _infoRow('Date', AdminOrders.dateText(_order.date)),
                _infoRow('Payment', _order.payment),
              ]),
              _section('Items', [
                for (final item in _order.items)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text('${item.name}  x${item.qty}',
                              style: const TextStyle(fontSize: 13)),
                        ),
                        Text('Rs. ${AdminOrders.money(item.total)}',
                            style: const TextStyle(fontSize: 13)),
                      ],
                    ),
                  ),
                const Divider(),
                Row(
                  children: [
                    const Expanded(
                      child: Text('Total',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    Text('Rs. ${AdminOrders.money(_order.total)}',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: kAdminBrown)),
                  ],
                ),
              ]),
            ],
          ),
        ),
      ),
    );
  }
}
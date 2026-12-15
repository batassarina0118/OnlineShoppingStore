import 'package:flutter/material.dart';
import '../../model/admin_customer_model.dart';
import '../../model/admin_order_model.dart';
import 'admin_drawer.dart';
import 'admin_theme.dart';
import 'manage_orders_view.dart'; // for orderStatusColor

class ManageCustomersView extends StatefulWidget {
  const ManageCustomersView({super.key});

  @override
  State<ManageCustomersView> createState() => _ManageCustomersViewState();
}

class _ManageCustomersViewState extends State<ManageCustomersView> {
  final _search = TextEditingController();
  String _query = '';
  int _filter = 0; // 0 = All, 1 = Active, 2 = Blocked

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<AdminCustomer> get _shown {
    final q = _query.trim().toLowerCase();
    return AdminCustomers.all.where((c) {
      if (_filter == 1 && c.blocked) return false;
      if (_filter == 2 && !c.blocked) return false;
      if (q.isEmpty) return true;
      return c.name.toLowerCase().contains(q) ||
          c.email.toLowerCase().contains(q) ||
          c.phone.contains(q);
    }).toList();
  }

  int _count(int filter) {
    if (filter == 1) return AdminCustomers.all.where((c) => !c.blocked).length;
    if (filter == 2) return AdminCustomers.all.where((c) => c.blocked).length;
    return AdminCustomers.all.length;
  }

  Future<void> _openDetails(AdminCustomer c) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CustomerDetailsView(customer: c)),
    );
    if (mounted) setState(() {}); // blocked state may have changed
  }

  Widget _chip(String label, int filter) {
    final selected = _filter == filter;
    return ChoiceChip(
      label: Text('$label (${_count(filter)})'),
      selected: selected,
      selectedColor: kAdminBrown,
      labelStyle: TextStyle(
        color: selected ? Colors.white : Colors.black87,
        fontSize: 13,
      ),
      onSelected: (_) => setState(() => _filter = filter),
    );
  }

  @override
  Widget build(BuildContext context) {
    final customers = _shown;

    return Scaffold(
      backgroundColor: kAdminCream,
      drawer: const AdminDrawer(current: 'Customers'),
      appBar: AppBar(
        backgroundColor: kAdminCream,
        elevation: 0,
        iconTheme: const IconThemeData(color: kAdminBrown),
        title: const Text('Manage Customers',
            style: TextStyle(color: kAdminBrown, fontWeight: FontWeight.bold)),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextField(
                controller: _search,
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  hintText: 'Search by name, email or phone',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            _search.clear();
                            setState(() => _query = '');
                          },
                        ),
                  filled: true,
                  fillColor: Colors.white,
                  isDense: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _chip('All', 0),
                  _chip('Active', 1),
                  _chip('Blocked', 2),
                ],
              ),
              const SizedBox(height: 16),
              if (customers.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 60),
                  child: Center(child: Text('No customers found')),
                )
              else
                for (final c in customers)
                  Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      onTap: () => _openDetails(c),
                      leading: CircleAvatar(
                        backgroundColor:
                            c.blocked ? Colors.red.shade100 : kAdminBrown,
                        child: Text(
                          c.initial,
                          style: TextStyle(
                              color: c.blocked ? Colors.red : Colors.white),
                        ),
                      ),
                      title: Text(c.name,
                          style:
                              const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text('${c.email}\n${c.phone}'),
                      isThreeLine: true,
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: c.blocked
                              ? Colors.red.shade100
                              : Colors.green.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          c.blocked ? 'Blocked' : 'Active',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: c.blocked ? Colors.red : Colors.green,
                          ),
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
// Customer details: info, order summary, order list, block button
// ---------------------------------------------------------------
class CustomerDetailsView extends StatefulWidget {
  final AdminCustomer customer;
  const CustomerDetailsView({super.key, required this.customer});

  @override
  State<CustomerDetailsView> createState() => _CustomerDetailsViewState();
}

class _CustomerDetailsViewState extends State<CustomerDetailsView> {
  AdminCustomer get _c => widget.customer;

  // This customer's orders (matched by email), newest first
  List<AdminOrder> get _orders {
    final list = AdminOrders.all.where((o) => o.email == _c.email).toList();
    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  Future<void> _toggleBlock() async {
    final blocking = !_c.blocked;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(blocking ? 'Block customer?' : 'Unblock customer?'),
        content: Text(blocking
            ? '${_c.name} will not be able to place orders.'
            : '${_c.name} will be able to place orders again.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(blocking ? 'Block' : 'Unblock'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;

    setState(() => _c.blocked = blocking);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text(blocking
              ? '${_c.name} has been blocked'
              : '${_c.name} has been unblocked')),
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
    final orders = _orders;
    // Spending counts shipped and delivered orders (same rule as Reports)
    final spent = orders
        .where((o) => o.status != OrderStatus.pending)
        .fold<double>(0, (sum, o) => sum + o.total);

    return Scaffold(
      backgroundColor: kAdminCream,
      appBar: AppBar(
        backgroundColor: kAdminCream,
        elevation: 0,
        iconTheme: const IconThemeData(color: kAdminBrown),
        title: const Text('Customer Details',
            style:
                TextStyle(color: kAdminBrown, fontWeight: FontWeight.bold)),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Header
              Center(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 34,
                      backgroundColor:
                          _c.blocked ? Colors.red.shade100 : kAdminBrown,
                      child: Text(
                        _c.initial,
                        style: TextStyle(
                          fontSize: 28,
                          color: _c.blocked ? Colors.red : Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(_c.name,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(
                      _c.blocked ? 'Blocked' : 'Active',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: _c.blocked ? Colors.red : Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              _section('Contact', [
                _infoRow('Email', _c.email),
                _infoRow('Phone', _c.phone),
                _infoRow('Address', _c.address),
                _infoRow('Joined', AdminOrders.dateText(_c.joined)),
              ]),

              _section('Order Summary', [
                _infoRow('Orders', '${orders.length}'),
                _infoRow('Total spent', 'Rs. ${AdminOrders.money(spent)}'),
              ]),

              _section('Orders', [
                if (orders.isEmpty)
                  const Text('No orders yet',
                      style: TextStyle(color: Colors.black54)),
                for (final o in orders)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(o.id,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600)),
                              Text(AdminOrders.dateText(o.date),
                                  style: const TextStyle(
                                      fontSize: 12, color: Colors.black54)),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('Rs. ${AdminOrders.money(o.total)}',
                                style: const TextStyle(fontSize: 13)),
                            Text(
                              o.status.label,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: orderStatusColor(o.status),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
              ]),

              SizedBox(
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: _toggleBlock,
                  icon: Icon(_c.blocked ? Icons.lock_open : Icons.block),
                  label: Text(_c.blocked ? 'Unblock Customer' : 'Block Customer'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _c.blocked ? kAdminBrown : Colors.red,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
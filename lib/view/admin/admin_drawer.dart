import 'package:flutter/material.dart';

import '../login_view.dart';
import 'admin_dashboard_view.dart';
import 'admin_theme.dart';
import 'manage_categories_view.dart';
import 'manage_products_view.dart';
import 'manage_stock_view.dart';
import 'manage_orders_view.dart';
import 'manage_customers_view.dart';
import 'payments_view.dart';
import 'reports_view.dart';
import 'admin_settings_view.dart';
import 'coupons_view.dart';

class _DrawerItem {
  final String label;
  final IconData icon;
  final Widget Function()? page; // null = page not built yet
  const _DrawerItem(this.label, this.icon, this.page);
}

class AdminDrawer extends StatelessWidget {
  final String current; // label of the page that is open now
  const AdminDrawer({super.key, required this.current});

  void _open(BuildContext context, _DrawerItem item) {
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);

    navigator.pop(); // close the drawer
    if (item.label == current) return;

    final page = item.page;
    if (page == null) {
      messenger.showSnackBar(
        SnackBar(content: Text('${item.label} is coming soon')),
      );
      return;
    }

    // Rebuild the stack as: Customer Login -> Dashboard -> page
    navigator.pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const AdminDashboardView()),
      (route) => route.isFirst,
    );

    // The dashboard is already open for 'Dashboard'; other pages go on top
    if (item.label != 'Dashboard') {
      navigator.push(MaterialPageRoute(builder: (_) => page()));
    }
  }

  void _logout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginView()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = <_DrawerItem>[
      _DrawerItem(
        'Dashboard',
        Icons.dashboard_outlined,
        () => const AdminDashboardView(),
      ),
      _DrawerItem(
        'Products',
        Icons.archive_outlined,
        () => const ManageProductsView(),
      ),
      _DrawerItem(
        'Categories',
        Icons.category_outlined,
        () => const ManageCategoriesView(),
      ),
      _DrawerItem(
        'Stock',
        Icons.inventory_2_outlined,
        () => const ManageStockView(),
      ),
      _DrawerItem(
        'Orders',
        Icons.receipt_long_outlined,
        () => const ManageOrdersView(),
      ),
      _DrawerItem(
        'Customers',
        Icons.people_outline,
        () => const ManageCustomersView(),
      ),
      _DrawerItem(
        'Payments',
        Icons.payments_outlined,
        () => const PaymentManagementView(),
      ),
      _DrawerItem(
        'Coupons',
        Icons.local_offer_outlined,
        () => const CouponsView(),
      ),
      _DrawerItem('Reports', Icons.bar_chart, () => const ReportsView()),
      _DrawerItem(
        'Settings',
        Icons.settings_outlined,
        () => const AdminSettingsView(),
      ),
    ];

    return Drawer(
      backgroundColor: const Color(0xFFEFE6DA),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 24, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Poshak',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: kAdminBrown,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'ADMIN PANEL',
                    style: TextStyle(
                      fontSize: 11,
                      letterSpacing: 1.5,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                children: items.map((item) {
                  final selected = item.label == current;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: ListTile(
                      selected: selected,
                      selectedColor: Colors.white,
                      selectedTileColor: kAdminBrown,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      leading: Icon(item.icon),
                      title: Text(
                        item.label,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      onTap: () => _open(context, item),
                    ),
                  );
                }).toList(),
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 12),
              child: ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                leading: const Icon(Icons.logout),
                title: const Text('Logout'),
                onTap: () => _logout(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

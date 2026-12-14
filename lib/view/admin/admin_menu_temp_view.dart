import 'package:flutter/material.dart';
import 'admin_login_view.dart';
import 'admin_theme.dart';
import 'manage_categories_view.dart';
import 'manage_products_view.dart';
import 'manage_stock_view.dart';

// TEMPORARY: replace with the friend's AdminDashboardView later.
class AdminMenuTempView extends StatelessWidget {
  const AdminMenuTempView({super.key});

  @override
  Widget build(BuildContext context) {
    void open(Widget page) =>
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));

    return Scaffold(
      backgroundColor: kAdminCream,
      appBar: AppBar(
        backgroundColor: kAdminCream,
        elevation: 0,
        title: const Text('Admin Menu',
            style: TextStyle(color: kAdminBrown, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout, color: Colors.red),
            onPressed: () => Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const AdminLoginView()),
              (route) => false,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.category_outlined, color: kAdminBrown),
              title: const Text('Manage Categories'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => open(const ManageCategoriesView()),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.checkroom_outlined, color: kAdminBrown),
              title: const Text('Manage Products'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => open(const ManageProductsView()),
            ),
          ),
          Card(
            child: ListTile(
              leading:
                  const Icon(Icons.inventory_2_outlined, color: kAdminBrown),
              title: const Text('Manage Stock'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => open(const ManageStockView()),
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../../model/admin_catalog_model.dart';
import 'admin_drawer.dart';
import 'admin_theme.dart';
import 'manage_categories_view.dart';
import 'manage_stock_view.dart';
import 'product_form_view.dart';
import '../../model/admin_settings_model.dart';


class AdminDashboardView extends StatefulWidget {
  const AdminDashboardView({super.key});

  @override
  State<AdminDashboardView> createState() => _AdminDashboardViewState();
}

class _AdminDashboardViewState extends State<AdminDashboardView> {
    int get lowLimit => AdminSettings.lowStockLimit;

  // Open a page, then refresh the numbers when we come back
  Future<void> _open(Widget page) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
    if (mounted) setState(() {});
  }

  String _money(double v) {
    return v.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (m) => ',',
        );
  }

  Widget _statCard({
    required IconData icon,
    required String value,
    required String label,
    required Color color,
    VoidCallback? onTap,
  }) {
    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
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
                          fontSize: 22, fontWeight: FontWeight.bold)),
                  Text(label,
                      style: const TextStyle(
                          fontSize: 12, color: Colors.black54)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final products = AdminStore.products;
    final categories = AdminStore.categories;

    final lowStock = products
        .where((p) => p.stock > 0 && p.stock <= lowLimit)
        .toList();
    final outOfStock = products.where((p) => p.stock == 0).length;
    final totalUnits = products.fold<int>(0, (sum, p) => sum + p.stock);
    final stockValue =
        products.fold<double>(0, (sum, p) => sum + p.price * p.stock);

    // Products that need restocking (low + out), lowest stock first
    final alerts = products.where((p) => p.stock <= lowLimit).toList()
      ..sort((a, b) => a.stock.compareTo(b.stock));

    return Scaffold(
      backgroundColor: kAdminCream,
      drawer: const AdminDrawer(current: 'Dashboard'),
      appBar: AppBar(
        backgroundColor: kAdminCream,
        elevation: 0,
        iconTheme: const IconThemeData(color: kAdminBrown),
        title: const Text('Dashboard',
            style: TextStyle(color: kAdminBrown, fontWeight: FontWeight.bold)),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text('Welcome, Admin',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              const Text('Here is an overview of your store',
                  style: TextStyle(color: Colors.black54)),
              const SizedBox(height: 16),

              // Stat cards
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
                        icon: Icons.checkroom_outlined,
                        value: '${products.length}',
                        label: 'Total Products',
                        color: kAdminBrown,
                        onTap: () => _open(const ManageStockView()),
                      ),
                      _statCard(
                        icon: Icons.category_outlined,
                        value: '${categories.length}',
                        label: 'Categories',
                        color: Colors.indigo,
                        onTap: () => _open(const ManageCategoriesView()),
                      ),
                      _statCard(
                        icon: Icons.warning_amber_rounded,
                        value: '${lowStock.length}',
                        label: 'Low Stock',
                        color: Colors.orange,
                        onTap: () => _open(const ManageStockView()),
                      ),
                      _statCard(
                        icon: Icons.remove_shopping_cart_outlined,
                        value: '$outOfStock',
                        label: 'Out of Stock',
                        color: Colors.red,
                        onTap: () => _open(const ManageStockView()),
                      ),
                      _statCard(
                        icon: Icons.inventory_2_outlined,
                        value: '$totalUnits',
                        label: 'Total Units in Stock',
                        color: Colors.teal,
                      ),
                      _statCard(
                        icon: Icons.payments_outlined,
                        value: 'Rs. ${_money(stockValue)}',
                        label: 'Stock Value',
                        color: Colors.green,
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 20),

              // Quick actions
              const Text('Quick Actions',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: kAdminBrown,
                        foregroundColor: Colors.white),
                    onPressed: () => _open(const ProductFormView()),
                    icon: const Icon(Icons.add),
                    label: const Text('Add Product'),
                  ),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                        foregroundColor: kAdminBrown),
                    onPressed: () => _open(const ManageCategoriesView()),
                    icon: const Icon(Icons.category_outlined),
                    label: const Text('Categories'),
                  ),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                        foregroundColor: kAdminBrown),
                    onPressed: () => _open(const ManageStockView()),
                    icon: const Icon(Icons.inventory_2_outlined),
                    label: const Text('Update Stock'),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Restock alerts
              const Text('Restock Alerts',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Card(
                margin: EdgeInsets.zero,
                child: alerts.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.all(16),
                        child: Text('All products are well stocked'),
                      )
                    : Column(
                        children: alerts.take(5).map((p) {
                          final isOut = p.stock == 0;
                          return ListTile(
                            title: Text(p.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600)),
                            subtitle:
                                Text(AdminStore.categoryName(p.categoryId)),
                            trailing: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: isOut
                                    ? Colors.red.shade100
                                    : Colors.orange.shade100,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                isOut ? 'Out of stock' : '${p.stock} left',
                                style: TextStyle(
                                    fontSize: 12,
                                    color: isOut
                                        ? Colors.red
                                        : Colors.deepOrange),
                              ),
                            ),
                            onTap: () => _open(const ManageStockView()),
                          );
                        }).toList(),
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
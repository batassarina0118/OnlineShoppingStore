import 'package:flutter/material.dart';
import '../../model/admin_catalog_model.dart';
import 'admin_drawer.dart';
import 'admin_theme.dart';
import 'product_form_view.dart';

class ManageProductsView extends StatefulWidget {
  const ManageProductsView({super.key});

  @override
  State<ManageProductsView> createState() => _ManageProductsViewState();
}

class _ManageProductsViewState extends State<ManageProductsView> {
  String _query = '';

  Future<void> _openForm({AdminProduct? product}) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ProductFormView(product: product)),
    );
    if (mounted) setState(() {}); // refresh list after add/edit
  }

  Future<void> _delete(AdminProduct product) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete product?'),
        content: Text('"${product.name}" will be removed.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child:
                  const Text('Delete', style: TextStyle(color: Colors.red))),
        ],
      ),
    );

    if (confirm == true && mounted) {
      setState(() => AdminStore.products.remove(product));
    }
  }

  @override
  Widget build(BuildContext context) {
    final products = AdminStore.products
        .where((p) => p.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: kAdminCream,
      drawer: const AdminDrawer(current: 'Products'),
      appBar: AppBar(
        backgroundColor: kAdminCream,
        elevation: 0,
        iconTheme: const IconThemeData(color: kAdminBrown),
        title: const Text('Manage Products',
            style: TextStyle(color: kAdminBrown, fontWeight: FontWeight.bold)),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: kAdminBrown,
        foregroundColor: Colors.white,
        onPressed: () => _openForm(),
        icon: const Icon(Icons.add),
        label: const Text('Add Product'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: products.isEmpty
                ? const Center(child: Text('No products found'))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 90),
                    itemCount: products.length,
                    itemBuilder: (context, i) {
                      final p = products[i];
                      return Card(
                        child: ListTile(
                          leading: const CircleAvatar(
                            backgroundColor: kAdminBrown,
                            child: Icon(Icons.checkroom_outlined,
                                color: Colors.white, size: 20),
                          ),
                          title: Text(p.name,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600)),
                          subtitle: Text(
                              '${AdminStore.categoryName(p.categoryId)}  •  Rs. ${p.price.toStringAsFixed(0)}\nStock: ${p.stock}'),
                          isThreeLine: true,
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit_outlined),
                                onPressed: () => _openForm(product: p),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline,
                                    color: Colors.red),
                                onPressed: () => _delete(p),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
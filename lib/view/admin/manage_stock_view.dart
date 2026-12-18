import 'package:flutter/material.dart';
import '../../model/admin_catalog_model.dart';
import '../../model/admin_settings_model.dart';
import 'admin_theme.dart';

class ManageStockView extends StatefulWidget {
  const ManageStockView({super.key});

  @override
  State<ManageStockView> createState() => _ManageStockViewState();
}

class _ManageStockViewState extends State<ManageStockView> {
   int get lowLimit => AdminSettings.lowStockLimit;
  bool _lowOnly = false;

  Future<void> _setStock(AdminProduct p) async {
    final controller = TextEditingController(text: '${p.stock}');
    final formKey = GlobalKey<FormState>();

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Set stock: ${p.name}'),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: controller,
            autofocus: true,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Quantity',
              border: OutlineInputBorder(),
            ),
            validator: (v) {
              final n = int.tryParse(v?.trim() ?? '');
              if (n == null || n < 0) return 'Enter a whole number (0 or more)';
              return null;
            },
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: kAdminBrown, foregroundColor: Colors.white),
            onPressed: () {
              if (formKey.currentState!.validate()) Navigator.pop(ctx, true);
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );

    if (saved == true && mounted) {
      setState(() => p.stock = int.parse(controller.text.trim()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final all = AdminStore.products;
    final lowCount = all.where((p) => p.stock > 0 && p.stock <= lowLimit).length;
    final outCount = all.where((p) => p.stock == 0).length;
    final shown =
        _lowOnly ? all.where((p) => p.stock <= lowLimit).toList() : all;

    return Scaffold(
      backgroundColor: kAdminCream,
      appBar: AppBar(
        backgroundColor: kAdminCream,
        elevation: 0,
        iconTheme: const IconThemeData(color: kAdminBrown),
        title: const Text('Manage Stock',
            style: TextStyle(color: kAdminBrown, fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '${all.length} products  •  $lowCount low  •  $outCount out of stock',
                    style: const TextStyle(color: Colors.black54),
                  ),
                ),
                FilterChip(
                  label: const Text('Low stock only'),
                  selected: _lowOnly,
                  selectedColor: const Color(0xFFEBD9C6),
                  onSelected: (v) => setState(() => _lowOnly = v),
                ),
              ],
            ),
          ),
          Expanded(
            child: shown.isEmpty
                ? const Center(child: Text('No products to show'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: shown.length,
                    itemBuilder: (context, i) {
                      final p = shown[i];
                      final isOut = p.stock == 0;
                      final isLow = p.stock > 0 && p.stock <= lowLimit;

                      return Card(
                        child: ListTile(
                          title: Text(p.name,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600)),
                          subtitle: Row(
                            children: [
                              Text(AdminStore.categoryName(p.categoryId)),
                              if (isOut || isLow) ...[
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: isOut
                                        ? Colors.red.shade100
                                        : Colors.orange.shade100,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(isOut ? 'Out' : 'Low',
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: isOut
                                              ? Colors.red
                                              : Colors.deepOrange)),
                                ),
                              ],
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline),
                                onPressed: p.stock > 0
                                    ? () => setState(() => p.stock--)
                                    : null,
                              ),
                              InkWell(
                                onTap: () => _setStock(p),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 8),
                                  child: Text(
                                    '${p.stock}',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: isOut || isLow
                                          ? Colors.red
                                          : Colors.black87,
                                    ),
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.add_circle_outline,
                                    color: kAdminBrown),
                                onPressed: () => setState(() => p.stock++),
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
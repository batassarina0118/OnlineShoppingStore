import 'package:flutter/material.dart';
import '../../model/admin_catalog_model.dart';
import 'admin_theme.dart';

class ManageCategoriesView extends StatefulWidget {
  const ManageCategoriesView({super.key});

  @override
  State<ManageCategoriesView> createState() => _ManageCategoriesViewState();
}

class _ManageCategoriesViewState extends State<ManageCategoriesView> {
  // Add (category == null) or edit a category in a dialog
  Future<void> _openDialog({AdminCategory? category}) async {
    final controller = TextEditingController(text: category?.name ?? '');
    final formKey = GlobalKey<FormState>();

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(category == null ? 'Add Category' : 'Edit Category'),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: controller,
            autofocus: true,
            decoration: const InputDecoration(
              labelText: 'Category name',
              border: OutlineInputBorder(),
            ),
            validator: (v) {
              final name = v?.trim() ?? '';
              if (name.isEmpty) return 'Category name is required';
              final duplicate = AdminStore.categories.any((c) =>
                  c.name.toLowerCase() == name.toLowerCase() &&
                  c.id != category?.id);
              if (duplicate) return 'This category already exists';
              return null;
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: kAdminBrown, foregroundColor: Colors.white),
            onPressed: () {
              if (formKey.currentState!.validate()) Navigator.pop(ctx, true);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (saved == true && mounted) {
      setState(() {
        final name = controller.text.trim();
        if (category == null) {
          AdminStore.categories
              .add(AdminCategory(id: AdminStore.nextCategoryId(), name: name));
        } else {
          category.name = name;
        }
      });
    }
  }

  Future<void> _delete(AdminCategory category) async {
    if (AdminStore.categoryInUse(category.id)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              'Cannot delete "${category.name}": products still use this category'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete category?'),
        content: Text('"${category.name}" will be removed.'),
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
      setState(() => AdminStore.categories.remove(category));
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = AdminStore.categories;

    return Scaffold(
      backgroundColor: kAdminCream,
      appBar: AppBar(
        backgroundColor: kAdminCream,
        elevation: 0,
        iconTheme: const IconThemeData(color: kAdminBrown),
        title: const Text('Manage Categories',
            style: TextStyle(color: kAdminBrown, fontWeight: FontWeight.bold)),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: kAdminBrown,
        foregroundColor: Colors.white,
        onPressed: () => _openDialog(),
        icon: const Icon(Icons.add),
        label: const Text('Add Category'),
      ),
      body: categories.isEmpty
          ? const Center(child: Text('No categories yet'))
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
              itemCount: categories.length,
              itemBuilder: (context, i) {
                final c = categories[i];
                final count = AdminStore.products
                    .where((p) => p.categoryId == c.id)
                    .length;
                return Card(
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: kAdminBrown,
                      child: Icon(Icons.category_outlined,
                          color: Colors.white, size: 20),
                    ),
                    title: Text(c.name,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text('$count product(s)'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit_outlined),
                          onPressed: () => _openDialog(category: c),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline,
                              color: Colors.red),
                          onPressed: () => _delete(c),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
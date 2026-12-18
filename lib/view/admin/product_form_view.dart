import 'package:flutter/material.dart';
import '../../model/admin_catalog_model.dart';
import 'admin_theme.dart';

class ProductFormView extends StatefulWidget {
  final AdminProduct? product; // null = add, not null = edit
  const ProductFormView({super.key, this.product});

  @override
  State<ProductFormView> createState() => _ProductFormViewState();
}

class _ProductFormViewState extends State<ProductFormView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _price;
  late final TextEditingController _stock;
  late final TextEditingController _description;
  int? _categoryId;

  bool get _isEdit => widget.product != null;

  @override
  void initState() {
    super.initState();
    final p = widget.product;
    _name = TextEditingController(text: p?.name ?? '');
    _price = TextEditingController(text: p == null ? '' : p.price.toStringAsFixed(0));
    _stock = TextEditingController(text: p == null ? '' : '${p.stock}');
    _description = TextEditingController(text: p?.description ?? '');
    _categoryId = p?.categoryId;
  }

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    _stock.dispose();
    _description.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final name = _name.text.trim();
    final price = double.parse(_price.text.trim());
    final stock = int.parse(_stock.text.trim());
    final description = _description.text.trim();

    if (_isEdit) {
      final p = widget.product!;
      p.name = name;
      p.categoryId = _categoryId!;
      p.price = price;
      p.stock = stock;
      p.description = description;
    } else {
      AdminStore.products.add(AdminProduct(
        id: AdminStore.nextProductId(),
        name: name,
        categoryId: _categoryId!,
        price: price,
        stock: stock,
        description: description,
      ));
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(_isEdit ? 'Product updated' : 'Product added')),
    );
    Navigator.pop(context);
  }

  InputDecoration _decoration(String hint, IconData icon) => InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      );

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(text,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kAdminCream,
      appBar: AppBar(
        backgroundColor: kAdminCream,
        elevation: 0,
        iconTheme: const IconThemeData(color: kAdminBrown),
        title: Text(_isEdit ? 'Edit Product' : 'Add Product',
            style: const TextStyle(
                color: kAdminBrown, fontWeight: FontWeight.bold)),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.black12),
              ),
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _label('Product Name'),
                    TextFormField(
                      controller: _name,
                      decoration:
                          _decoration('Enter product name', Icons.label_outline),
                      validator: (v) {
                        if (v == null || v.trim().length < 3) {
                          return 'Enter a product name (at least 3 letters)';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    _label('Category'),
                    DropdownButtonFormField<int>(
                      initialValue: _categoryId,
                      decoration: _decoration(
                          'Select category', Icons.category_outlined),
                      items: AdminStore.categories
                          .map((c) => DropdownMenuItem<int>(
                              value: c.id, child: Text(c.name)))
                          .toList(),
                      onChanged: (v) => setState(() => _categoryId = v),
                      validator: (v) =>
                          v == null ? 'Please select a category' : null,
                    ),
                    const SizedBox(height: 16),
                    _label('Price (Rs.)'),
                    TextFormField(
                      controller: _price,
                      keyboardType: TextInputType.number,
                      decoration:
                          _decoration('Enter price', Icons.payments_outlined),
                      validator: (v) {
                        final price = double.tryParse(v?.trim() ?? '');
                        if (price == null || price <= 0) {
                          return 'Enter a valid price greater than 0';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    _label('Stock Quantity'),
                    TextFormField(
                      controller: _stock,
                      keyboardType: TextInputType.number,
                      decoration: _decoration(
                          'Enter stock quantity', Icons.inventory_2_outlined),
                      validator: (v) {
                        final stock = int.tryParse(v?.trim() ?? '');
                        if (stock == null || stock < 0) {
                          return 'Enter a whole number (0 or more)';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    _label('Description'),
                    TextFormField(
                      controller: _description,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: 'Short description (optional)',
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _save,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kAdminBrown,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        child: Text(_isEdit ? 'Save Changes' : 'Add Product',
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
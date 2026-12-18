import 'package:flutter/material.dart';
import '../model/product.dart';
import '../utils/app_colors.dart';
import '../utils/app_nav.dart';
import 'widgets/poshak_navbar.dart';
import 'widgets/product_card.dart';

// category == null  -> "Women" page with all products
// category == 'Dresses' -> only dresses
// query == 'kurta' -> only products matching the search text
class ProductsView extends StatefulWidget {
  final String? category;
  final String? query; // text typed in the search box
  const ProductsView({super.key, this.category, this.query});

  @override
  State<ProductsView> createState() => _ProductsViewState();
}

class _ProductsViewState extends State<ProductsView> {
  final Map<String, bool> _categories = {
    'Dresses': false,
    'Tops': false,
    'Bottoms': false,
    'Kurtas': false,
    'Outerwear': false,
    'Bags': false,
    'Footwear': false,
    'Accessories': false,
  };
  final List<String> _sizes = ['XS', 'S', 'M', 'L', 'XL', 'XXL'];
  final List<Color> _colors = [
    const Color(0xFFE0D6C8),
    Colors.black,
    const Color(0xFFEBA0A5),
    const Color(0xFF6E8B4E),
    const Color(0xFF4A7BE0),
  ];

  String _selectedSize = '';
  int _selectedColor = -1;
  String _sort = 'Newest';

  @override
  void initState() {
    super.initState();
    // Opened from a category? Tick that box.
    if (widget.category != null && _categories.containsKey(widget.category)) {
      _categories[widget.category!] = true;
    }
  }

  bool get _isSearching => (widget.query ?? '').trim().isNotEmpty;

  List<String> get _selectedCategories =>
      _categories.entries.where((e) => e.value).map((e) => e.key).toList();

  List<Product> get _filtered {
    final selected = _selectedCategories;
    List<Product> list = selected.isEmpty
        ? List.of(sampleProducts)
        : sampleProducts.where((p) => selected.contains(p.category)).toList();

    // Search: match the product name or its category
    if (_isSearching) {
      final q = widget.query!.trim().toLowerCase();
      list = list
          .where((p) =>
              p.name.toLowerCase().contains(q) ||
              p.category.toLowerCase().contains(q))
          .toList();
    }

    if (_sort == 'Price: Low to High') {
      list.sort((a, b) => a.price.compareTo(b.price));
    } else if (_sort == 'Price: High to Low') {
      list.sort((a, b) => b.price.compareTo(a.price));
    }
    return list;
  }

  // Back goes to the page you came from.
  void _goBack() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else if (widget.category != null) {
      AppNav.toWomen(context); // came from a product page
    } else {
      AppNav.toHome(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isWide = MediaQuery.of(context).size.width > 900;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _goBack();
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              const PoshakNavBar(
                links: ['Home', 'Categories', 'New Arrivals', 'Deals'],
                activeLink: '',
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (isWide) ...[
                        SizedBox(width: 200, child: _filters()),
                        const SizedBox(width: 32),
                      ],
                      Expanded(child: _productArea()),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------- LEFT: filters ----------
  Widget _filters() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Filters', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
        const SizedBox(height: 20),
        _filterTitle('Category'),
        for (final entry in _categories.entries)
          CheckboxListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            activeColor: AppColors.brown,
            title: Text(entry.key, style: const TextStyle(fontSize: 13)),
            value: entry.value,
            onChanged: (value) => setState(() => _categories[entry.key] = value ?? false),
          ),
        const Divider(height: 32),
        _filterTitle('Size'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: _sizes.map((s) {
            final bool selected = s == _selectedSize;
            return InkWell(
              onTap: () => setState(() => _selectedSize = s),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                decoration: BoxDecoration(
                  color: selected ? AppColors.brown : Colors.white,
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  s,
                  style: TextStyle(fontSize: 11, color: selected ? Colors.white : AppColors.textDark),
                ),
              ),
            );
          }).toList(),
        ),
        const Divider(height: 32),
        _filterTitle('Color'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (int i = 0; i < _colors.length; i++)
              InkWell(
                onTap: () => setState(() => _selectedColor = i),
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: _colors[i],
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _selectedColor == i ? AppColors.brown : Colors.transparent,
                      width: 2,
                    ),
                  ),
                ),
              ),
            const Icon(Icons.add_circle_outline, size: 26),
          ],
        ),
      ],
    );
  }

  Widget _filterTitle(String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
        const Icon(Icons.keyboard_arrow_down, size: 18),
      ],
    );
  }

  // ---------- RIGHT: title + sort + grid ----------
  Widget _productArea() {
    final products = _filtered;
    final selected = _selectedCategories;
    final String title = _isSearching
        ? 'Results for "${widget.query!.trim()}"'
        : (selected.length == 1 ? selected.first : 'All Products');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: _goBack,
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text('${products.length} products',
                      style: const TextStyle(fontSize: 13, color: AppColors.textGrey)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButton<String>(
                value: _sort,
                underline: const SizedBox(),
                isDense: true,
                items: ['Newest', 'Price: Low to High', 'Price: High to Low']
                    .map((s) => DropdownMenuItem(
                          value: s,
                          child: Text(s, style: const TextStyle(fontSize: 12)),
                        ))
                    .toList(),
                onChanged: (value) => setState(() => _sort = value ?? 'Newest'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        if (products.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 60),
            child: Center(
              child: Text('No products found.',
                  style: TextStyle(color: AppColors.textGrey)),
            ),
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final int columns = (constraints.maxWidth / 220).floor().clamp(2, 5);
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.62,
                ),
                itemBuilder: (context, index) => ProductCard(product: products[index]),
              );
            },
          ),
      ],
    );
  }
}
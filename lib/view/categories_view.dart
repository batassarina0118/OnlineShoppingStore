import 'package:flutter/material.dart';
import '../model/product.dart';
import '../utils/app_colors.dart';
import '../utils/app_nav.dart';
import 'widgets/poshak_navbar.dart';
import 'products_view.dart';

class _CategoryItem {
  final String name;
  final IconData icon;
  const _CategoryItem(this.name, this.icon);
}

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});

  static const List<_CategoryItem> _categories = [
    _CategoryItem('Dresses', Icons.checkroom),
    _CategoryItem('Tops', Icons.dry_cleaning_outlined),
    _CategoryItem('Bottoms', Icons.straighten),
    _CategoryItem('Kurtas', Icons.accessibility_new),
    _CategoryItem('Outerwear', Icons.layers_outlined),
    _CategoryItem('Bags', Icons.shopping_bag_outlined),
    _CategoryItem('Footwear', Icons.hiking),
    _CategoryItem('Accessories', Icons.diamond_outlined),
  ];

  // Back goes to the previous page. If there is none, go to Home.
  void _goBack(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      AppNav.toHome(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _goBack(context);
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              const PoshakNavBar(
                links: ['Home', 'Categories', 'New Arrivals', 'Deals'],
                activeLink: 'Categories',
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back),
                            onPressed: () => _goBack(context),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Shop by Category',
                            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final int columns =
                              (constraints.maxWidth / 180).floor().clamp(2, 4);
                          return GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: _categories.length,
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: columns,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 1.3,
                            ),
                            itemBuilder: (context, index) {
                              final c = _categories[index];
                              final int count = sampleProducts
                                  .where((p) => p.category == c.name)
                                  .length;
                              return InkWell(
                                borderRadius: BorderRadius.circular(12),
                                onTap: () {
                                  // Open the products of THIS category only
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => ProductsView(category: c.name),
                                    ),
                                  );
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF3EEE9),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(c.icon, size: 40, color: AppColors.textDark),
                                      const SizedBox(height: 10),
                                      Text(c.name, style: const TextStyle(fontSize: 15)),
                                      const SizedBox(height: 2),
                                      Text(
                                        '$count ${count == 1 ? 'item' : 'items'}',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: AppColors.textGrey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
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
}
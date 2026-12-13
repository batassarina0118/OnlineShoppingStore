import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                          onPressed: () => Navigator.pop(context),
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
                            return InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => const ProductsView()),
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
                                    const SizedBox(height: 12),
                                    Text(c.name, style: const TextStyle(fontSize: 15)),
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
    );
  }
}
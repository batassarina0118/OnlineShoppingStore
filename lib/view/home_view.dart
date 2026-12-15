import 'dart:ui';
import 'package:flutter/material.dart';
import '../model/product.dart';
import '../utils/app_colors.dart';
import 'widgets/poshak_navbar.dart';
import 'widgets/product_card.dart';
import 'products_view.dart';
import 'categories_view.dart';

// Allows the lists to be dragged with a mouse, finger or trackpad
class _DragScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.stylus,
      };
}

class _Category {
  final String name;
  final IconData icon;
  const _Category(this.name, this.icon);
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  static const List<_Category> _categories = [
    _Category('Dresses', Icons.checkroom),
    _Category('Tops', Icons.dry_cleaning_outlined),
    _Category('Bottoms', Icons.straighten),
    _Category('Kurtas', Icons.accessibility_new),
    _Category('Outerwear', Icons.layers_outlined),
    _Category('Bags', Icons.shopping_bag_outlined),
    _Category('Footwear', Icons.hiking),
    _Category('Accessories', Icons.diamond_outlined),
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
              activeLink: 'Home',
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _heroBanner(context),
                    const SizedBox(height: 32),
                    _sectionTitle(context, 'Shop by Category', const CategoriesView()),
                    const SizedBox(height: 16),
                    _categoryRow(context),
                    const SizedBox(height: 32),
                    _sectionTitle(context, 'Trending Now', const ProductsView()),
                    const SizedBox(height: 16),
                    _trendingList(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _heroBanner(BuildContext context) {
    final bool isWide = MediaQuery.of(context).size.width > 700;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 300,
        width: double.infinity,
        child: Stack(
          children: [
            // 1. The photo fills the whole banner
            Positioned.fill(
              child: Image.asset(
                'assets/images/banner.jpg',
                fit: BoxFit.cover,
                alignment: Alignment.centerRight,
              ),
            ),

            // 2. Beige fade on the left so the text is easy to read
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      AppColors.beige,
                      AppColors.beige,
                      const Color(0x00F1E6DA),
                    ],
                    stops: isWide ? [0.0, 0.4, 0.7] : [0.0, 0.8, 1.0],
                  ),
                ),
              ),
            ),

            // 3. The text and button on top
            Positioned.fill(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: isWide ? 48 : 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Effortless Style,\nEvery Day',
                      style: TextStyle(
                        fontSize: isWide ? 40 : 28,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Discover looks that fit your life and\nyour style.',
                      style: TextStyle(fontSize: 14, color: AppColors.textDark),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const ProductsView()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.brown,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Shop Now'),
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

  // Title + "View All" button. The 'page' says which page View All opens.
  Widget _sectionTitle(BuildContext context, String title, Widget page) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => page),
            );
          },
          child: const Row(
            children: [
              Text('View All', style: TextStyle(fontSize: 13)),
              SizedBox(width: 4),
              Icon(Icons.arrow_forward, size: 14),
            ],
          ),
        ),
      ],
    );
  }

  // Each category box opens the products of that category directly.
  Widget _categoryRow(BuildContext context) {
    return ScrollConfiguration(
      behavior: _DragScrollBehavior(),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        scrollDirection: Axis.horizontal,
        child: Row(
          children: _categories.map((c) {
            return Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Material(
                color: const Color(0xFFF3EEE9),
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductsView(category: c.name),
                      ),
                    );
                  },
                  child: SizedBox(
                    width: 110,
                    height: 80,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(c.icon, size: 28, color: AppColors.textDark),
                        const SizedBox(height: 8),
                        Text(c.name, style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _trendingList() {
    return SizedBox(
      height: 260,
      child: ScrollConfiguration(
        behavior: _DragScrollBehavior(),
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          scrollDirection: Axis.horizontal,
          itemCount: 5,
          separatorBuilder: (context, index) => const SizedBox(width: 16),
          itemBuilder: (context, index) {
            return SizedBox(
              width: 160,
              child: ProductCard(product: sampleProducts[index], showRating: true),
            );
          },
        ),
      ),
    );
  }
}
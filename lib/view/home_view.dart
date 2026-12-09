import 'package:flutter/material.dart';
import '../model/product.dart';
import '../utils/app_colors.dart';
import 'widgets/poshak_navbar.dart';
import 'widgets/product_card.dart';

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
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _heroBanner(context),
                    const SizedBox(height: 32),
                    _sectionTitle('Shop by Category'),
                    const SizedBox(height: 16),
                    _categoryRow(),
                    const SizedBox(height: 32),
                    _sectionTitle('Trending Now'),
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
    return Container(
      height: 300,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: isWide ? 48 : 24),
      decoration: BoxDecoration(
        color: AppColors.beige,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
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
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.brown,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('Shop Now'),
                ),
              ],
            ),
          ),
          // Placeholder for the banner photo. Replace with Image.asset(...) later.
          if (isWide)
            const Expanded(
              child: Center(
                child: Icon(Icons.checkroom, size: 160, color: Color(0x557A4B2A)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        const Row(
          children: [
            Text('View All', style: TextStyle(fontSize: 13)),
            SizedBox(width: 4),
            Icon(Icons.arrow_forward, size: 14),
          ],
        ),
      ],
    );
  }

  Widget _categoryRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _categories.map((c) {
          return Container(
            width: 110,
            height: 80,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF3EEE9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(c.icon, size: 28, color: AppColors.textDark),
                const SizedBox(height: 8),
                Text(c.name, style: const TextStyle(fontSize: 12)),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _trendingList() {
    return SizedBox(
      height: 300,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        separatorBuilder: (context, index) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          return SizedBox(
            width: 200,
            child: ProductCard(product: sampleProducts[index], showRating: true),
          );
        },
      ),
    );
  }
}
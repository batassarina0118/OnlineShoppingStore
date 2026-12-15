import 'package:flutter/material.dart';

import '../model/product.dart';
import '../model/wishlist_store.dart';
import '../utils/app_colors.dart';
import 'widgets/product_image.dart';

class WishListView extends StatefulWidget {
  const WishListView({super.key});

  @override
  State<WishListView> createState() => _WishListViewState();
}

class _WishListViewState extends State<WishListView> {
  Future<void> _addProduct() async {
    final product = await showModalBottomSheet<Product>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final availableProducts = sampleProducts
            .where((product) => !WishlistStore.instance.contains(product))
            .toList();

        return SafeArea(
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                  child: Text(
                    'Add products',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                Expanded(
                  child: availableProducts.isEmpty
                      ? const Center(
                          child: Text('All products are already saved.'),
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          itemCount: availableProducts.length,
                          separatorBuilder: (_, _) =>
                              const Divider(height: 1, color: AppColors.border),
                          itemBuilder: (context, index) {
                            final product = availableProducts[index];
                            return ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 6,
                              ),
                              leading: SizedBox(
                                width: 52,
                                height: 58,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: ProductImage(product: product),
                                ),
                              ),
                              title: Text(product.name),
                              subtitle: Text('Rs. ${product.price}'),
                              trailing: const Icon(
                                Icons.add_circle_outline,
                                color: AppColors.brown,
                              ),
                              onTap: () => Navigator.pop(context, product),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (product != null && mounted) {
      WishlistStore.instance.add(product);
    }
  }

  void _removeProduct(Product product) {
    WishlistStore.instance.remove(product);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product.name} removed from your wishlist')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: AnimatedBuilder(
        animation: WishlistStore.instance,
        builder: (context, _) {
          final savedProducts = WishlistStore.instance.products;

          return SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            tooltip: 'Back to home',
                            icon: const Icon(Icons.arrow_back),
                            color: AppColors.textDark,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'My Wishlist',
                                  style: TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textDark,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${savedProducts.length} saved '
                                  '${savedProducts.length == 1 ? 'item' : 'items'}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: AppColors.textGrey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          OutlinedButton.icon(
                            onPressed: _addProduct,
                            icon: const Icon(Icons.add),
                            label: const Text('Add products'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.brown,
                              side: const BorderSide(color: AppColors.brown),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Expanded(
                        child: savedProducts.isEmpty
                            ? _emptyWishlist()
                            : ListView.separated(
                                itemCount: savedProducts.length,
                                separatorBuilder: (_, _) =>
                                    const SizedBox(height: 12),
                                itemBuilder: (context, index) {
                                  final product = savedProducts[index];
                                  return _WishlistProductCard(
                                    product: product,
                                    onRemove: () => _removeProduct(product),
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _emptyWishlist() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.favorite_border, size: 52, color: AppColors.brown),
          const SizedBox(height: 12),
          const Text(
            'Your wishlist is empty',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          const Text(
            'Save the products you love and find them here later.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textGrey),
          ),
          const SizedBox(height: 16),
          TextButton(
            onPressed: _addProduct,
            child: const Text('Browse products'),
          ),
        ],
      ),
    );
  }
}

class _WishlistProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onRemove;

  const _WishlistProductCard({required this.product, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 88,
            height: 100,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: ProductImage(product: product),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Rs. ${product.price}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textGrey,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onRemove,
            tooltip: 'Remove ${product.name}',
            icon: const Icon(Icons.delete_outline),
            color: AppColors.textGrey,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../model/product.dart';
import '../model/wishlist_store.dart';
import '../utils/app_colors.dart';
import 'widgets/product_image.dart';

// This page shows the products saved by the user.
class WishListView extends StatefulWidget {
  const WishListView({super.key});

  @override
  State<WishListView> createState() {
    return _WishListViewState();
  }
}

class _WishListViewState extends State<WishListView> {
  // Opens a simple list from which the user can add a product.
  Future<void> addProduct() async {
    Product? selectedProduct = await showModalBottomSheet<Product>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (bottomSheetContext) {
        List<Product> productsNotSaved = [];

        for (Product product in sampleProducts) {
          if (!WishlistStore.instance.contains(product)) {
            productsNotSaved.add(product);
          }
        }

        return SafeArea(
          child: SizedBox(
            height: MediaQuery.of(bottomSheetContext).size.height * 0.70,
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 20, 20, 12),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Add products',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: productsNotSaved.isEmpty
                      ? const Center(
                          child: Text('All products are already saved.'),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          itemCount: productsNotSaved.length,
                          itemBuilder: (listContext, index) {
                            Product product = productsNotSaved[index];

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
                              onTap: () {
                                Navigator.pop(bottomSheetContext, product);
                              },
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

    if (selectedProduct != null && mounted) {
      WishlistStore.instance.add(selectedProduct);
    }
  }

  // Removes a product and tells the user what happened.
  void removeProduct(Product product) {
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
        builder: (animatedContext, child) {
          List<Product> savedProducts = WishlistStore.instance.products
              .toList();

          return SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildTopRow(savedProducts),
                      const SizedBox(height: 24),
                      Expanded(
                        child: savedProducts.isEmpty
                            ? buildEmptyWishlist()
                            : buildWishlistList(savedProducts),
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

  Widget buildTopRow(List<Product> savedProducts) {
    String itemText = 'item';
    if (savedProducts.length != 1) {
      itemText = 'items';
    }

    return Row(
      children: [
        IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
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
                '${savedProducts.length} saved $itemText',
                style: const TextStyle(fontSize: 14, color: AppColors.textGrey),
              ),
            ],
          ),
        ),
        OutlinedButton.icon(
          onPressed: addProduct,
          icon: const Icon(Icons.add),
          label: const Text('Add products'),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.brown,
            side: const BorderSide(color: AppColors.brown),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ],
    );
  }

  Widget buildWishlistList(List<Product> savedProducts) {
    return ListView.builder(
      itemCount: savedProducts.length,
      itemBuilder: (listContext, index) {
        Product product = savedProducts[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: buildProductCard(product),
        );
      },
    );
  }

  Widget buildProductCard(Product product) {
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
            onPressed: () {
              removeProduct(product);
            },
            tooltip: 'Remove ${product.name}',
            icon: const Icon(Icons.delete_outline),
            color: AppColors.textGrey,
          ),
        ],
      ),
    );
  }

  Widget buildEmptyWishlist() {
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
            onPressed: addProduct,
            child: const Text('Browse products'),
          ),
        ],
      ),
    );
  }
}

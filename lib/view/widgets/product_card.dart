import 'package:flutter/material.dart';

import '../../model/product.dart';
import '../../model/wishlist_store.dart';
import '../product_detail_view.dart';
import '../../utils/app_colors.dart';
import 'product_image.dart';

// One product tile (image + heart + name + price).
// Used on the Home page AND the Products page.
class ProductCard extends StatelessWidget {
  final Product product;
  final bool showRating;

  const ProductCard({
    super.key,
    required this.product,
    this.showRating = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: WishlistStore.instance,
      builder: (context, _) {
        final isSaved = WishlistStore.instance.contains(product);

        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProductDetailView(product: product),
              ),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: ProductImage(product: product),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: CircleAvatar(
                        radius: 14,
                        backgroundColor: Colors.white,
                        child: IconButton(
                          onPressed: () {
                            if (isSaved) {
                              WishlistStore.instance.remove(product);
                            } else {
                              WishlistStore.instance.add(product);
                            }
                          },
                          tooltip: isSaved
                              ? 'Remove ${product.name} from wishlist'
                              : 'Add ${product.name} to wishlist',
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints.tightFor(
                            width: 28,
                            height: 28,
                          ),
                          iconSize: 16,
                          icon: Icon(
                            isSaved ? Icons.favorite : Icons.favorite_border,
                            color: isSaved
                                ? AppColors.brown
                                : AppColors.textDark,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                product.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 14, color: AppColors.textDark),
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  Text(
                    'Rs. ${product.price}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (showRating) ...[
                    const Spacer(),
                    const Icon(Icons.star, size: 14, color: AppColors.star),
                    const SizedBox(width: 2),
                    Text(
                      '${product.rating} (${product.reviews})',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textGrey,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

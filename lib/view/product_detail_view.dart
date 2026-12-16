import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../features/orders/controllers/order_controller.dart';
import '../features/orders/models/order.dart';
import '../features/orders/presentation/order_confirmation_page.dart';
import '../model/product.dart';
import '../utils/app_colors.dart';
import '../utils/app_nav.dart';
import 'widgets/poshak_navbar.dart';
import 'widgets/product_image.dart';

class ProductDetailView extends StatefulWidget {
  final Product? product;
  const ProductDetailView({super.key, this.product});

  @override
  State<ProductDetailView> createState() => _ProductDetailViewState();
}

class _ProductDetailViewState extends State<ProductDetailView> {
  final List<String> _sizes = ['S', 'M', 'L', 'XL'];
  final List<Color> _colors = [
    const Color(0xFFEFE6DC),
    const Color(0xFFF0B8B0),
    const Color(0xFFF2A07F),
    const Color(0xFF222222),
  ];
  final List<String> _colorNames = ['Cream', 'Pink', 'Coral', 'Black'];

  String _selectedSize = 'M';
  int _selectedColor = 0;
  int _quantity = 1;
  int _selectedImage = 0;

  Product get _product => widget.product ?? sampleProducts[0];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        // Back from the product goes to its category page (e.g. Dresses)
        AppNav.toCategory(context, _product.category);
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              const PoshakNavBar(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Back arrow + breadcrumb
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back),
                            onPressed: () =>
                                AppNav.toCategory(context, _product.category),
                          ),
                          Expanded(child: _breadcrumb()),
                        ],
                      ),
                      const SizedBox(height: 20),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final bool isWide = constraints.maxWidth > 800;
                          return isWide ? _wideLayout() : _narrowLayout();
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

  // ---------- Layouts ----------
  Widget _wideLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _thumbnails(Axis.vertical),
        const SizedBox(width: 16),
        Expanded(flex: 5, child: _mainImage()),
        const SizedBox(width: 48),
        Expanded(flex: 5, child: _details()),
      ],
    );
  }

  Widget _narrowLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _mainImage(),
        const SizedBox(height: 12),
        _thumbnails(Axis.horizontal),
        const SizedBox(height: 24),
        _details(),
      ],
    );
  }

  // ---------- Breadcrumb: Home > Women > Dresses > Product ----------
  Widget _crumb(String text, VoidCallback? onTap) {
    final Widget label = Text(
      text,
      style: TextStyle(
        fontSize: 13,
        color: onTap == null ? AppColors.textDark : AppColors.brown,
        fontWeight: onTap == null ? FontWeight.w600 : FontWeight.normal,
      ),
    );
    if (onTap == null) return label;
    return InkWell(onTap: onTap, child: label);
  }

  Widget _breadcrumb() {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 8,
      runSpacing: 4,
      children: [
        _crumb('Home', () => AppNav.toHome(context)),
        const Icon(Icons.chevron_right, size: 16),
        _crumb('Women', () => AppNav.toWomen(context)),
        const Icon(Icons.chevron_right, size: 16),
        _crumb(_product.category,
            () => AppNav.toCategory(context, _product.category)),
        const Icon(Icons.chevron_right, size: 16),
        _crumb(_product.name, null),
      ],
    );
  }

  Widget _thumbnails(Axis direction) {
    final List<Widget> items = [
      for (int i = 0; i < 4; i++)
        GestureDetector(
          onTap: () => setState(() => _selectedImage = i),
          child: Container(
            width: 70,
            height: 90,
            margin: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: _selectedImage == i ? AppColors.brown : AppColors.border,
                width: _selectedImage == i ? 2 : 1,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: ProductImage(
                product: _product,
                overrideColor: Color.lerp(_product.color, Colors.white, i * 0.18),
              ),
            ),
          ),
        ),
    ];
    return direction == Axis.vertical ? Column(children: items) : Row(children: items);
  }

  Widget _mainImage() {
    return AspectRatio(
      aspectRatio: 0.8,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: ProductImage(
          product: _product,
          overrideColor: Color.lerp(_product.color, Colors.white, _selectedImage * 0.18),
        ),
      ),
    );
  }

  Widget _details() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(_product.name, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        Text('Rs. ${_product.price}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
        const SizedBox(height: 10),
        Row(
          children: [
            for (int i = 0; i < 4; i++) const Icon(Icons.star, size: 18, color: AppColors.star),
            const Icon(Icons.star_half, size: 18, color: AppColors.star),
            const SizedBox(width: 8),
            Text('${_product.rating}  (${_product.reviews} Reviews)',
                style: const TextStyle(fontSize: 13, color: AppColors.textGrey)),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          'Lightweight and comfortable, perfect for casual outings '
          'and everyday wear. Made with soft, breathable fabric to keep you cool all day long.',
          style: TextStyle(fontSize: 13, color: AppColors.textGrey, height: 1.5),
        ),
        const Divider(height: 36),
        Wrap(
          spacing: 60,
          runSpacing: 20,
          children: [_sizeSelector(), _colorSelector()],
        ),
        const SizedBox(height: 20),
        const Text('Quantity', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        _quantitySelector(),
        const SizedBox(height: 24),
        _buttons(),
        const SizedBox(height: 16),
        _accordion('Product Details', 'Fabric: soft cotton blend. Machine washable.'),
        _accordion('Size Guide', 'S = 36, M = 38, L = 40, XL = 42 (chest in inches).'),
        _accordion('Delivery & Returns', 'Delivery in 3-5 days. Easy returns within 7 days.'),
      ],
    );
  }

  Widget _sizeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Size', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: _sizes.map((s) {
            final bool selected = s == _selectedSize;
            return GestureDetector(
              onTap: () => setState(() => _selectedSize = s),
              child: Container(
                width: 44,
                height: 38,
                margin: const EdgeInsets.only(right: 8),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? AppColors.brown : Colors.white,
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(s, style: TextStyle(color: selected ? Colors.white : AppColors.textDark)),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _colorSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Color', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (int i = 0; i < _colors.length; i++)
              GestureDetector(
                onTap: () => setState(() => _selectedColor = i),
                child: Container(
                  width: 30,
                  height: 30,
                  margin: const EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    color: _colors[i],
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _selectedColor == i ? AppColors.brown : AppColors.border,
                      width: _selectedColor == i ? 2 : 1,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _quantitySelector() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.remove, size: 18),
            onPressed: () {
              if (_quantity > 1) setState(() => _quantity--);
            },
          ),
          Text('$_quantity', style: const TextStyle(fontSize: 15)),
          IconButton(
            icon: const Icon(Icons.add, size: 18),
            onPressed: () => setState(() => _quantity++),
          ),
        ],
      ),
    );
  }

  Widget _buttons() {
    final controller = getOrderController();

    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Added to cart')),
              );
            },
            icon: const Icon(Icons.shopping_bag_outlined),
            label: const Text('Add to Cart'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.brown,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Obx(
            () => ElevatedButton(
              onPressed: controller.isPlacing.value
                  ? null
                  : () => _buyNow(controller),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.beige,
                foregroundColor: AppColors.brown,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Text(
                controller.isPlacing.value ? 'Placing Order...' : 'Buy Now',
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _buyNow(OrderController controller) async {
    try {
      final order = await controller.placeOrder(
        PlaceOrderRequest(
          items: [
            OrderItem(
              productId: _product.name,
              name: _product.name,
              imageUrl: _product.image ?? '',
              size: _selectedSize,
              color: _colorNames[_selectedColor],
              unitPrice: _product.price.toDouble(),
              quantity: _quantity,
            ),
          ],
          address: const ShippingAddress(
            fullName: 'Samrina Prajapati',
            phone: '9801234567',
            province: 'Bagmati',
            district: 'Kathmandu',
            municipality: 'Kathmandu Metropolitan',
            street: 'Ward 3, Lazimpat',
          ),
          paymentMethod: PaymentMethod.cod,
        ),
      );

      if (!mounted) return;
      Get.to(() => OrderConfirmationPage(orderId: order.id));
    } catch (error) {
      if (!mounted) return;
      Get.snackbar(
        'Could not place order',
        error.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Widget _accordion(String title, String content) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        shape: const Border(),
        collapsedShape: const Border(),
        title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
        childrenPadding: const EdgeInsets.only(bottom: 12),
        expandedAlignment: Alignment.centerLeft,
        children: [
          Text(content, style: const TextStyle(fontSize: 13, color: AppColors.textGrey)),
        ],
      ),
    );
  }
}

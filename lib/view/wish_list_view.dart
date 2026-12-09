import 'package:flutter/material.dart';

class WishListView extends StatefulWidget {
  const WishListView({super.key});

  @override
  State<WishListView> createState() => _WishListViewState();
}

class _WishListViewState extends State<WishListView> {
  final List<Map<String, String>> items = [
    {
      'name': 'Women Floral Summer Dress',
      'size': 'Size: M',
      'price': 'Rs. 2,499',
      'image': 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=500&q=80',
    },
    {
      'name': 'Classic White Cotton Shirt',
      'size': 'Size: L',
      'price': 'Rs. 1,899',
      'image': 'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?auto=format&fit=crop&w=500&q=80',
    },
    {
      'name': 'Blue Denim Jacket',
      'size': 'Size: M',
      'price': 'Rs. 3,299',
      'image': 'https://images.unsplash.com/photo-1523206489230-c012c64b2b48?auto=format&fit=crop&w=500&q=80',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F7F7),
        appBar: AppBar(
          title: const Text('My Wishlist'),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.shopping_cart_outlined),
            ),
          ],
          bottom: const TabBar(
            labelColor: Color(0xFFFF6A00),
            unselectedLabelColor: Colors.grey,
            indicatorColor: Color(0xFFFF6A00),
            tabs: [
              Tab(text: 'All'),
              Tab(text: 'Continue Shopping'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildWishlist(),
            const Center(child: Text('Continue shopping')),
          ],
        ),
      ),
    );
  }

  Widget _buildWishlist() {
    if (items.isEmpty) {
      return const Center(child: Text('Your wishlist is empty'));
    }

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              return _buildItem(index);
            },
          ),
        ),
        SizedBox(
          width: double.infinity,
          height: 58,
          child: ElevatedButton(
            onPressed: _addAllToCart,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6A00),
              foregroundColor: Colors.white,
              shape: const RoundedRectangleBorder(),
            ),
            child: const Text('ADD ALL TO CART'),
          ),
        ),
      ],
    );
  }

  Widget _buildItem(int index) {
    final item = items[index];

    return Card(
      margin: const EdgeInsets.only(top: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Image.network(
              item['image']!,
              width: 100,
              height: 110,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 100,
                  height: 110,
                  color: Colors.black12,
                  child: const Icon(Icons.checkroom, size: 40),
                );
              },
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item['name']!),
                  const SizedBox(height: 6),
                  Text(item['size']!),
                  const SizedBox(height: 6),
                  Text(
                    item['price']!,
                    style: const TextStyle(
                      color: Color(0xFFFF6A00),
                      fontSize: 18,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        items.removeAt(index);
                      });
                    },
                    icon: const Icon(Icons.delete_outline),
                    tooltip: 'Remove from wishlist',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _addAllToCart() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${items.length} items added to cart')),
    );
  }
}

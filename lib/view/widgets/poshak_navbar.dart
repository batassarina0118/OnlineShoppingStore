import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';
import '../home_view.dart';
import '../categories_view.dart';
import '../products_view.dart';
import '../cart_view.dart';
import '../wish_list_view.dart';
import '../profile_view.dart';

// The top bar shown on every page.
// Wide screens: full bar. Phones: logo + menu icon + search icon.
class PoshakNavBar extends StatefulWidget {
  final List<String> links; // e.g. ['Home', 'Categories']
  final String activeLink; // the underlined one

  const PoshakNavBar({super.key, this.links = const [], this.activeLink = ''});

  @override
  State<PoshakNavBar> createState() => _PoshakNavBarState();
}

class _PoshakNavBarState extends State<PoshakNavBar> {
  bool _showSearch = false; // phone only: is the search box open?
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Opens the Products page with only the matching products
  void _search(String text) {
    final q = text.trim();
    if (q.isEmpty) return;
    FocusScope.of(context).unfocus();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ProductsView(query: q)),
    );
  }

  void _openLink(String label) {
    if (label == widget.activeLink) return;
    final Widget page;
    if (label == 'Home') {
      page = const HomeView();
    } else if (label == 'Categories') {
      page = const CategoriesView();
    } else {
      page = const ProductsView();
    }
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => page));
  }

  void _openMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final label in widget.links)
              ListTile(
                title: Text(
                  label,
                  style: TextStyle(
                    fontWeight: label == widget.activeLink
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: label == widget.activeLink
                        ? AppColors.brown
                        : AppColors.textDark,
                  ),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  _openLink(label);
                },
              ),
          ],
        ),
      ),
    );
  }

  void _openCart() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const CartView()));
  }

  void _openWishlist() {
    Navigator.push(
        context, MaterialPageRoute(builder: (_) => const WishListView()));
  }

  void _openProfile() {
    Navigator.push(
        context, MaterialPageRoute(builder: (_) => const ProfileView()));
  }

  Widget _searchField() {
    return TextField(
      controller: _searchController,
      textInputAction: TextInputAction.search,
      onSubmitted: _search,
      decoration: InputDecoration(
        hintText: 'Search for clothes, brands, etc...',
        hintStyle: const TextStyle(fontSize: 13, color: AppColors.textGrey),
        prefixIcon: const Icon(Icons.search, size: 20),
        isDense: true,
        filled: true,
        fillColor: AppColors.background,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.border),
        ),
      ),
    );
  }

  Widget _logo() {
    return GestureDetector(
      onTap: () => Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HomeView()),
        (route) => false,
      ),
      child: const Row(
        children: [
          Icon(Icons.checkroom, color: AppColors.brown, size: 28),
          SizedBox(width: 8),
          Text(
            'Poshak',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }

  Widget _avatar() {
    return const CircleAvatar(
      radius: 16,
      backgroundColor: AppColors.brown,
      child: Text('P', style: TextStyle(color: Colors.white, fontSize: 14)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isWide = MediaQuery.of(context).size.width > 900;

    return Container(
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isWide ? 24 : 8,
              vertical: 14,
            ),
            child: isWide ? _wideRow() : _phoneRow(),
          ),
          // Phone only: search box that opens under the bar
          if (!isWide && _showSearch)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: _searchField(),
            ),
        ],
      ),
    );
  }

  // ---------- Wide screens (Chrome, tablets) ----------
  Widget _wideRow() {
    return Row(
      children: [
        _logo(),
        for (final label in widget.links)
          Padding(
            padding: const EdgeInsets.only(left: 28),
            child: InkWell(
              onTap: () => _openLink(label),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 4),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: label == widget.activeLink
                          ? AppColors.brown
                          : Colors.transparent,
                      width: 2,
                    ),
                  ),
                ),
                child: Text(label, style: const TextStyle(fontSize: 14)),
              ),
            ),
          ),
        Expanded(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: _searchField(),
            ),
          ),
        ),
        IconButton(
          tooltip: 'Wishlist',
          onPressed: _openWishlist,
          icon: const Icon(Icons.favorite_border),
        ),
        const SizedBox(width: 10),
        IconButton(
          tooltip: 'Cart',
          onPressed: _openCart,
          icon: const Icon(Icons.shopping_bag_outlined),
        ),
        const SizedBox(width: 10),
        InkWell(
          onTap: _openProfile,
          child: Row(
            children: [
              _avatar(),
              const SizedBox(width: 8),
              const Text('Samrina', style: TextStyle(fontSize: 14)),
              const Icon(Icons.keyboard_arrow_down),
            ],
          ),
        ),
      ],
    );
  }

  // ---------- Phones ----------
  Widget _phoneRow() {
    return Row(
      children: [
        if (widget.links.isNotEmpty)
          IconButton(
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.menu),
            onPressed: _openMenu,
          )
        else
          const SizedBox(width: 8),
        _logo(),
        const Spacer(),
        IconButton(
          visualDensity: VisualDensity.compact,
          icon: Icon(_showSearch ? Icons.close : Icons.search),
          onPressed: () => setState(() => _showSearch = !_showSearch),
        ),
        IconButton(
          visualDensity: VisualDensity.compact,
          tooltip: 'Wishlist',
          icon: const Icon(Icons.favorite_border),
          onPressed: _openWishlist,
        ),
        IconButton(
          visualDensity: VisualDensity.compact,
          tooltip: 'Cart',
          icon: const Icon(Icons.shopping_bag_outlined),
          onPressed: _openCart,
        ),
        InkWell(
          onTap: _openProfile,
          child: Padding(
            padding: const EdgeInsets.only(left: 4, right: 4),
            child: _avatar(),
          ),
        ),
      ],
    );
  }
}
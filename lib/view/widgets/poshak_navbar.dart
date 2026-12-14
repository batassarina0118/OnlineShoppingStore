import 'package:flutter/material.dart';

import '../home_view.dart';
import '../products_view.dart';
import '../wish_list_view.dart';
import '../../utils/app_colors.dart';
import '../profile_view.dart'; // CHANGE 1: was '../personal_info_view.dart'

// The top bar (logo, links, search, icons, user) shown on every page.
class PoshakNavBar extends StatelessWidget {
  final List<String> links; // e.g. ['Home', 'Categories']
  final String activeLink; // the underlined one

  const PoshakNavBar({super.key, this.links = const [], this.activeLink = ''});

  void _openLink(BuildContext context, String label) {
    if (label == activeLink) return;
    final Widget page = label == 'Home'
        ? const HomeView()
        : const ProductsView();
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final bool isWide = MediaQuery.of(context).size.width > 900;

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      child: Row(
        children: [
          // Logo
          GestureDetector(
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
          ),

          // Links
          if (isWide)
            for (final label in links)
              Padding(
                padding: const EdgeInsets.only(left: 28),
                child: InkWell(
                  onTap: () => _openLink(context, label),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: label == activeLink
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

          // Search box (only on wide screens)
          if (isWide)
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 380),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search for clothes, brands, etc...',
                      hintStyle: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textGrey,
                      ),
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
                  ),
                ),
              ),
            )
          else
            const Spacer(),

          // Icons + user
          IconButton(
            tooltip: 'Wishlist',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const WishListView()),
              );
            },
            icon: const Icon(Icons.favorite_border),
          ),
          const SizedBox(width: 18),
          const Icon(Icons.shopping_bag_outlined),
          const SizedBox(width: 18),

          // Profile avatar: opens the Profile page
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                // CHANGE 2: was const PersonalInfoView()
                MaterialPageRoute(builder: (_) => const ProfileView()),
              );
            },
            child: const CircleAvatar(
              radius: 16,
              backgroundColor: AppColors.brown,
              child: Text(
                'P',
                style: TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),
          ),
          if (isWide) ...const [
            SizedBox(width: 8),
            Text('Samrina', style: TextStyle(fontSize: 14)),
            Icon(Icons.keyboard_arrow_down),
          ],
        ],
      ),
    );
  }
}
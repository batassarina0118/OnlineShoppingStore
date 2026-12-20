import 'package:flutter/material.dart';
import '../model/user_model.dart';
import 'personal_info_view.dart';
import 'login_view.dart';
import 'wish_list_view.dart';
import 'package:online_shopping/features/orders/presentation/orders_page.dart';

const kBrown = Color(0xFF8B5A2B);
const kCream = Color(0xFFF8F4EE);

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  Widget build(BuildContext context) {
    final user = UserModel.currentUser;

    return Scaffold(
      backgroundColor: kCream,
    appBar: AppBar(
  backgroundColor: kCream,
  elevation: 0,
  iconTheme: const IconThemeData(color: kBrown),
  title: const Text('Profile',
      style: TextStyle(color: kBrown, fontWeight: FontWeight.bold)),
),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header card: avatar, name, email
          _card(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: kBrown,
                    child: Text(user.initial,
                        style: const TextStyle(
                            fontSize: 26,
                            color: Colors.white,
                            fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 12),
                  Text(user.fullName,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(user.email, style: const TextStyle(color: Colors.grey)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Menu card
          _card(
            child: Column(
              children: [
                _menuItem(Icons.person_outline, 'Personal Information',
                    () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const PersonalInfoView()),
                  );
                  setState(() {}); // refresh name/email after editing
                }),
                const Divider(height: 1),
                _menuItem(Icons.shopping_bag_outlined, 'My Orders', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const OrdersPage()),
                  );
                }),
                const Divider(height: 1),
                               _menuItem(Icons.favorite_border, 'Wishlist', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const WishListView()),
                  );
                }),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.logout, color: Colors.red),
                  title: const Text('Logout',
                      style: TextStyle(
                          color: Colors.red, fontWeight: FontWeight.w600)),
                  onTap: _logout,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

   Widget _card({required Widget child}) => Material(
        color: Colors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: Colors.black12),
        ),
        child: child,
      );

  Widget _menuItem(IconData icon, String title, VoidCallback onTap) => ListTile(
        leading: Icon(icon, color: kBrown),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      );

  void _comingSoon(String name) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$name coming soon')));
  }

  void _logout() {
    // Clears all screens and goes back to login
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginView()),
      (route) => false,
    );
  }
}
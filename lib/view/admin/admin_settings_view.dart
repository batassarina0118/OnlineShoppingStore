import 'package:flutter/material.dart';
import '../../model/admin_settings_model.dart';
import '../../utils/validators.dart';
import 'admin_drawer.dart';
import 'admin_theme.dart';


class AdminSettingsView extends StatefulWidget {
  const AdminSettingsView({super.key});

  @override
  State<AdminSettingsView> createState() => _AdminSettingsViewState();
}

class _AdminSettingsViewState extends State<AdminSettingsView> {
  final _storeFormKey = GlobalKey<FormState>();
  late final TextEditingController _storeName;
  late final TextEditingController _storeEmail;
  late final TextEditingController _storePhone;
  late final TextEditingController _storeAddress;

  @override
  void initState() {
    super.initState();
    _storeName = TextEditingController(text: AdminSettings.storeName);
    _storeEmail = TextEditingController(text: AdminSettings.storeEmail);
    _storePhone = TextEditingController(text: AdminSettings.storePhone);
    _storeAddress = TextEditingController(text: AdminSettings.storeAddress);
  }

  @override
  void dispose() {
    _storeName.dispose();
    _storeEmail.dispose();
    _storePhone.dispose();
    _storeAddress.dispose();
    super.dispose();
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  void _saveStore() {
    if (!_storeFormKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() {
      AdminSettings.storeName = _storeName.text.trim();
      AdminSettings.storeEmail = _storeEmail.text.trim();
      AdminSettings.storePhone = _storePhone.text.trim();
      AdminSettings.storeAddress = _storeAddress.text.trim();
    });
    _showMessage('Store information saved');
  }

  Future<void> _changePassword() async {
    final current = TextEditingController();
    final newPass = TextEditingController();
    final confirm = TextEditingController();
    final formKey = GlobalKey<FormState>();

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Change Password'),
        content: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: current,
                  obscureText: true,
                  decoration: _decoration('Current password'),
                  validator: (v) => v == AdminSettings.adminPassword
                      ? null
                      : 'Current password is incorrect',
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: newPass,
                  obscureText: true,
                  decoration: _decoration('New password'),
                  validator: Validators.password,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: confirm,
                  obscureText: true,
                  decoration: _decoration('Confirm new password'),
                  validator: (v) =>
                      Validators.confirmPassword(v, newPass.text),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: kAdminBrown, foregroundColor: Colors.white),
            onPressed: () {
              if (formKey.currentState!.validate()) Navigator.pop(ctx, true);
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );

    if (saved == true && mounted) {
      AdminSettings.adminPassword = newPass.text;
      _showMessage('Password changed');
    }
  }

  InputDecoration _decoration(String label, {IconData? icon}) {
    return InputDecoration(
      labelText: label,
      prefixIcon: icon == null ? null : Icon(icon),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
    );
  }

  Widget _section({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: kAdminBrown, size: 20),
                const SizedBox(width: 8),
                Text(title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 14),
            child,
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kAdminCream,
      drawer: const AdminDrawer(current: 'Settings'),
      appBar: AppBar(
        backgroundColor: kAdminCream,
        elevation: 0,
        iconTheme: const IconThemeData(color: kAdminBrown),
        title: const Text('Settings',
            style: TextStyle(color: kAdminBrown, fontWeight: FontWeight.bold)),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Admin account header
              Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: kAdminBrown,
                        child: Text(
                          AdminSettings.adminName[0].toUpperCase(),
                          style: const TextStyle(
                              fontSize: 22,
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(AdminSettings.adminName,
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 2),
                          Text(AdminSettings.adminEmail,
                              style: const TextStyle(color: Colors.black54)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Store information
              _section(
                title: 'Store Information',
                icon: Icons.storefront_outlined,
                child: Form(
                  key: _storeFormKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _storeName,
                        decoration:
                            _decoration('Store name', icon: Icons.store),
                        validator: (v) =>
                            (v == null || v.trim().length < 2)
                                ? 'Enter the store name'
                                : null,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _storeEmail,
                        keyboardType: TextInputType.emailAddress,
                        decoration: _decoration('Contact email',
                            icon: Icons.mail_outline),
                        validator: Validators.email,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _storePhone,
                        keyboardType: TextInputType.phone,
                        decoration: _decoration('Phone number',
                            icon: Icons.phone_outlined),
                        validator: (v) {
                          // Nepali mobile: 10 digits starting with 98 or 97
                          if (v == null ||
                              !RegExp(r'^9[78]\d{8}$').hasMatch(v.trim())) {
                            return 'Enter a 10-digit number starting with 98 or 97';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _storeAddress,
                        decoration: _decoration('Address',
                            icon: Icons.location_on_outlined),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Address is required'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 46,
                        child: ElevatedButton(
                          onPressed: _saveStore,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kAdminBrown,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text('Save Store Info'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Inventory
              _section(
                title: 'Inventory',
                icon: Icons.inventory_2_outlined,
                child: Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Low stock level',
                              style: TextStyle(fontWeight: FontWeight.w600)),
                          SizedBox(height: 2),
                          Text(
                            'Products with this many items or fewer are marked Low',
                            style: TextStyle(
                                fontSize: 12, color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline),
                      onPressed: AdminSettings.lowStockLimit > 1
                          ? () => setState(() => AdminSettings.lowStockLimit--)
                          : null,
                    ),
                    Text('${AdminSettings.lowStockLimit}',
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline,
                          color: kAdminBrown),
                      onPressed: AdminSettings.lowStockLimit < 50
                          ? () => setState(() => AdminSettings.lowStockLimit++)
                          : null,
                    ),
                  ],
                ),
              ),

              // Notifications
              _section(
                title: 'Notifications',
                icon: Icons.notifications_none,
                child: Column(
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      activeTrackColor: kAdminBrown,
                      title: const Text('New order alerts'),
                      value: AdminSettings.newOrderAlerts,
                      onChanged: (v) =>
                          setState(() => AdminSettings.newOrderAlerts = v),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      activeTrackColor: kAdminBrown,
                      title: const Text('Low stock alerts'),
                      value: AdminSettings.lowStockAlerts,
                      onChanged: (v) =>
                          setState(() => AdminSettings.lowStockAlerts = v),
                    ),
                  ],
                ),
              ),

              // Security
              _section(
                title: 'Security',
                icon: Icons.lock_outline,
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Change password'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _changePassword,
                ),
              ),

              // About
              const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Text('Poshak Admin Panel  •  Version 1.0',
                      style: TextStyle(fontSize: 12, color: Colors.black45)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
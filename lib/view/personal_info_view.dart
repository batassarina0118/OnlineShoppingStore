import 'package:flutter/material.dart';
import '../model/user_model.dart';
import 'profile_view.dart' show kBrown, kCream;

class PersonalInfoView extends StatefulWidget {
  const PersonalInfoView({super.key});

  @override
  State<PersonalInfoView> createState() => _PersonalInfoViewState();
}

class _PersonalInfoViewState extends State<PersonalInfoView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _email;
  late final TextEditingController _phone;
  late final TextEditingController _address;

  @override
  void initState() {
    super.initState();
    final u = UserModel.currentUser;
    // Pre-fill the fields with the saved details
    _name = TextEditingController(text: u.fullName);
    _email = TextEditingController(text: u.email);
    _phone = TextEditingController(text: u.phone);
    _address = TextEditingController(text: u.address);
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _address.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final u = UserModel.currentUser;
    u.fullName = _name.text.trim();
    u.email = _email.text.trim();
    u.phone = _phone.text.trim();
    u.address = _address.text.trim();
    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Changes saved')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kCream,
      appBar: AppBar(
        backgroundColor: kCream,
        elevation: 0,
        iconTheme: const IconThemeData(color: kBrown),
        title: const Text('Personal Information',
            style: TextStyle(color: kBrown, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.black12),
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 38,
                        backgroundColor: kBrown,
                        child: Text(UserModel.currentUser.initial,
                            style: const TextStyle(
                                fontSize: 28,
                                color: Colors.white,
                                fontWeight: FontWeight.bold)),
                      ),
                      const Positioned(
                        right: 0,
                        bottom: 0,
                        child: CircleAvatar(
                          radius: 12,
                          backgroundColor: Color(0xFF4A3220),
                          child: Icon(Icons.camera_alt,
                              size: 13, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                _field('Full Name', _name, Icons.person_outline, (v) {
                  if (v == null || v.trim().length < 3) {
                    return 'Enter your full name (at least 3 letters)';
                  }
                  return null;
                }),
                _field('Email Address', _email, Icons.mail_outline, (v) {
                  if (v == null ||
                      !RegExp(r'^[\w.-]+@[\w-]+\.[a-zA-Z]{2,}$')
                          .hasMatch(v.trim())) {
                    return 'Enter a valid email';
                  }
                  return null;
                }, keyboard: TextInputType.emailAddress),
                _field('Phone Number', _phone, Icons.phone_outlined, (v) {
                  // Nepali mobile: 10 digits starting with 98 or 97
                  if (v == null || !RegExp(r'^9[78]\d{8}$').hasMatch(v.trim())) {
                    return 'Enter a 10-digit number starting with 98 or 97';
                  }
                  return null;
                }, keyboard: TextInputType.phone),
                _field('Address', _address, Icons.location_on_outlined, (v) {
                  if (v == null || v.trim().isEmpty) return 'Address is required';
                  return null;
                }),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kBrown,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: _save,
                    child: const Text('Save Changes',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _field(String label, TextEditingController c, IconData icon,
      String? Function(String?) validator,
      {TextInputType keyboard = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style:
                  const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
          const SizedBox(height: 6),
          TextFormField(
            controller: c,
            keyboardType: keyboard,
            validator: validator,
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: Colors.grey),
              filled: true,
              fillColor: const Color(0xFFF5EFE8),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
// Fake customer data for the admin area (no backend yet).
// The emails match the ones in admin_order_model.dart,
// so each customer's orders can be found.

class AdminCustomer {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String address;
  final DateTime joined;
  bool blocked;

  AdminCustomer({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.joined,
    this.blocked = false,
  });

  String get initial =>
      name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase();
}

class AdminCustomers {
  static final List<AdminCustomer> all = [
    AdminCustomer(
      id: 'C-001',
      name: 'Anisha Sharma',
      email: 'anisha@gmail.com',
      phone: '9801234567',
      address: 'Baneshwor, Kathmandu',
      joined: DateTime(2026, 6, 12),
    ),
    AdminCustomer(
      id: 'C-002',
      name: 'Rita Thapa',
      email: 'rita@gmail.com',
      phone: '9812345678',
      address: 'Lakeside, Pokhara',
      joined: DateTime(2026, 7, 3),
    ),
    AdminCustomer(
      id: 'C-003',
      name: 'Sita Gurung',
      email: 'sita@gmail.com',
      phone: '9823456789',
      address: 'Patan, Lalitpur',
      joined: DateTime(2026, 8, 19),
    ),
    AdminCustomer(
      id: 'C-004',
      name: 'Mina Rai',
      email: 'mina@gmail.com',
      phone: '9834567890',
      address: 'Dharan, Sunsari',
      joined: DateTime(2026, 9, 7),
    ),
    AdminCustomer(
      id: 'C-005',
      name: 'Pooja Karki',
      email: 'pooja@gmail.com',
      phone: '9845678901',
      address: 'Bhaktapur',
      joined: DateTime(2026, 10, 1),
    ),
    AdminCustomer(
      id: 'C-006',
      name: 'Sunita Magar',
      email: 'sunita@gmail.com',
      phone: '9856789012',
      address: 'Butwal, Rupandehi',
      joined: DateTime(2026, 10, 22),
    ),
    AdminCustomer(
      id: 'C-007',
      name: 'Kabita Shrestha',
      email: 'kabita@gmail.com',
      phone: '9867890123',
      address: 'Biratnagar, Morang',
      joined: DateTime(2026, 11, 15),
    ),
    AdminCustomer(
      id: 'C-008',
      name: 'Nisha Lama',
      email: 'nisha@gmail.com',
      phone: '9878901234',
      address: 'Hetauda, Makwanpur',
      joined: DateTime(2026, 12, 2),
      blocked: true,
    ),
  ];
}
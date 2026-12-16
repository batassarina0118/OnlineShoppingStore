// Fake order data for the admin area (no backend yet).

enum OrderStatus { pending, shipped, delivered }

extension OrderStatusX on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.shipped:
        return 'Shipped';
      case OrderStatus.delivered:
        return 'Delivered';
    }
  }
}

class OrderItem {
  final String name;
  final int qty;
  final double price;
  const OrderItem(this.name, this.qty, this.price);

  double get total => qty * price;
}

class AdminOrder {
  final String id;
  final String customerName;
  final String email;
  final String phone;
  final String address;
  final DateTime date;
  final List<OrderItem> items;
  final String payment;
  OrderStatus status;

  AdminOrder({
    required this.id,
    required this.customerName,
    required this.email,
    required this.phone,
    required this.address,
    required this.date,
    required this.items,
    required this.payment,
    this.status = OrderStatus.pending,
  });

  double get total => items.fold<double>(0, (sum, i) => sum + i.total);
  int get itemCount => items.fold<int>(0, (sum, i) => sum + i.qty);
}

class AdminOrders {
  static const List<String> _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  // 1999 -> "1,999"
  static String money(double v) {
    return v.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (m) => ',',
        );
  }

  // DateTime -> "12 Dec 2026"
  static String dateText(DateTime d) =>
      '${d.day} ${_months[d.month - 1]} ${d.year}';

  static final List<AdminOrder> all = [
    AdminOrder(
      id: 'PO-1001',
      customerName: 'Anisha Sharma',
      email: 'anisha@gmail.com',
      phone: '9801234567',
      address: 'Baneshwor, Kathmandu',
      date: DateTime(2026, 12, 14),
      payment: 'eSewa',
      status: OrderStatus.pending,
      items: const [
        OrderItem('Floral Maxi Dress', 1, 1999),
        OrderItem('Tan Shoulder Bag', 1, 1599),
      ],
    ),
    AdminOrder(
      id: 'PO-1002',
      customerName: 'Rita Thapa',
      email: 'rita@gmail.com',
      phone: '9812345678',
      address: 'Lakeside, Pokhara',
      date: DateTime(2026, 12, 13),
      payment: 'Cash on Delivery',
      status: OrderStatus.shipped,
      items: const [
        OrderItem('Cotton Kurta Set', 2, 1499),
      ],
    ),
    AdminOrder(
      id: 'PO-1003',
      customerName: 'Sita Gurung',
      email: 'sita@gmail.com',
      phone: '9823456789',
      address: 'Patan, Lalitpur',
      date: DateTime(2026, 12, 10),
      payment: 'Khalti',
      status: OrderStatus.delivered,
      items: const [
        OrderItem('Trench Coat', 1, 2499),
        OrderItem('Basic Black Top', 2, 899),
      ],
    ),
    AdminOrder(
      id: 'PO-1004',
      customerName: 'Mina Rai',
      email: 'mina@gmail.com',
      phone: '9834567890',
      address: 'Dharan, Sunsari',
      date: DateTime(2026, 12, 8),
      payment: 'eSewa',
      status: OrderStatus.delivered,
      items: const [
        OrderItem('High Waist Jeans', 1, 1699),
      ],
    ),
    AdminOrder(
      id: 'PO-1005',
      customerName: 'Pooja Karki',
      email: 'pooja@gmail.com',
      phone: '9845678901',
      address: 'Bhaktapur',
      date: DateTime(2026, 12, 5),
      payment: 'Cash on Delivery',
      status: OrderStatus.pending,
      items: const [
        OrderItem('Linen Top', 3, 1099),
        OrderItem('A-Line Kurta', 1, 1399),
      ],
    ),
    AdminOrder(
      id: 'PO-1006',
      customerName: 'Anisha Sharma',
      email: 'anisha@gmail.com',
      phone: '9801234567',
      address: 'Baneshwor, Kathmandu',
      date: DateTime(2026, 11, 28),
      payment: 'Khalti',
      status: OrderStatus.delivered,
      items: const [
        OrderItem('Oversized Shirt', 2, 1299),
      ],
    ),
    AdminOrder(
      id: 'PO-1007',
      customerName: 'Sunita Magar',
      email: 'sunita@gmail.com',
      phone: '9856789012',
      address: 'Butwal, Rupandehi',
      date: DateTime(2026, 11, 20),
      payment: 'eSewa',
      status: OrderStatus.delivered,
      items: const [
        OrderItem('Embroidered Kurta', 1, 1799),
        OrderItem('Tan Shoulder Bag', 1, 1599),
      ],
    ),
    AdminOrder(
      id: 'PO-1008',
      customerName: 'Rita Thapa',
      email: 'rita@gmail.com',
      phone: '9812345678',
      address: 'Lakeside, Pokhara',
      date: DateTime(2026, 11, 12),
      payment: 'Cash on Delivery',
      status: OrderStatus.shipped,
      items: const [
        OrderItem('Floral Maxi Dress', 1, 1999),
      ],
    ),
  ];
}
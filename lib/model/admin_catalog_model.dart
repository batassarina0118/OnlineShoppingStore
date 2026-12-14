class AdminCategory {
  final int id;
  String name;
  AdminCategory({required this.id, required this.name});
}

class AdminProduct {
  final int id;
  String name;
  int categoryId;
  double price;
  int stock;
  String description;

  AdminProduct({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.price,
    required this.stock,
    this.description = '',
  });
}

/// In-memory dummy data shared by all admin pages.
class AdminStore {
  static int _nextCategoryId = 5;
  static int _nextProductId = 6;

  static int nextCategoryId() => _nextCategoryId++;
  static int nextProductId() => _nextProductId++;

  static final List<AdminCategory> categories = [
    AdminCategory(id: 1, name: 'Men'),
    AdminCategory(id: 2, name: 'Women'),
    AdminCategory(id: 3, name: 'Kids'),
    AdminCategory(id: 4, name: 'Accessories'),
  ];

  static final List<AdminProduct> products = [
    AdminProduct(
        id: 1, name: 'Cotton Shirt', categoryId: 1, price: 1200, stock: 25,
        description: 'Slim fit cotton shirt'),
    AdminProduct(
        id: 2, name: 'Denim Jacket', categoryId: 1, price: 3500, stock: 4,
        description: 'Classic blue denim jacket'),
    AdminProduct(
        id: 3, name: 'Floral Kurta', categoryId: 2, price: 2200, stock: 12,
        description: 'Printed cotton kurta'),
    AdminProduct(
        id: 4, name: 'Kids T-Shirt', categoryId: 3, price: 650, stock: 0,
        description: 'Soft cotton t-shirt'),
    AdminProduct(
        id: 5, name: 'Leather Belt', categoryId: 4, price: 900, stock: 18,
        description: 'Genuine leather belt'),
  ];

  static String categoryName(int id) {
    for (final c in categories) {
      if (c.id == id) return c.name;
    }
    return 'Uncategorized';
  }

  static bool categoryInUse(int id) => products.any((p) => p.categoryId == id);
}
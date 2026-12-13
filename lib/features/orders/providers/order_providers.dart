import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/mock_order_repository.dart';
import '../data/order_repository.dart';
import '../models/order.dart';

/// THE ONE LINE you change when the backend is ready:
/// MockOrderRepository() -> RemoteOrderRepository(...)
final orderRepositoryProvider = Provider<OrderRepository>(
  (ref) => MockOrderRepository(),
);

class OrderNotifier extends AsyncNotifier<List<Order>> {
  OrderRepository get _repo => ref.read(orderRepositoryProvider);

  @override
  Future<List<Order>> build() => _repo.getOrders();

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  /// Called by the Checkout screen. Returns the created order.
  Future<Order> place(PlaceOrderRequest request) async {
    final current = await future;
    final order = await _repo.placeOrder(request);
    state = AsyncData([order, ...current]);
    return order;
  }

  Future<void> cancel(String id, {String? reason}) async {
    final current = await future;
    final updated = await _repo.cancelOrder(id, reason: reason);
    state = AsyncData([
      for (final o in current)
        if (o.id == id) updated else o,
    ]);
  }
}

final ordersProvider = AsyncNotifierProvider<OrderNotifier, List<Order>>(
  OrderNotifier.new,
);

/// Looks up one order from the already-loaded list.
final orderByIdProvider = Provider.family<AsyncValue<Order?>, String>((
  ref,
  id,
) {
  return ref
      .watch(ordersProvider)
      .whenData((list) => list.where((o) => o.id == id).firstOrNull);
});

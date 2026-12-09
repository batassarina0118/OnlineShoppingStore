import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:online_shopping/features/orders/data/mock_order_repository.dart';
import 'package:online_shopping/features/orders/data/order_repository.dart';
import 'package:online_shopping/features/orders/models/order.dart';

final orderRepositoryProvider = Provider<OrderRepository>(
  (ref) => MockOrderRepository(),
);

class OrderNotifier extends AsyncNotifier<List<Order>> {
  OrderRepository get _repo => ref.read(orderRepositoryProvider);

  @override
  Future<List<Order>> build() async => _repo.getOrders();

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<Order> place(PlaceOrderRequest request) async {
    final order = await _repo.placeOrder(request);
    state = AsyncData([order, ...state.value ?? <Order>[]]);
    return order;
  }

  Future<void> cancel(String id, {String? reason}) async {
    final updated = await _repo.cancelOrder(id, reason: reason);
    state = AsyncData([
      for (final o in state.value ?? <Order>[])
        if (o.id == id) updated else o,
    ]);
  }
}

final ordersProvider = AsyncNotifierProvider<OrderNotifier, List<Order>>(
  OrderNotifier.new,
);

final orderByIdProvider = Provider.family<AsyncValue<Order?>, String>((
  ref,
  id,
) {
  return ref
      .watch(ordersProvider)
      .whenData((list) => list.where((o) => o.id == id).firstOrNull);
});

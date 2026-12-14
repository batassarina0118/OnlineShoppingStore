import 'package:get/get.dart';

import '../data/mock_order_repository.dart';
import '../data/order_repository.dart';
import '../models/order.dart';

class OrderController extends GetxController {
  OrderController({OrderRepository? repository})
    : repository = repository ?? MockOrderRepository();

  final OrderRepository repository;

  final RxList<Order> orders = <Order>[].obs;
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;
  final RxBool isPlacing = false.obs;
  final RxBool isCancelling = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadOrders();
  }

  Future<void> loadOrders() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final loadedOrders = await repository.getOrders();
      orders.assignAll(loadedOrders);
    } catch (error) {
      errorMessage.value = error.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Order? orderById(String id) {
    for (final order in orders) {
      if (order.id == id) {
        return order;
      }
    }
    return null;
  }

  Future<Order> placeOrder(PlaceOrderRequest request) async {
    isPlacing.value = true;

    try {
      final order = await repository.placeOrder(request);
      orders.insert(0, order);
      return order;
    } finally {
      isPlacing.value = false;
    }
  }

  Future<void> cancelOrder(String id, {String? reason}) async {
    isCancelling.value = true;

    try {
      final updatedOrder = await repository.cancelOrder(id, reason: reason);
      final index = orders.indexWhere((order) => order.id == id);
      if (index != -1) {
        orders[index] = updatedOrder;
      }
    } finally {
      isCancelling.value = false;
    }
  }
}

OrderController getOrderController() {
  if (Get.isRegistered<OrderController>()) {
    return Get.find<OrderController>();
  }
  return Get.put<OrderController>(OrderController(), permanent: true);
}

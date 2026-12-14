import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/order_controller.dart';
import '../models/order.dart';
import 'widgets/order_card.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  OrderStatus? _filter; // null = All

  @override
  Widget build(BuildContext context) {
    final controller = getOrderController();

    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: Column(
        children: [
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              children: [
                _chip('All', null),
                for (final s in OrderStatus.values) _chip(s.label, s),
              ],
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.errorMessage.isNotEmpty) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.error_outline, size: 48),
                      const SizedBox(height: 8),
                      const Text('Could not load your orders.'),
                      TextButton(
                        onPressed: controller.loadOrders,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }

              final orders = controller.orders;
              final list = _filter == null
                  ? orders
                  : orders.where((o) => o.status == _filter).toList();

              if (list.isEmpty) {
                return const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.receipt_long, size: 56),
                      SizedBox(height: 8),
                      Text('No orders found'),
                    ],
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: controller.loadOrders,
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: list.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (_, i) => OrderCard(order: list[i]),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, OrderStatus? value) => Padding(
    padding: const EdgeInsets.only(right: 8),
    child: ChoiceChip(
      label: Text(label),
      selected: _filter == value,
      onSelected: (_) => setState(() => _filter = value),
    ),
  );
}

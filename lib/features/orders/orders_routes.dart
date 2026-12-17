import 'package:go_router/go_router.dart';
import 'presentation/order_confirmation_page.dart';
import 'presentation/order_detail_page.dart';
import 'presentation/order_tracking_page.dart';
import 'presentation/orders_page.dart';

/// Add to the team router:  routes: [ ...orderRoutes ]
final List<RouteBase> orderRoutes = [
  GoRoute(
    path: '/orders',
    builder: (_, _) => const OrdersPage(),
    routes: [
      GoRoute(
        path: ':id',
        builder: (_, s) => OrderDetailPage(orderId: s.pathParameters['id']!),
        routes: [
          GoRoute(
            path: 'track',
            builder: (_, s) =>
                OrderTrackingPage(orderId: s.pathParameters['id']!),
          ),
        ],
      ),
    ],
  ),
  GoRoute(
    path: '/order-confirmation/:id',
    builder: (_, s) => OrderConfirmationPage(orderId: s.pathParameters['id']!),
  ),
];

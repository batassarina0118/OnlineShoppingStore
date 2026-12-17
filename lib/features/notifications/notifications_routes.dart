import 'package:go_router/go_router.dart';

import 'presentation/notifications_page.dart';

final List<RouteBase> notificationRoutes = [
  GoRoute(path: '/notifications', builder: (_, _) => const NotificationsPage()),
];

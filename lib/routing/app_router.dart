import 'package:deliapp/pages/history_page/history_screen.dart';
import 'package:deliapp/pages/home_page/book_delivery_screen.dart';
import 'package:deliapp/pages/home_page/home_screen.dart';
import 'package:deliapp/pages/main_screen.dart';
import 'package:deliapp/pages/promos_page/promos_screen.dart';
import 'package:deliapp/pages/trackorder_page/order_detail_screen.dart';
import 'package:deliapp/pages/trackorder_page/shippment_tracking_screen.dart';
import 'package:deliapp/pages/startup_screen.dart';
import 'package:deliapp/pages/trackorder_page/tracking_detail_screen.dart';
import 'package:deliapp/routing/app_route.dart';
import 'package:go_router/go_router.dart';

GoRouter router() => GoRouter(
  initialLocation: AppRoute.startup,
  routes: [
    GoRoute(
      path: AppRoute.startup,
      builder: (context, state) => const StartupScreen(),
    ),
    GoRoute(
      path: AppRoute.trackingshipment,
      builder: (context, state) => const ShippmentTrackingScreen(),
    ),
    GoRoute(
      path: AppRoute.bookdelivery,
      builder: (context, state) => BookDeliveryScreen(),
    ),
    GoRoute(
      path: AppRoute.orderdetail,
      builder: (context, state) => OrderDetailScreen(),
    ),
    StatefulShellRoute.indexedStack(
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoute.home,
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoute.history,
              builder: (context, state) => const HistoryScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoute.promos,
              builder: (context, state) => const PromosScreen(),
            ),
          ],
        ),
      ],
      builder: (context, state, navigationShell) =>
          MainScreen(shell: navigationShell),
    ),
  ],
);

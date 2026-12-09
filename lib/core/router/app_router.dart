import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:notice_101/core/router/app_routes.dart';
import 'package:notice_101/features/notices/presentation/screens/notices_screen.dart';

/// The app router. A single screen: notices expand in place, so there is no
/// detail route.
final Provider<GoRouter> appRouterProvider = Provider<GoRouter>((ref) {
  final GoRouter router = GoRouter(
    initialLocation: AppRoutes.notices,
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.notices,
        name: AppRouteNames.notices,
        builder: (context, state) => const NoticesScreen(),
      ),
    ],
    errorBuilder: (context, state) => const NoticesScreen(),
  );
  ref.onDispose(router.dispose);
  return router;
});

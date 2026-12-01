import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../../features/splash/presentation/screens/splash_screen.dart';
import '../../../injection_container.dart';

/// Single app router. Register every screen route here.
final GoRouter router = GoRouter(
  navigatorKey: navigationService.navigatorStateKey,
  initialLocation: SplashScreen.routeName,
  routes: [
    appRoute(
      path: SplashScreen.routeName,
      builder: (_, _) => const SplashScreen(),
    ),
  ],
);

/// Shared route helper — add the common page transition here.
GoRoute appRoute({
  required String path,
  required Widget Function(BuildContext, GoRouterState) builder,
  List<RouteBase> routes = const [],
}) => GoRoute(path: path, builder: builder, routes: routes);

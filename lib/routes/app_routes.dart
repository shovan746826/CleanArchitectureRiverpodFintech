import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:new_clean_architecture_riverpod_fintech/routes/route_names.dart';

import '../features/country_list/presentation/screens/country_list_screen.dart';
import '../features/demo/presentation/screens/demo_screen.dart';

class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    initialLocation: RouteNames.countryList,
    navigatorKey: _rootNavigatorKey,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: RouteNames.countryList,
        name: RouteNames.countryList,
        pageBuilder: (context, state) =>
            _buildPage(context, const CountryListScreen(), state),
      ),
      GoRoute(
        path: RouteNames.demo,
        name: RouteNames.demo,
        pageBuilder: (context, state) =>
            _buildPage(context, const DemoScreen(), state),
      ),
    ],
    errorBuilder: (context, state) => const Scaffold(
      body: Center(child: Text('Route not found')),
    ),
  );

  static Page<void> _buildPage(
    BuildContext context,
    Widget child,
    GoRouterState state,
  ) {
    if (Theme.of(context).platform == TargetPlatform.iOS) {
      return CupertinoPage<void>(
        key: state.pageKey,
        name: state.name,
        child: child,
      );
    }

    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 400),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurveTween(curve: Curves.easeInOut).animate(animation),
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.05, 0),
              end: Offset.zero,
            ).animate(
              CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
              ),
            ),
            child: child,
          ),
        );
      },
    );
  }
}

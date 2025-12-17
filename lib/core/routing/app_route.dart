import 'package:flutter/material.dart';
import 'package:github_mobile/core/core.dart';
import 'package:github_mobile/features/features.dart';
import 'package:go_router/go_router.dart';

import '../../features/repositories/presentation/repositories_screen.dart';

class AppRoute {
  static final GoRouter router = GoRouter(
    initialLocation: Routes.login.path,
    routes: [
      GoRoute(
        path: Routes.login.path,
        builder: (context, state) => LoginScreen(),
      ),

      StatefulShellRoute.indexedStack(
        builder:
            (
              BuildContext context,
              GoRouterState state,
              StatefulNavigationShell navigationShell,
            ) {
              return ScaffoldBottomNavBar(navigationShell: navigationShell);
            },
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.home.path,
                builder: (BuildContext context, GoRouterState state) {
                  return HomeScreen();
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.inbox.path,
                builder: (BuildContext context, GoRouterState state) {
                  return InboxScreen();
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.explore.path,
                builder: (BuildContext context, GoRouterState state) {
                  return ExploreScreen();
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.profile.path,
                builder: (BuildContext context, GoRouterState state) {
                  return ProfileScreen();
                },
                routes: [
                  GoRoute(
                    path: Routes.repository.path,
                    builder: (context, state) {
                      return RepositoriesScreen();
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

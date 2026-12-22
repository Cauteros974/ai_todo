import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../screens/home/home_screen.dart';
import '../../screens/placeholder/placeholder_screen.dart';
import '../../widgets/app_shell.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',

  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return AppShell(
          navigationShell: navigationShell,
        );
      },

      branches: [
        // Main.
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) {
                return const HomeScreen();
              },
            ),
          ],
        ),

        // Calendar.
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/calendar',
              builder: (context, state) {
                return const PlaceholderScreen(
                  title: 'Calendar',
                  description: 'Task scheduling by date will take place here.',
                  icon: Icons.calendar_month_rounded,
                );
              },
            ),
          ],
        ),

        // Analytics.
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/analytics',
              builder: (context, state) {
                return const PlaceholderScreen(
                  title: 'Analytics',
                  description: 'Productivity statistics will be displayed here.',
                  icon: Icons.bar_chart_rounded,
                );
              },
            ),
          ],
        ),

        // Profile.
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) {
                return const PlaceholderScreen(
                  title: 'Profile',
                  description: 'User settings will be here.',
                  icon: Icons.person_outline_rounded,
                );
              },
            ),
          ],
        ),
      ],
    ),
  ],
);
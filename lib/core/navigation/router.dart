import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:stitch/core/widgets/app_bottom_nav.dart';
import 'package:stitch/features/deck_creation/presentation/create_deck_page.dart';
import 'package:stitch/features/library/presentation/library_page.dart';
import 'package:stitch/features/stats/presentation/stats_page.dart';
import 'package:stitch/features/study/presentation/study_page.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  routes: [
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) {
        return _ScaffoldWithNavBar(child: child, state: state);
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const LibraryPage(),
        ),
        GoRoute(
          path: '/study/:deckId',
          builder: (context, state) {
            final deckId = state.pathParameters['deckId'];
            return StudyPage(deckId: deckId);
          },
        ),
        GoRoute(
          path: '/create',
          builder: (context, state) => const CreateDeckPage(),
        ),
        GoRoute(
          path: '/stats',
          builder: (context, state) => const StatsPage(),
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) => const Scaffold(body: Center(child: Text("Profile"))),
        ),
      ],
    ),
  ],
);

class _ScaffoldWithNavBar extends StatelessWidget {
  final Widget child;
  final GoRouterState state;

  const _ScaffoldWithNavBar({required this.child, required this.state});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: AppBottomNav(
        currentIndex: _calculateSelectedIndex(context, state),
        onTap: (int idx) => _onItemTapped(idx, context),
        isDark: state.uri.toString().startsWith('/study'),
      ),
    );
  }

  static int _calculateSelectedIndex(BuildContext context, GoRouterState state) {
    final String location = state.uri.toString();
    if (location.startsWith('/')) {
      if (location == '/') return 0;
      if (location.startsWith('/study')) return 1;
      if (location.startsWith('/create')) return 2;
      if (location.startsWith('/stats')) return 3;
      if (location.startsWith('/profile')) return 4;
    }
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        GoRouter.of(context).go('/');
        break;
      case 1:
        // Default to first deck or empty for tab navigation
        // In real app, maybe last studied deck
        break;
      case 2:
        GoRouter.of(context).go('/create');
        break;
      case 3:
        GoRouter.of(context).go('/stats');
        break;
      case 4:
        GoRouter.of(context).go('/profile');
        break;
    }
  }
}

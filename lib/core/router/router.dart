import 'package:go_router/go_router.dart';
import 'package:grind_tracking/features/history_page/presentation/pages/history_page.dart';
import 'package:grind_tracking/features/home_page/presentation/pages/home_page.dart';
import 'package:grind_tracking/features/profile_page/presentation/pages/profile_page.dart';
import 'package:grind_tracking/main_page.dart';

final router = GoRouter(
  initialLocation: '/home',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainPage(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/home', builder: (context, state) => HomePage()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/history',
              builder: (context, state) => HistoryPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => ProfilePage(),
            ),
          ],
        ),
      ],
    ),
  ],
);

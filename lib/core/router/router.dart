import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grind_tracking/features/history_page/presentation/pages/history_page.dart';
import 'package:grind_tracking/features/home_page/presentation/pages/home_page.dart';
import 'package:grind_tracking/features/profile_page/presentation/pages/profile_page.dart';
import 'package:grind_tracking/main_page.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/home',
  routes: [
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) {
        return MainPage(child: child);
      },
      routes: [
        GoRoute(path: '/home', builder: (context, state) => HomePage()),
        GoRoute(path: '/history', builder: (context, state) => HistoryPage()),
        GoRoute(path: '/profile', builder: (context, state) => ProfilePage()),
      ],
    ),
  ],
);

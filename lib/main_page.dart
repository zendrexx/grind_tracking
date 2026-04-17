import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainPage extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const MainPage({super.key, required this.navigationShell});
  void _onTap(int index) {
    if (index == 0) navigationShell.goBranch(1); // History
    if (index == 1) navigationShell.goBranch(0); // Home
    if (index == 2) navigationShell.goBranch(2); // Profile
  }

  int get selectedIndex {
    if (navigationShell.currentIndex == 0) return 1; // Home → center
    if (navigationShell.currentIndex == 1) return 0; // History → left
    return 2; // Profile → right
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0F0F0F),

      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: _onTap,
        destinations: [
          NavigationDestination(icon: Icon(Icons.history), label: 'History'),
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

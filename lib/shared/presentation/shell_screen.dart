import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ShellScreen extends StatelessWidget {
  const ShellScreen({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).colorScheme.primaryContainer.withOpacity(0.35),
              Theme.of(context).scaffoldBackgroundColor,
              Theme.of(context).colorScheme.tertiaryContainer.withOpacity(0.25),
            ],
          ),
        ),
        child: navigationShell,
      ),
      drawer: Drawer(
        child: ListView(
          padding: const EdgeInsets.only(top: 24),
          children: [
            const ListTile(
              title: Text('Study Modules'),
              subtitle: Text('Quick access to every companion tool'),
            ),
            _DrawerItem(label: 'Syllabus', route: '/syllabus'),
            _DrawerItem(label: 'Revision', route: '/revision'),
            _DrawerItem(label: 'Notes', route: '/notes'),
            _DrawerItem(label: 'Mock Tests', route: '/mocks'),
            _DrawerItem(label: 'Pomodoro', route: '/pomodoro'),
            _DrawerItem(label: 'Formula Book', route: '/formula-book'),
            _DrawerItem(label: 'PYQ Library', route: '/pyq'),
            _DrawerItem(label: 'Doubt Solver', route: '/doubts'),
            _DrawerItem(label: 'Flashcards', route: '/flashcards'),
            _DrawerItem(label: 'Habits', route: '/habits'),
            _DrawerItem(label: 'Calendar', route: '/calendar'),
            _DrawerItem(label: 'Settings', route: '/settings'),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) => navigationShell.goBranch(index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.auto_awesome_outlined), selectedIcon: Icon(Icons.auto_awesome), label: 'Planner'),
          NavigationDestination(icon: Icon(Icons.task_alt_outlined), selectedIcon: Icon(Icons.task_alt), label: 'Tasks'),
          NavigationDestination(icon: Icon(Icons.analytics_outlined), selectedIcon: Icon(Icons.analytics), label: 'Analytics'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  const _DrawerItem({
    required this.label,
    required this.route,
  });

  final String label;
  final String route;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(label),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        Navigator.pop(context);
        context.push(route);
      },
    );
  }
}

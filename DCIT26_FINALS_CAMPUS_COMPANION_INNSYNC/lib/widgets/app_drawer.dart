import 'package:material_ui/material_ui.dart';

import '../screens/about_screen.dart';
import '../screens/home_screen.dart';

enum AppDestination { home, about }

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key, required this.current});

  final AppDestination current;

  void _navigateTo(BuildContext context, AppDestination destination) {
    Navigator.of(context).pop();
    if (destination == current) return;

    final Widget page = switch (destination) {
      AppDestination.home => const HomeScreen(),
      AppDestination.about => const AboutScreen(),
    };
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: colorScheme.primary),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Campus Companion',
                  style: TextStyle(
                    color: colorScheme.onPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Connected Campus Hub',
                  style: TextStyle(color: colorScheme.onPrimary),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home_outlined),
            title: const Text('Home'),
            selected: current == AppDestination.home,
            onTap: () => _navigateTo(context, AppDestination.home),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About'),
            selected: current == AppDestination.about,
            onTap: () => _navigateTo(context, AppDestination.about),
          ),
        ],
      ),
    );
  }
}

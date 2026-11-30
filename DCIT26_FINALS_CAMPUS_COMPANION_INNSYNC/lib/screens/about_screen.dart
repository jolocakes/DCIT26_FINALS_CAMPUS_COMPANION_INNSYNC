import 'package:material_ui/material_ui.dart';

import '../widgets/app_drawer.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      drawer: const AppDrawer(current: AppDestination.about),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('Campus Companion', style: textTheme.headlineMedium),
          const SizedBox(height: 4),
          Text('Connected Campus Hub - version 1.0.0', style: textTheme.titleMedium),
          const SizedBox(height: 16),
          Text(
            'A student hub for browsing campus resources and viewing generated community profiles.',
            style: textTheme.bodyLarge,
          ),
          const SizedBox(height: 24),
          Text('Built with', style: textTheme.titleSmall),
          const SizedBox(height: 4),
          const Text('Flutter and Dart.'),
          const SizedBox(height: 16),
          Text('Course', style: textTheme.titleSmall),
          const SizedBox(height: 4),
          const Text('DCIT 26 - Application Development and Emerging Technologies'),
        ],
      ),
    );
  }
}

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';

import '../data/campus_resources.dart';
import '../widgets/app_drawer.dart';
import 'profile_screen.dart';
import 'resource_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.profileClient});

  /// Optional HTTP client passed on to the profile screen; tests inject a mock.
  final http.Client? profileClient;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Campus Companion')),
      drawer: const AppDrawer(current: AppDestination.home),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Card(
              child: ListTile(
                leading: const Icon(Icons.person_outline),
                title: const Text('Community profile'),
                subtitle: const Text('Load a generated member profile'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => ProfileScreen(client: profileClient),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Text('Campus resources', style: textTheme.titleMedium),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: campusResources.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final resource = campusResources[index];
                return ListTile(
                  leading: const Icon(Icons.place_outlined),
                  title: Text(resource.title),
                  subtitle: Text(
                    resource.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 18),
                      const SizedBox(width: 4),
                      Text(resource.rating.toStringAsFixed(1)),
                    ],
                  ),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ResourceDetailScreen(resource: resource),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

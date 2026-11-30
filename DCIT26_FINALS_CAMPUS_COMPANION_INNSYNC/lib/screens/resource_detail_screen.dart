import 'package:material_ui/material_ui.dart';

import '../models/campus_resource.dart';

class ResourceDetailScreen extends StatelessWidget {
  const ResourceDetailScreen({super.key, required this.resource});

  final CampusResource resource;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Resource Details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Resource ID', style: textTheme.labelLarge),
                  Text(resource.id, style: textTheme.bodyLarge),
                  const SizedBox(height: 16),
                  Text('Title', style: textTheme.labelLarge),
                  Text(resource.title, style: textTheme.headlineSmall),
                  const SizedBox(height: 16),
                  Text('Rating', style: textTheme.labelLarge),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(
                        '${resource.rating.toStringAsFixed(1)} / 5.0',
                        style: textTheme.bodyLarge,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text('Description', style: textTheme.labelLarge),
                  Text(resource.description, style: textTheme.bodyLarge),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

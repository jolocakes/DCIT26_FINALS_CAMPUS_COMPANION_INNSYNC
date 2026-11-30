import 'package:material_ui/material_ui.dart';

import '../models/community_profile.dart';
import '../widgets/profile_avatar.dart';

class ProfileDetailScreen extends StatelessWidget {
  const ProfileDetailScreen({super.key, required this.profile});

  final CommunityProfile profile;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Profile Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(child: ProfileAvatar(imageUrl: profile.imageUrl, size: 140)),
            const SizedBox(height: 16),
            Text(
              profile.fullName,
              style: textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            _DetailTile(icon: Icons.person_outline, label: 'Gender', value: profile.gender),
            _DetailTile(icon: Icons.cake_outlined, label: 'Age', value: '${profile.age}'),
            _DetailTile(icon: Icons.email_outlined, label: 'Email', value: profile.email),
            _DetailTile(icon: Icons.phone_outlined, label: 'Phone', value: profile.phone),
            _DetailTile(icon: Icons.location_city_outlined, label: 'City', value: profile.city),
            _DetailTile(icon: Icons.public, label: 'Country', value: profile.country),
            _DetailTile(icon: Icons.alternate_email, label: 'Username', value: profile.username),
            _DetailTile(icon: Icons.fingerprint, label: 'UUID', value: profile.uuid),
          ],
        ),
      ),
    );
  }
}

class _DetailTile extends StatelessWidget {
  const _DetailTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      subtitle: Text(value),
    );
  }
}

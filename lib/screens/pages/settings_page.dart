import 'package:flutter/material.dart';
import 'package:untitled1/layout_kit/layout_kit.dart';
import 'package:untitled1/navigation_kit/navigation_kit.dart';

class SettingsPage extends StatelessWidget {
  final IndexedNavigationController navigationController;

  const SettingsPage({
    super.key,
    required this.navigationController,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [const ResponsiveConfigPanel(), const SizedBox(height: 16), _buildSettingsCard(context)],
      ),
    );
  }

  Widget _buildSettingsCard(BuildContext context) {
    return Card(
      child: Column(
        children: [
          _buildListTile(context, icon: Icons.person, title: 'Account', message: 'Account settings'),
          const Divider(height: 1),
          _buildListTile(context, icon: Icons.notifications, title: 'Notifications', message: 'Notifications'),
          const Divider(height: 1),
          _buildListTile(context, icon: Icons.info, title: 'About', message: 'About app'),
        ],
      ),
    );
  }

  Widget _buildListTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String message,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message))),
    );
  }
}

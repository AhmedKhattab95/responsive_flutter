import 'package:flutter/material.dart';
import 'package:untitled1/layout_kit/layout_kit.dart';
import 'detail_page_navigator.dart';

class DetailHomePage extends StatelessWidget {
  final String selectedItem;
  final String title;
  final VoidCallback onBack;

  const DetailHomePage({
    super.key,
    required this.selectedItem,
    required this.title,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final config = ResponsiveConfig.instance;
    final isAdaptive = config.shouldUseAdaptive(context);
    final shouldShowBackButton = context.isPhone || !isAdaptive;

    return Scaffold(
      appBar: AppBar(
        title: Text(selectedItem),
        leading: shouldShowBackButton
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: onBack,
              )
            : null,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => _showSnackBar(context, 'Edit $selectedItem'),
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _showSnackBar(context, 'Delete $selectedItem'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DetailCard(
              title: 'Item Information',
              children: [
                InfoRow(label: 'Name', value: selectedItem),
                InfoRow(label: 'Section', value: title),
                InfoRow(label: 'Device Type', value: _getDeviceType(context)),
                InfoRow(label: 'Status', value: 'Active'),
                InfoRow(label: 'Created', value: 'Oct 30, 2025'),
              ],
            ),
            const SizedBox(height: 16),
            DetailCard(
              title: 'Description',
              children: [
                Text(
                  'This is the detail view for $selectedItem in the $title section. '
                  'You can view comprehensive information about this item here.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildNavigationCard(context),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'More Details',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildNavigationButton(
              context,
              icon: Icons.edit_note,
              title: 'Notes',
              subtitle: 'View and edit notes',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => NotesPage(
                    selectedItem: selectedItem,
                  ),
                ),
              ),
            ),
            const Divider(),
            _buildNavigationButton(
              context,
              icon: Icons.attach_file,
              title: 'Files',
              subtitle: 'Manage attachments',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FilesPage(
                    selectedItem: selectedItem,
                  ),
                ),
              ),
            ),
            const Divider(),
            _buildNavigationButton(
              context,
              icon: Icons.history,
              title: 'Activity',
              subtitle: 'View activity timeline',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ActivityPage(
                    selectedItem: selectedItem,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationButton(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: CircleAvatar(
        child: Icon(icon, size: 20),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  String _getDeviceType(BuildContext context) {
    if (context.isPhone) return 'Phone';
    if (context.isTablet) return 'Tablet';
    return 'Desktop';
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}

class NotesPage extends StatelessWidget {
  final String selectedItem;

  const NotesPage({
    super.key,
    required this.selectedItem,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notes'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TextField(
              decoration: InputDecoration(
                labelText: 'Add a note',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.edit),
              ),
              maxLines: 5,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => _showSnackBar(context, 'Note saved'),
              icon: const Icon(Icons.save),
              label: const Text('Save Note'),
            ),
            const SizedBox(height: 24),
            DetailCard(
              title: 'Previous Notes',
              children: [
                _buildNoteItem(context, 'Note 1',
                    'This is a sample note about $selectedItem', 'Oct 29, 2025'),
                const Divider(),
                _buildNoteItem(
                    context, 'Note 2', 'Another important note', 'Oct 28, 2025'),
                const Divider(),
                _buildNoteItem(
                    context, 'Note 3', 'Follow-up required', 'Oct 27, 2025'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoteItem(
    BuildContext context,
    String title,
    String content,
    String date,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              Text(
                date,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(content),
        ],
      ),
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}

class FilesPage extends StatelessWidget {
  final String selectedItem;

  const FilesPage({
    super.key,
    required this.selectedItem,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Files'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildFileItem(
              context, Icons.picture_as_pdf, 'Document.pdf', '2.4 MB', 'PDF File'),
          _buildFileItem(context, Icons.image, 'Image.png', '1.2 MB', 'Image File'),
          _buildFileItem(
              context, Icons.description, 'Notes.txt', '45 KB', 'Text File'),
          _buildFileItem(
              context, Icons.video_library, 'Video.mp4', '15.8 MB', 'Video File'),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => _showSnackBar(context, 'Upload file'),
            icon: const Icon(Icons.upload_file),
            label: const Text('Upload New File'),
          ),
        ],
      ),
    );
  }

  Widget _buildFileItem(
    BuildContext context,
    IconData icon,
    String name,
    String size,
    String type,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, size: 40),
        title: Text(name),
        subtitle: Text('$size • $type'),
        trailing: IconButton(
          icon: const Icon(Icons.download),
          onPressed: () => _showSnackBar(context, 'Download $name'),
        ),
      ),
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}

class ActivityPage extends StatelessWidget {
  final String selectedItem;

  const ActivityPage({
    super.key,
    required this.selectedItem,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Activity'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildActivityItem(
              context, Icons.add_circle, 'Created', 'Oct 30, 2025 10:30 AM'),
          _buildActivityItem(
              context, Icons.edit, 'Edited', 'Oct 30, 2025 11:15 AM'),
          _buildActivityItem(context, Icons.person, 'Assigned to John',
              'Oct 30, 2025 02:00 PM'),
          _buildActivityItem(context, Icons.check_circle,
              'Status changed to Active', 'Oct 30, 2025 03:45 PM'),
          _buildActivityItem(context, Icons.comment, 'Comment added',
              'Oct 30, 2025 04:20 PM'),
        ],
      ),
    );
  }

  Widget _buildActivityItem(
    BuildContext context,
    IconData icon,
    String action,
    String timestamp,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          child: Icon(icon, size: 20),
        ),
        title: Text(action),
        subtitle: Text(timestamp),
      ),
    );
  }
}


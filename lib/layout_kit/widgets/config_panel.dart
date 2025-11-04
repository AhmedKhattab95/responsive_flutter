import 'package:flutter/material.dart';
import '../core/config/responsive_config.dart';

class ResponsiveConfigProvider extends StatefulWidget {
  final Widget child;
  final LayoutMode initialLayoutMode;

  const ResponsiveConfigProvider({
    super.key,
    required this.child,
    this.initialLayoutMode = LayoutMode.auto,
  });

  @override
  State<ResponsiveConfigProvider> createState() => _ResponsiveConfigProviderState();
}

class _ResponsiveConfigProviderState extends State<ResponsiveConfigProvider> {
  @override
  void initState() {
    super.initState();
    ResponsiveConfig.instance.setLayoutMode(widget.initialLayoutMode);
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}

class ResponsiveConfigPanel extends StatelessWidget {
  const ResponsiveConfigPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ResponsiveConfig.instance,
      builder: (context, child) {
        final config = ResponsiveConfig.instance;

        return Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Layout Configuration',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                Text('Layout Mode', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                SegmentedButton<LayoutMode>(
                  segments: const [
                    ButtonSegment(value: LayoutMode.responsive, label: Text('Responsive')),
                    ButtonSegment(value: LayoutMode.adaptive, label: Text('Adaptive')),
                    ButtonSegment(value: LayoutMode.auto, label: Text('Auto')),
                  ],
                  selected: {config.layoutMode},
                  onSelectionChanged: (Set<LayoutMode> newSelection) {
                    config.setLayoutMode(newSelection.first);
                  },
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Current Configuration:',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 4),
                      Text('Mode: ${config.layoutMode.name}'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

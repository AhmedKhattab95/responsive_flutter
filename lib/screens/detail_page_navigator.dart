import 'package:flutter/material.dart';

typedef DetailPageBuilder<T> = Widget Function(
  BuildContext context,
  T selectedItem,
  VoidCallback onBack,
);

typedef EmptyStateBuilder = Widget Function(BuildContext context);

class DetailNavigator<T> extends StatelessWidget {
  final T? selectedItem;
  final DetailPageBuilder<T> detailBuilder;
  final EmptyStateBuilder? emptyStateBuilder;
  final VoidCallback? onClearSelection;

  const DetailNavigator({
    super.key,
    required this.selectedItem,
    required this.detailBuilder,
    this.emptyStateBuilder,
    this.onClearSelection,
  });

  @override
  Widget build(BuildContext context) {
    if (selectedItem == null) {
      return emptyStateBuilder?.call(context) ?? _defaultEmptyState(context);
    }

    return Navigator(
      key: ValueKey(selectedItem),
      onGenerateRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => detailBuilder(
            context,
            selectedItem as T,
            onClearSelection ?? () {},
          ),
        );
      },
    );
  }

  Widget _defaultEmptyState(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: 120,
              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
            ),
            const SizedBox(height: 24),
            Text(
              'No Item Selected',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Select an item from the list to view details',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final TextStyle? labelStyle;
  final TextStyle? valueStyle;

  const InfoRow({
    super.key,
    required this.label,
    required this.value,
    this.labelStyle,
    this.valueStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: labelStyle ??
                  Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: valueStyle ??
                  Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
            ),
          ),
        ],
      ),
    );
  }
}

class DetailCard extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final EdgeInsetsGeometry? padding;

  const DetailCard({
    super.key,
    required this.title,
    required this.children,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: padding ?? const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }
}


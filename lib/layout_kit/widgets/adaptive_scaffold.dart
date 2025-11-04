import 'package:flutter/material.dart';
import '../core/responsive/breakpoints.dart';
import '../core/responsive/media_query_extensions.dart';
import '../core/config/responsive_config.dart';

class AdaptiveNavigationScaffold extends StatelessWidget {
  final Widget body;
  final List<NavigationDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final PreferredSizeWidget? appBar;
  final Widget? floatingActionButton;

  const AdaptiveNavigationScaffold({
    super.key,
    required this.body,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.appBar,
    this.floatingActionButton,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ResponsiveConfig.instance,
      builder: (context, child) => _buildLayout(context),
    );
  }

  Widget _buildLayout(BuildContext context) {
    final config = ResponsiveConfig.instance;
    final screenWidth = context.screenWidth;
    final isFoldable = context.isFoldableDevice;
    final isAdaptive = config.shouldUseAdaptive(context);

    // In responsive mode, always use bottom navigation (phone layout)
    if (!isAdaptive) {
      return _buildPhoneLayout(context);
    }

    // Adaptive mode - use rails
    if (isFoldable) {
      return _buildRailLayout(extended: false);
    }

    if (screenWidth >= ResponsiveBreakpoints.desktopMinWidth) {
      return _buildRailLayout(extended: true);
    }

    if (screenWidth >= ResponsiveBreakpoints.tabletMaxWidth) {
      return _buildRailLayout(extended: false);
    }

    return _buildPhoneLayout(context);
  }

  Widget _buildRailLayout({required bool extended}) {
    return Row(
      children: [
        _NavigationRailWidget(
          extended: extended,
          destinations: destinations,
          selectedIndex: selectedIndex,
          onDestinationSelected: onDestinationSelected,
        ),
        const VerticalDivider(width: 1),
        Expanded(child: body),
      ],
    );
  }

  Widget _buildPhoneLayout(BuildContext context) {
    final config = ResponsiveConfig.instance;
    final isAdaptive = config.shouldUseAdaptive(context);

    return Scaffold(
      appBar: appBar,
      body: body,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Show responsive mode indicator
          if (!isAdaptive)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
              color: Theme.of(context).colorScheme.secondaryContainer.withValues(alpha: 0.3),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.view_list_rounded,
                    size: 14,
                    color: Theme.of(context).colorScheme.onSecondaryContainer,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Responsive Mode - Grid Layout',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSecondaryContainer,
                    ),
                  ),
                ],
              ),
            ),
          NavigationBar(
            selectedIndex: selectedIndex,
            onDestinationSelected: onDestinationSelected,
            destinations: destinations,
          ),
        ],
      ),
    );
  }
}

class _NavigationRailWidget extends StatelessWidget {
  final bool extended;
  final List<NavigationDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const _NavigationRailWidget({
    required this.extended,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      extended: extended,
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
      labelType: extended ? null : NavigationRailLabelType.selected,
      destinations: _buildRailDestinations(),
    );
  }

  List<NavigationRailDestination> _buildRailDestinations() {
    return destinations.map((destination) {
      return NavigationRailDestination(
        icon: destination.icon,
        selectedIcon: destination.selectedIcon ?? destination.icon,
        label: Text(destination.label),
      );
    }).toList();
  }
}


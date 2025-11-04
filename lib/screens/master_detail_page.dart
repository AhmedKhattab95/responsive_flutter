import 'package:flutter/material.dart';
import 'package:untitled1/layout_kit/layout_kit.dart';
import 'package:untitled1/navigation_kit/navigation_kit.dart';
import 'detail_page_navigator.dart';
import 'detail_pages.dart';

class MasterDetailPage extends StatelessWidget {
  final IndexedNavigationController navigationController;
  final String title;
  final List<String> items;
  final bool useGrid;

  const MasterDetailPage({
    super.key,
    required this.navigationController,
    required this.title,
    required this.items,
    this.useGrid = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: navigationController,
      builder: (context, child) => _buildLayout(context),
    );
  }

  Widget _buildLayout(BuildContext context) {
    final selectedItem = navigationController.selectedItemId;
    final config = ResponsiveConfig.instance;
    final isAdaptive = config.shouldUseAdaptive(context);

    if (!isAdaptive) {
      return _buildResponsiveLayout(context, selectedItem);
    }

    return _buildAdaptiveLayout(context, selectedItem);
  }

  Widget _buildResponsiveLayout(BuildContext context, String? selectedItem) {
    return selectedItem != null
        ? _buildDetailPane(context)
        : _buildMasterPane(context, forceGrid: true);
  }

  Widget _buildAdaptiveLayout(BuildContext context, String? selectedItem) {
    if (context.isFoldableDevice) {
      return _buildFoldableLayout(context);
    }

    if (context.isTablet) {
      return _buildTabletLayout(context, selectedItem);
    }

    if (context.isDesktop) {
      return _buildDesktopLayout(context, selectedItem);
    }

    if (context.isPhone) {
      return _buildPhoneLayout(context, selectedItem);
    }

    return _buildMasterPane(context);
  }

  Widget _buildFoldableLayout(BuildContext context) {
    final pagePercentages = FoldableDisplay.getPagePercentages(context);
    final isVerticalHinge = FoldableDisplay.isVerticalHinge(context);
    final isPortrait = context.screenHeight > context.screenWidth;
    final selectedItem = navigationController.selectedItemId;



    return Row(
      children: [
        Expanded(
          flex: isVerticalHinge ? pagePercentages[0].round() : 50,
          child: _buildMasterPane(context),
        ),
        const VerticalDivider(width: 1),
        Expanded(
          flex: isVerticalHinge && pagePercentages.length > 1
              ? pagePercentages[1].round()
              : 50,
          child: _buildDetailPane(context),
        ),
      ],
    );
  }

  Widget _buildTabletLayout(BuildContext context, String? selectedItem) {
    final isPortrait = context.screenHeight > context.screenWidth;

    if (isPortrait) {
      return selectedItem != null
          ? _buildDetailPane(context)
          : _buildMasterPane(context);
    }

    if (selectedItem != null) {
      return Row(
        children: [
          SizedBox(width: 300, child: _buildMasterPane(context)),
          const VerticalDivider(width: 1),
          Expanded(child: _buildDetailPane(context)),
        ],
      );
    }
    return _buildMasterPane(context);
  }

  Widget _buildDesktopLayout(BuildContext context, String? selectedItem) {
    if (selectedItem != null) {
      return Row(
        children: [
          SizedBox(width: 300, child: _buildMasterPane(context)),
          const VerticalDivider(width: 1),
          Expanded(child: _buildDetailPane(context)),
        ],
      );
    }
    return _buildMasterPane(context);
  }

  Widget _buildPhoneLayout(BuildContext context, String? selectedItem) {
    return selectedItem != null
        ? _buildDetailPane(context)
        : _buildMasterPane(context);
  }

  Widget _buildMasterPane(BuildContext context, {bool forceGrid = false}) {
    final shouldUseGrid = forceGrid || useGrid;
    final config = ResponsiveConfig.instance;
    final isAdaptive = config.shouldUseAdaptive(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text(title),
            if (!isAdaptive) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Responsive',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSecondaryContainer,
                      ),
                ),
              ),
            ],
          ],
        ),
        leading: context.isPhone && navigationController.selectedItemId != null
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: navigationController.clearSelection,
              )
            : null,
      ),
      body: shouldUseGrid ? _buildGridView(context) : _buildListView(),
    );
  }

  Widget _buildGridView(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount;
        if (constraints.maxWidth > 1200) {
          crossAxisCount = 4;
        } else if (constraints.maxWidth > 800) {
          crossAxisCount = 3;
        } else if (constraints.maxWidth > 600) {
          crossAxisCount = 2;
        } else {
          crossAxisCount = 2;
        }

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.2,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) => _buildGridItem(context, index),
        );
      },
    );
  }

  Widget _buildListView() {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: items.length,
      separatorBuilder: (context, index) => const Divider(
        height: 1,
        indent: 16,
        endIndent: 16,
      ),
      itemBuilder: (context, index) => _buildListItem(index),
    );
  }

  Widget _buildGridItem(BuildContext context, int index) {
    final item = items[index];
    final isSelected = navigationController.selectedItemId == item;
    final config = ResponsiveConfig.instance;
    final isAdaptive = config.shouldUseAdaptive(context);

    return Card(
      elevation: isSelected ? 8 : 2,
      child: InkWell(
        onTap: () => navigationController.selectItem(item),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: !isAdaptive
                    ? Theme.of(context).colorScheme.secondaryContainer
                    : null,
                child: Text('${index + 1}'),
              ),
              const SizedBox(height: 12),
              Text(
                item,
                style: const TextStyle(fontWeight: FontWeight.w600),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              const Text(
                'Tap to view',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildListItem(int index) {
    final item = items[index];
    final isSelected = navigationController.selectedItemId == item;

    return ListTile(
      selected: isSelected,
      leading: CircleAvatar(child: Text('${index + 1}')),
      title: Text(item, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text('Tap to view details for $item'),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => navigationController.selectItem(item),
    );
  }

  Widget _buildDetailPane(BuildContext context) {
    return ListenableBuilder(
      listenable: navigationController,
      builder: (context, child) {
        return DetailNavigator<String>(
          selectedItem: navigationController.selectedItemId,
          detailBuilder: (context, selectedItem, onBack) {
            return DetailHomePage(
              selectedItem: selectedItem,
              title: title,
              onBack: onBack,
            );
          },
          onClearSelection: navigationController.clearSelection,
        );
      },
    );
  }
}


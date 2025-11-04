import 'package:flutter/material.dart';
import 'package:untitled1/layout_kit/layout_kit.dart';
import 'package:untitled1/navigation_kit/navigation_kit.dart';
import '../master_detail_page.dart';

class MessagesPage extends StatelessWidget {
  final IndexedNavigationController navigationController;

  const MessagesPage({
    super.key,
    required this.navigationController,
  });

  @override
  Widget build(BuildContext context) {
    final isAdaptive = ResponsiveConfig.instance.shouldUseAdaptive(context);

    return AdaptiveLayoutBuilder(
      phoneBuilder: (context) => MasterDetailPage(
        navigationController: navigationController,
        title: 'Messages',
        items: List.generate(25, (index) => 'Message #${index + 1}'),
        useGrid: !isAdaptive,
      ),
      tabletBuilder: (context) => MasterDetailPage(
        navigationController: navigationController,
        title: 'Messages',
        items: List.generate(25, (index) => 'Message #${index + 1}'),
        useGrid: true,
      ),
      desktopBuilder: (context) => MasterDetailPage(
        navigationController: navigationController,
        title: 'Messages',
        items: List.generate(25, (index) => 'Message #${index + 1}'),
        useGrid: true,
      ),
    );
  }
}


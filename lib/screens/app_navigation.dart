import 'package:flutter/material.dart';

enum AppPage { inbox, messages, settings }

class AppNavigationConfig {
  static const List<NavigationDestination> destinations = [
    NavigationDestination(
      icon: Icon(Icons.inbox_outlined),
      selectedIcon: Icon(Icons.inbox),
      label: 'Inbox',
    ),
    NavigationDestination(
      icon: Icon(Icons.chat_bubble_outline),
      selectedIcon: Icon(Icons.chat_bubble),
      label: 'Messages',
    ),
    NavigationDestination(
      icon: Icon(Icons.settings_outlined),
      selectedIcon: Icon(Icons.settings),
      label: 'Settings',
    ),
  ];

  static AppPage getPageFromIndex(int index) {
    return AppPage.values[index];
  }

  static int getIndexFromPage(AppPage page) {
    return page.index;
  }
}


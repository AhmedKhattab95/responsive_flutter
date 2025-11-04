# Navigation Kit

A lightweight, generic Flutter navigation state management library with zero UI dependencies.

## Features

- **Pure State Management**: No UI dependencies, only `ChangeNotifier`
- **Generic Type Support**: Works with any page enum or type
- **Index-based Navigation**: Simple integer-based navigation
- **Item Selection**: Track selected items in master-detail patterns
- **Framework Agnostic**: Can be used in any Flutter project
- **Zero Coupling**: No app-specific code, truly reusable

## Installation

Copy the `navigation_kit` folder into your Flutter project's `lib` directory.

## Usage

### Basic Index-based Navigation

```dart
import 'package:your_app/navigation_kit/navigation_kit.dart';

// Create controller with initial index
final controller = IndexedNavigationController(initialIndex: 0);

// Navigate by index
controller.navigateToIndex(2);

// Get selected index
final index = controller.selectedIndex;

// Listen to changes
controller.addListener(() {
  print('Current index: ${controller.selectedIndex}');
});
```

### With App-Specific Pages

```dart
// Define your pages
enum AppPage { home, profile, settings }

// Create helper to convert between index and page
AppPage getPageFromIndex(int index) => AppPage.values[index];

// Use the controller
final controller = IndexedNavigationController(initialIndex: 0);

// Get current page
final currentPage = getPageFromIndex(controller.selectedIndex);

// Navigate to a page
controller.navigateToIndex(AppPage.settings.index);
```

### Master-Detail Pattern

```dart
final controller = IndexedNavigationController(initialIndex: 0);

// Select an item
controller.selectItem('item-123');

// Get selected item
final selectedId = controller.selectedItemId;

// Clear selection
controller.clearSelection();
```

### With Flutter Navigation

```dart
class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late IndexedNavigationController navigationController;

  @override
  void initState() {
    super.initState();
    navigationController = IndexedNavigationController(initialIndex: 0);
  }

  @override
  void dispose() {
    navigationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: navigationController,
      builder: (context, child) {
        return AdaptiveNavigationScaffold(
          selectedIndex: navigationController.selectedIndex,
          onDestinationSelected: navigationController.navigateToIndex,
          destinations: yourDestinations,
          body: buildCurrentPage(),
        );
      },
    );
  }

  Widget buildCurrentPage() {
    // Convert index to page and build widget
    switch (navigationController.selectedIndex) {
      case 0:
        return HomePage();
      case 1:
        return ProfilePage();
      default:
        return SettingsPage();
    }
  }
}
```

## API Reference

### IndexedNavigationController

**Constructor:**
```dart
IndexedNavigationController({int initialIndex = 0})
```

**Properties:**
- `int selectedIndex` - Currently selected index (read-only)
- `String? selectedItemId` - Currently selected item ID (read-only)

**Methods:**
- `navigateToIndex(int index)` - Navigate to an index
- `selectItem(String itemId)` - Select an item (for master-detail)
- `clearSelection()` - Clear the current item selection
- `addListener(VoidCallback listener)` - Listen to changes
- `removeListener(VoidCallback listener)` - Stop listening
- `dispose()` - Clean up resources

### NavigationController<T> (Generic)

**Constructor:**
```dart
NavigationController({required T defaultPage})
```

**Properties:**
- `T currentPage` - Currently active page
- `String? selectedItemId` - Currently selected item ID

**Methods:**
- `navigateToPage(T page)` - Navigate to a specific page
- `selectItem(String itemId)` - Select an item
- `clearSelection()` - Clear the current selection

## Why Use Navigation Kit?

1. **Separation of Concerns**: Navigation logic separated from UI
2. **Testable**: Easy to unit test without widget tests
3. **Reusable**: Use across multiple projects without modification
4. **Type Safe**: No runtime errors from incorrect page types
5. **Lightweight**: Minimal code (~60 lines), maximum flexibility
6. **Zero Dependencies**: Only Flutter foundation package

## Best Practices

### 1. Create a Configuration File

```dart
// app_navigation.dart
import 'package:flutter/material.dart';

enum AppPage { inbox, messages, settings }

class AppNavigationConfig {
  static const destinations = [
    NavigationDestination(icon: Icon(Icons.inbox), label: 'Inbox'),
    NavigationDestination(icon: Icon(Icons.message), label: 'Messages'),
    NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
  ];

  static AppPage getPageFromIndex(int index) => AppPage.values[index];
  static int getIndexFromPage(AppPage page) => page.index;
}
```

### 2. Use IndexedNavigationController Directly

```dart
// No need to extend or wrap it
final controller = IndexedNavigationController(initialIndex: 0);
```

### 3. Convert Index to Page in UI Layer

```dart
Widget buildCurrentPage() {
  final page = AppNavigationConfig.getPageFromIndex(
    controller.selectedIndex,
  );
  
  switch (page) {
    case AppPage.inbox:
      return InboxPage();
    // ...
  }
}
```

## Examples

See the `screens` folder in the example project for complete usage examples.

## License

Free to use in any project.


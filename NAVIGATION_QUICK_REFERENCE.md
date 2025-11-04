# Quick Reference: Using navigation_kit Directly

## ✅ Completed Refactoring

`AppNavigationController` has been removed. Now using `IndexedNavigationController` from `navigation_kit` directly.

---

## How It Works Now

### 1. Navigation State (Generic Kit)

```dart
// lib/navigation_kit/core/navigation_controller.dart
class IndexedNavigationController extends ChangeNotifier {
  int _selectedIndex;
  String? _selectedItemId;
  
  void navigateToIndex(int index) { ... }
  void selectItem(String itemId) { ... }
  void clearSelection() { ... }
}
```

**✅ Zero app-specific code**
**✅ Copy to any project as-is**

---

### 2. App Configuration (Your Project)

```dart
// lib/screens/app_navigation.dart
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

**✅ Simple static helpers**
**✅ Easy to modify**
**✅ No controller subclassing**

---

### 3. Using in Your App

```dart
// lib/main.dart
import 'package:your_app/navigation_kit/navigation_kit.dart';

class _HomeScreenState extends State<HomeScreen> {
  late IndexedNavigationController navigationController;

  @override
  void initState() {
    super.initState();
    navigationController = IndexedNavigationController(initialIndex: 0);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: navigationController,
      builder: (context, child) {
        return AdaptiveNavigationScaffold(
          selectedIndex: navigationController.selectedIndex,
          onDestinationSelected: navigationController.navigateToIndex,
          destinations: AppNavigationConfig.destinations,
          body: _buildCurrentPage(),
        );
      },
    );
  }

  Widget _buildCurrentPage() {
    final currentPage = AppNavigationConfig.getPageFromIndex(
      navigationController.selectedIndex,
    );

    switch (currentPage) {
      case AppPage.inbox:
        return InboxPage(navigationController: navigationController);
      case AppPage.messages:
        return MessagesPage(navigationController: navigationController);
      case AppPage.settings:
        return SettingsPage(navigationController: navigationController);
    }
  }
}
```

---

## API Quick Reference

### IndexedNavigationController

**Create:**
```dart
final controller = IndexedNavigationController(initialIndex: 0);
```

**Navigate:**
```dart
controller.navigateToIndex(2);
```

**Get current:**
```dart
final index = controller.selectedIndex;
```

**Select item (master-detail):**
```dart
controller.selectItem('item-123');
final selected = controller.selectedItemId;
controller.clearSelection();
```

**Listen to changes:**
```dart
controller.addListener(() {
  print('Index changed: ${controller.selectedIndex}');
});
```

**Cleanup:**
```dart
controller.dispose();
```

---

## Pattern Comparison

### ❌ Old Way (With Wrapper)
```dart
class AppNavigationController extends IndexedNavigationController {
  AppPage get currentPage => AppPage.values[selectedIndex];
}

final controller = AppNavigationController();
switch (controller.currentPage) { ... }
```

### ✅ New Way (Direct Usage)
```dart
class AppNavigationConfig {
  static AppPage getPageFromIndex(int index) => AppPage.values[index];
}

final controller = IndexedNavigationController(initialIndex: 0);
final page = AppNavigationConfig.getPageFromIndex(controller.selectedIndex);
switch (page) { ... }
```

---

## Why This Is Better

✅ **navigation_kit is truly generic** - No app code
✅ **Easier to copy** - Just copy the folder
✅ **Cleaner separation** - Config vs state
✅ **More flexible** - No inheritance needed
✅ **Simpler testing** - Test state without UI

---

## File Structure

```
lib/
├── navigation_kit/              ← Generic, reusable
│   ├── core/
│   │   └── navigation_controller.dart
│   └── navigation_kit.dart
│
├── screens/                     ← App-specific
│   ├── app_navigation.dart      ← Configuration only
│   └── app_pages.dart           ← UI implementation
│
└── main.dart                    ← Uses IndexedNavigationController directly
```

---

## Common Tasks

### Add a New Page

1. Add to enum:
```dart
enum AppPage { inbox, messages, settings, profile } // ← Added
```

2. Add to destinations:
```dart
NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
```

3. Add to switch:
```dart
case AppPage.profile:
  return ProfilePage(navigationController: navigationController);
```

### Navigate Programmatically

```dart
// Navigate to settings
controller.navigateToIndex(AppPage.settings.index);

// Or using helper
controller.navigateToIndex(
  AppNavigationConfig.getIndexFromPage(AppPage.settings)
);
```

### Listen to Navigation Changes

```dart
navigationController.addListener(() {
  final page = AppNavigationConfig.getPageFromIndex(
    navigationController.selectedIndex,
  );
  print('Navigated to: $page');
});
```

---

## Summary

✅ `IndexedNavigationController` used directly
✅ `AppNavigationConfig` for app-specific configuration
✅ No controller subclassing needed
✅ navigation_kit is 100% generic
✅ Ready to copy to any project

**Keep it simple, keep it generic!** 🎯


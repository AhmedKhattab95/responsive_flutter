# Quick Start - 5 Minute Setup

## Step 1: Copy Files (2 minutes)

Copy the `responsive_kit` folder to your project:

```
your_project/lib/responsive_kit/  ← Copy entire folder here
```

## Step 2: Update main.dart (1 minute)

```dart
import 'package:flutter/material.dart';
import 'responsive_kit/flutter_responsive_kit.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveConfigProvider(
      child: MaterialApp(
        home: const HomeScreen(),
      ),
    );
  }
}
```

## Step 3: Create HomeScreen (2 minutes)

```dart
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late NavigationController navigationController;

  @override
  void initState() {
    super.initState();
    navigationController = NavigationController();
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
          destinations: NavigationController.destinations,
          body: _buildPage(),
        );
      },
    );
  }

  Widget _buildPage() {
    switch (navigationController.currentPage) {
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

## Done!

Run your app and see:
- ✅ Bottom navigation on phones
- ✅ Navigation rail on tablets (in adaptive mode)
- ✅ Responsive layouts
- ✅ Master-detail patterns

## Next Steps

1. Study the example pages in `responsive_kit/core/widgets/app_pages.dart`
2. Create your own pages following the patterns
3. Customize navigation destinations
4. Test on different screen sizes

## Common Questions

**Q: How do I add my own pages?**
```dart
class MyPage extends BasePage {
  const MyPage({super.key, required super.navigationController});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Page')),
      body: Center(child: const Text('Hello!')),
    );
  }
}
```

**Q: How do I detect device type?**
```dart
if (context.isPhone) { /* Phone layout */ }
if (context.isTablet) { /* Tablet layout */ }
if (context.isDesktop) { /* Desktop layout */ }
```

**Q: How do I switch between responsive/adaptive?**
```dart
ResponsiveConfig.instance.setLayoutMode(LayoutMode.responsive);
ResponsiveConfig.instance.setLayoutMode(LayoutMode.adaptive);
```

**Q: How do I make a responsive grid?**
```dart
LayoutBuilder(
  builder: (context, constraints) {
    int columns = constraints.maxWidth > 1200 ? 4 
                : constraints.maxWidth > 800 ? 3 
                : 2;
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
      ),
      itemBuilder: (context, index) => MyCard(index),
    );
  },
)
```

That's it! You're ready to build responsive Flutter apps.


# Responsive Kit Cheatsheet

## Import

```dart
import 'responsive_kit/flutter_responsive_kit.dart';
```

## Setup

```dart
ResponsiveConfigProvider(
  child: MaterialApp(home: MyApp()),
)
```

## Device Detection

```dart
context.isPhone          // true if < 600dp
context.isTablet         // true if 600-839dp  
context.isDesktop        // true if ≥ 840dp
context.isLandscape      // true if width > height
context.isPortrait       // true if height > width
context.isDarkMode       // true if dark theme
context.isFoldableDevice // true if has hinge

context.screenWidth      // current width
context.screenHeight     // current height
context.screenSize       // Size(width, height)
```

## Navigation Setup

```dart
class MyScreen extends StatefulWidget {
  @override
  State<MyScreen> createState() => _MyScreenState();
}

class _MyScreenState extends State<MyScreen> {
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
      builder: (context, child) => AdaptiveNavigationScaffold(
        selectedIndex: navigationController.selectedIndex,
        onDestinationSelected: navigationController.navigateToIndex,
        destinations: NavigationController.destinations,
        body: buildPage(),
      ),
    );
  }
}
```

## Layout Modes

```dart
// Set mode
ResponsiveConfig.instance.setLayoutMode(LayoutMode.responsive);
ResponsiveConfig.instance.setLayoutMode(LayoutMode.adaptive);
ResponsiveConfig.instance.setLayoutMode(LayoutMode.auto);

// Check mode
final isAdaptive = ResponsiveConfig.instance.shouldUseAdaptive(context);

// Get grid columns
final columns = ResponsiveConfig.instance.getGridColumns(screenWidth);
```

## Responsive Grid

```dart
LayoutBuilder(
  builder: (context, constraints) {
    int columns = 2;
    if (constraints.maxWidth > 1200) columns = 4;
    else if (constraints.maxWidth > 800) columns = 3;

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
      ),
      itemBuilder: (context, index) => Card(),
    );
  },
)
```

## Adaptive Layouts

```dart
AdaptiveLayoutBuilder(
  phoneBuilder: (context) => PhoneLayout(),
  tabletBuilder: (context) => TabletLayout(),
  desktopBuilder: (context) => DesktopLayout(),
)
```

## Responsive Grid List

```dart
ResponsiveGridList<Item>(
  items: myItems,
  itemBuilder: (context, item, index) => ItemCard(item),
  mainAxisSpacing: 12,
  crossAxisSpacing: 12,
  childAspectRatio: 1.2,
)
```

## Custom Page Template

```dart
class MyPage extends BasePage {
  const MyPage({super.key, required super.navigationController});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Page')),
      body: buildBody(context),
    );
  }

  Widget buildBody(BuildContext context) {
    if (context.isPhone) {
      return PhoneBody();
    } else if (context.isTablet) {
      return TabletBody();
    } else {
      return DesktopBody();
    }
  }
}
```

## Breakpoints

```dart
ResponsiveBreakpoints.phoneMaxWidth    // 600dp
ResponsiveBreakpoints.tabletMaxWidth   // 840dp
ResponsiveBreakpoints.desktopMinWidth  // 1200dp
```

## Navigation Destinations

```dart
static const destinations = [
  NavigationDestination(
    icon: Icon(Icons.inbox_outlined),
    selectedIcon: Icon(Icons.inbox),
    label: 'Inbox',
  ),
  NavigationDestination(
    icon: Icon(Icons.message_outlined),
    selectedIcon: Icon(Icons.message),
    label: 'Messages',
  ),
  NavigationDestination(
    icon: Icon(Icons.settings_outlined),
    selectedIcon: Icon(Icons.settings),
    label: 'Settings',
  ),
];
```

## Configuration Panel

```dart
class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: const ResponsiveConfigPanel(),
    );
  }
}
```

## Common Patterns

### Master-Detail
```dart
if (context.isPhone) {
  return selectedItem != null ? DetailView() : ListView();
} else {
  return Row(
    children: [
      SizedBox(width: 300, child: ListView()),
      Expanded(child: DetailView()),
    ],
  );
}
```

### Conditional Layout
```dart
Widget build(BuildContext context) {
  return context.isPhone 
    ? SingleColumnLayout() 
    : TwoColumnLayout();
}
```

### Responsive Padding
```dart
EdgeInsets.all(context.isPhone ? 8 : 16)
```

### Responsive Text
```dart
style: TextStyle(
  fontSize: context.isPhone ? 14 : 18,
)
```

## Quick Reference

| Screen Size | Name | Width | Columns |
|------------|------|-------|---------|
| Phone | Mobile | < 600dp | 2 |
| Tablet | Medium | 600-839dp | 3 |
| Desktop | Large | ≥ 840dp | 4 |

| Mode | Phone Portrait | Phone Landscape | Tablet | Desktop | Details |
|------|----------------|-----------------|--------|---------|---------|
| Responsive | Bottom Nav | Bottom Nav | Bottom Nav | Bottom Nav | Full Screen |
| Adaptive | Bottom Nav | Bottom Nav | Rail | Extended Rail | **Side-by-side (ALL devices!)** ⭐ |
| Auto | Bottom Nav | Bottom Nav | Rail | Extended Rail | Mixed |


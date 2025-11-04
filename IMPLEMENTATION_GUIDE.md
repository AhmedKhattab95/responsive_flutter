# Flutter Responsive & Adaptive UI Kit
## Quick Start Implementation Guide

### What This Kit Provides

A production-ready responsive and adaptive UI framework that automatically adapts your Flutter app to phones, tablets, desktops, and foldable devices.

### Key Features

- **Automatic Device Detection**: Recognizes phones, tablets, and desktops
- **Two Layout Modes**: Responsive (grid + bottom nav) and Adaptive (rails + side-by-side)
- **Foldable Support**: Special handling for devices with hinges
- **Bottom Navigation**: Touch-friendly navigation on all devices in responsive mode
- **Navigation Rails**: Efficient navigation for larger screens in adaptive mode
- **Grid Layouts**: Responsive grids that adapt column count to screen size
- **Master-Detail Patterns**: Automatically switches between single-pane and dual-pane

---

## Installation Steps

### Step 1: Copy the Responsive Kit

Copy the entire `responsive_kit` folder into your project's `lib` directory:

```
your_project/
└── lib/
    ├── responsive_kit/          ← Copy this entire folder
    │   ├── flutter_responsive_kit.dart
    │   └── core/
    │       ├── config/
    │       ├── foldables/
    │       ├── navigation/
    │       ├── responsive/
    │       └── widgets/
    └── main.dart
```

### Step 2: Update Your Main File

Replace your existing `main.dart` with this structure:

```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'responsive_kit/flutter_responsive_kit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveConfigProvider(
      initialLayoutMode: LayoutMode.responsive,
      enableCustomLayouts: true,
      enableGridLayouts: true,
      child: MaterialApp(
        title: 'My Responsive App',
        theme: ThemeData(
          colorSchemeSeed: Colors.blue,
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
```

### Step 3: Create Your Home Screen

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
    return SafeArea(
      top: false,
      child: ListenableBuilder(
        listenable: navigationController,
        builder: (context, child) {
          return AdaptiveNavigationScaffold(
            selectedIndex: navigationController.selectedIndex,
            onDestinationSelected: navigationController.navigateToIndex,
            destinations: NavigationController.destinations,
            body: buildCurrentPage(),
          );
        },
      ),
    );
  }

  Widget buildCurrentPage() {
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

---

## Creating Your Own Pages

### Example: Custom List Page

```dart
class MyListPage extends StatelessWidget {
  final NavigationController navigationController;
  
  const MyListPage({
    super.key,
    required this.navigationController,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My List')),
      body: ListView.builder(
        itemCount: 20,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text('Item $index'),
            onTap: () {
              // Navigate to detail
            },
          );
        },
      ),
    );
  }
}
```

### Example: Custom Grid Page

```dart
class MyGridPage extends StatelessWidget {
  const MyGridPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = List.generate(30, (index) => 'Item $index');
    
    return Scaffold(
      appBar: AppBar(title: const Text('My Grid')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          int columns = 2;
          if (constraints.maxWidth > 1200) columns = 4;
          else if (constraints.maxWidth > 800) columns = 3;

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.2,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) => Card(
              child: Center(child: Text(items[index])),
            ),
          );
        },
      ),
    );
  }
}
```

---

## Using Device Detection

```dart
Widget build(BuildContext context) {
  if (context.isPhone) {
    return PhoneLayout();
  } else if (context.isTablet) {
    return TabletLayout();
  } else {
    return DesktopLayout();
  }
}
```

### Available Detection Methods

```dart
context.isPhone        // true if screen < 600dp
context.isTablet       // true if screen 600-839dp
context.isDesktop      // true if screen >= 840dp
context.isLandscape    // true if width > height
context.isPortrait     // true if height > width
context.isDarkMode     // true if system dark mode
context.isFoldableDevice // true if device has hinge
```

---

## Configuration Options

### Switch Between Responsive and Adaptive Modes

Add a settings page with the configuration panel:

```dart
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ResponsiveConfigPanel(),
        ],
      ),
    );
  }
}
```

### Programmatically Change Mode

```dart
// Set to responsive mode
ResponsiveConfig.instance.setLayoutMode(LayoutMode.responsive);

// Set to adaptive mode
ResponsiveConfig.instance.setLayoutMode(LayoutMode.adaptive);

// Set to auto mode (adaptive for foldables, responsive for others)
ResponsiveConfig.instance.setLayoutMode(LayoutMode.auto);
```

---

## Layout Modes Explained

### Responsive Mode (Default)
- Bottom navigation on ALL devices (phone, tablet, desktop)
- Grid layouts with adaptive column counts
- Full-screen detail views
- Mobile-first approach

### Adaptive Mode
- Bottom navigation on phones
- Navigation rails on tablets and desktops
- Side-by-side master-detail layouts
- Traditional desktop experience

### Auto Mode
- Uses adaptive for foldable devices
- Uses responsive for regular devices
- Smart detection based on hardware

---

## Advanced Features

### Custom Adaptive Layouts

```dart
AdaptiveLayoutBuilder(
  phoneBuilder: (context) => PhoneSpecificLayout(),
  tabletBuilder: (context) => TabletSpecificLayout(),
  desktopBuilder: (context) => DesktopSpecificLayout(),
)
```

### Responsive Grid with Custom Items

```dart
ResponsiveGridList<Product>(
  items: products,
  itemBuilder: (context, product, index) {
    return ProductCard(product: product);
  },
  childAspectRatio: 0.8,
)
```

### Check Current Configuration

```dart
final config = ResponsiveConfig.instance;
final isAdaptive = config.shouldUseAdaptive(context);
final columns = config.getGridColumns(context.screenWidth);
```

---

## Folder Structure in Your Project

```
your_project/
└── lib/
    ├── responsive_kit/
    │   ├── flutter_responsive_kit.dart     (Main export file)
    │   └── core/
    │       ├── config/
    │       │   └── responsive_config.dart  (Layout mode config)
    │       ├── foldables/
    │       │   └── foldable_display.dart   (Hinge detection)
    │       ├── navigation/
    │       │   └── navigation_controller.dart
    │       ├── responsive/
    │       │   ├── breakpoints.dart        (Screen size constants)
    │       │   └── media_query_extensions.dart
    │       └── widgets/
    │           ├── adaptive_navigation_scaffold.dart
    │           ├── app_pages.dart          (Example pages)
    │           ├── config_panel.dart       (Settings UI)
    │           ├── layout_builder.dart     (Adaptive layouts)
    │           └── responsive_grid.dart    (Grid widgets)
    ├── pages/
    │   └── your_custom_pages.dart
    └── main.dart
```

---

## Quick Checklist

- [ ] Copy `responsive_kit` folder to your `lib` directory
- [ ] Update `main.dart` with ResponsiveConfigProvider
- [ ] Create HomeScreen with NavigationController
- [ ] Wrap your app with AdaptiveNavigationScaffold
- [ ] Create your custom pages using the examples
- [ ] Test on different screen sizes
- [ ] Add ResponsiveConfigPanel to settings (optional)

---

## Testing Your Implementation

### 1. Test on Emulator
- Run your app on phone, tablet, and desktop emulators
- Rotate device to test landscape mode
- Check navigation behavior

### 2. Test Layout Modes
- Go to Settings → Layout Configuration
- Switch between Responsive, Adaptive, and Auto
- Verify navigation changes correctly

### 3. Test Responsive Breakpoints
- Resize browser window (for web/desktop)
- Watch grid columns adapt
- Verify bottom nav vs rails switch points

---

## Common Use Cases

### Use Case 1: E-commerce App
- Product grid that adapts to screen size
- Bottom navigation for easy thumb access
- Detail views that scale appropriately

### Use Case 2: Social Media App
- Feed with responsive cards
- Adaptive navigation (bottom nav on phone, rail on tablet)
- Master-detail for messages/DMs

### Use Case 3: Dashboard App
- Grid of widgets that reflow
- Side navigation on desktop
- Compact cards on mobile

---

## Tips for Success

1. **Start with Responsive Mode**: It's simpler and works everywhere
2. **Use context.isPhone/isTablet**: Make decisions based on screen size
3. **Test Early and Often**: Check on multiple devices
4. **Keep Layouts Simple**: Don't overcomplicate with too many breakpoints
5. **Use SafeArea**: Wrap content to avoid notches and system UI

---

## Need Help?

The kit includes example pages (InboxPage, MessagesPage, SettingsPage) that demonstrate:
- Grid layouts with responsive columns
- Master-detail patterns
- Navigation between pages
- Configuration panels

Study these examples in `lib/responsive_kit/core/widgets/app_pages.dart` to understand the patterns.

---

## Summary

This kit gives you everything needed for responsive Flutter apps:

✅ Automatic device detection
✅ Bottom navigation (responsive) or Rails (adaptive)  
✅ Grid layouts with smart column counts
✅ Master-detail patterns
✅ Foldable device support
✅ Easy configuration switching
✅ Production-ready code

Just copy, configure, and start building!


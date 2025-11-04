# Layout Kit

A comprehensive Flutter library for building responsive and adaptive layouts with minimal code.

## Features

- **Responsive Breakpoints**: Material Design 3 compliant breakpoints
- **Device Detection**: Automatic phone/tablet/desktop/foldable detection
- **Adaptive Layouts**: Different layouts for different device types
- **Foldable Support**: Detects and handles foldable devices
- **Configuration Panel**: Built-in UI for switching layout modes
- **Context Extensions**: Convenient extensions for easy device detection

## Installation

Copy the `layout_kit` folder into your Flutter project's `lib` directory.

## Usage

### Basic Setup

```dart
import 'package:your_app/layout_kit/layout_kit.dart';

void main() {
  runApp(
    ResponsiveConfigProvider(
      initialLayoutMode: LayoutMode.responsive,
      child: MyApp(),
    ),
  );
}
```

### Device Detection

```dart
import 'package:your_app/layout_kit/layout_kit.dart';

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

### Adaptive Layout Builder

```dart
AdaptiveLayoutBuilder(
  phoneBuilder: (context) => PhoneView(),
  tabletBuilder: (context) => TabletView(),
  desktopBuilder: (context) => DesktopView(),
)
```

### Adaptive Scaffold

```dart
AdaptiveNavigationScaffold(
  selectedIndex: currentIndex,
  onDestinationSelected: (index) => setState(() => currentIndex = index),
  destinations: [
    NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
    NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
  ],
  body: currentPage,
)
```

### Layout Modes

```dart
// Responsive Mode: Bottom nav on all devices
ResponsiveConfig.instance.setLayoutMode(LayoutMode.responsive);

// Adaptive Mode: Bottom nav on phones, rails on tablets/desktop
ResponsiveConfig.instance.setLayoutMode(LayoutMode.adaptive);

// Auto Mode: Adaptive for foldables, responsive for others
ResponsiveConfig.instance.setLayoutMode(LayoutMode.auto);
```

## API Reference

### Context Extensions

**Device Type:**
- `context.isPhone` - Device width < 600dp
- `context.isTablet` - Device width 600-839dp
- `context.isDesktop` - Device width ≥ 840dp
- `context.isFoldableDevice` - Device has a hinge

**Orientation:**
- `context.isLandscape` - Width > height
- `context.isPortrait` - Height > width

**Screen Info:**
- `context.screenWidth` - Screen width in logical pixels
- `context.screenHeight` - Screen height in logical pixels
- `context.screenSize` - Size object
- `context.smallestDimension` - Smallest dimension

**Theme:**
- `context.isDarkMode` - System is in dark mode

### Breakpoints

```dart
ResponsiveBreakpoints.phoneMaxWidth    // 600.0
ResponsiveBreakpoints.tabletMaxWidth   // 840.0
ResponsiveBreakpoints.desktopMinWidth  // 1200.0
```

### ResponsiveConfig

**Properties:**
- `LayoutMode layoutMode` - Current layout mode

**Methods:**
- `setLayoutMode(LayoutMode mode)` - Change layout mode
- `bool shouldUseAdaptive(BuildContext context)` - Check if adaptive mode

**Singleton Access:**
```dart
ResponsiveConfig.instance
```

### AdaptiveLayoutBuilder

**Constructor:**
```dart
AdaptiveLayoutBuilder({
  Widget Function(BuildContext)? phoneBuilder,
  Widget Function(BuildContext)? tabletBuilder,
  Widget Function(BuildContext)? desktopBuilder,
})
```

### AdaptiveNavigationScaffold

**Constructor:**
```dart
AdaptiveNavigationScaffold({
  required Widget body,
  required List<NavigationDestination> destinations,
  required int selectedIndex,
  required ValueChanged<int> onDestinationSelected,
  PreferredSizeWidget? appBar,
  Widget? floatingActionButton,
})
```

**Behavior:**
- **Responsive Mode**: Bottom navigation on all devices
- **Adaptive Mode**: Bottom nav (phones), Navigation rail (tablets/desktop)

### FoldableDisplay

**Methods:**
- `static DisplayFeature? findHingeFeature(BuildContext context)` - Find hinge
- `static double? getHingePosition(BuildContext context)` - Get hinge position
- `static Axis? getHingeAxis(BuildContext context)` - Get hinge orientation

## Layout Modes Explained

### Responsive Mode
- **Philosophy**: Mobile-first approach
- **Navigation**: Bottom navigation bar on all devices
- **Use Case**: Content consumption apps, social media, news

### Adaptive Mode
- **Philosophy**: Desktop-optimized approach
- **Navigation**: Bottom nav (phone), Rails (tablet+)
- **Use Case**: Productivity apps, email, messaging

### Auto Mode
- **Philosophy**: Smart device detection
- **Behavior**: Adaptive for foldables, responsive for others
- **Use Case**: Apps that want best of both worlds

## Examples

### Responsive Grid

```dart
LayoutBuilder(
  builder: (context, constraints) {
    int columns = 2;
    if (constraints.maxWidth > 1200) columns = 4;
    else if (constraints.maxWidth > 800) columns = 3;

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
      ),
      itemBuilder: (context, index) => ItemCard(),
    );
  },
)
```

### Configuration Panel

Add to your settings page:

```dart
ListView(
  children: [
    ResponsiveConfigPanel(), // Built-in config UI
  ],
)
```

## Best Practices

1. **Use Context Extensions**: Leverage `context.isPhone` instead of manual calculations
2. **Test on Multiple Sizes**: Test phone, tablet, and desktop layouts
3. **Consider Orientation**: Handle both portrait and landscape
4. **Foldable Aware**: Test on foldable emulators if possible
5. **Consistent Breakpoints**: Use provided breakpoints for consistency

## Why Use Layout Kit?

1. **Material Design 3 Compliant**: Follows official guidelines
2. **Production Ready**: Battle-tested patterns
3. **Type Safe**: Full Dart type safety
4. **Well Documented**: Comprehensive docs and examples
5. **Zero Dependencies**: Only Flutter framework required
6. **Highly Customizable**: Override any behavior

## Examples

See the `screens` folder in the example project for complete usage examples.

## License

Free to use in any project.


# Architecture Overview

## Project Structure

```
responsive_kit/
│
├── flutter_responsive_kit.dart          ← Main export file (import this)
│
└── core/
    │
    ├── config/
    │   └── responsive_config.dart       ← Layout mode management
    │                                       (Responsive/Adaptive/Auto)
    │
    ├── foldables/
    │   └── foldable_display.dart        ← Detects hinges on foldable devices
    │
    ├── navigation/
    │   └── navigation_controller.dart   ← Manages page navigation state
    │
    ├── responsive/
    │   ├── breakpoints.dart             ← Screen size constants
    │   │                                   (600dp, 840dp, 1200dp)
    │   └── media_query_extensions.dart  ← Helper methods for device detection
    │                                       (context.isPhone, etc.)
    │
    └── widgets/
        ├── adaptive_navigation_scaffold.dart  ← Navigation wrapper
        ├── app_pages.dart                     ← Example pages
        ├── config_panel.dart                  ← Settings UI
        ├── layout_builder.dart                ← Adaptive layout helper
        └── responsive_grid.dart               ← Grid widgets
```

## Component Relationships

```
Your App
   │
   ├─→ ResponsiveConfigProvider (wraps MaterialApp)
   │      │
   │      └─→ Controls layout mode globally
   │
   └─→ HomeScreen
          │
          ├─→ NavigationController (manages state)
          │
          └─→ AdaptiveNavigationScaffold
                 │
                 ├─→ Bottom Navigation (Responsive mode)
                 │   OR
                 │   Navigation Rail (Adaptive mode)
                 │
                 └─→ Your Page Content
                        │
                        ├─→ Uses context.isPhone/isTablet/isDesktop
                        ├─→ Uses ResponsiveGridList
                        └─→ Uses AdaptiveLayoutBuilder
```

## Data Flow

```
User Interaction
      ↓
Navigation Controller
      ↓
State Change (notifyListeners)
      ↓
ListenableBuilder Rebuilds
      ↓
AdaptiveNavigationScaffold
      ↓
Checks ResponsiveConfig
      ↓
Renders Appropriate Layout
```

## Key Classes

### ResponsiveConfig
- Singleton instance
- Manages layout mode (Responsive/Adaptive/Auto)
- Controls grid behavior
- Listenable (notifies on changes)

### NavigationController
- Manages current page index
- Tracks selected items for master-detail
- Provides navigation destinations
- Extends ChangeNotifier

### AdaptiveNavigationScaffold
- Wraps your content
- Automatically switches between bottom nav and rails
- Responds to screen size changes
- Uses ResponsiveConfig to determine behavior

### Context Extensions
- isPhone: < 600dp
- isTablet: 600-839dp
- isDesktop: ≥ 840dp
- isFoldableDevice: has hinge
- isDarkMode: system theme

## Layout Modes

### Responsive Mode
```
All Devices → Bottom Navigation → Grid Layout → Full Screen Details
```

### Adaptive Mode
```
Phone    → Bottom Navigation → List/Grid → Full Screen Details
Tablet   → Navigation Rail   → List/Grid → Side-by-side Details
Desktop  → Extended Rail      → List/Grid → Side-by-side Details
```

### Auto Mode
```
Foldable → Adaptive behavior
Regular  → Responsive behavior
```

## Widget Hierarchy Example

```
MaterialApp
└── ResponsiveConfigProvider
    └── HomeScreen
        └── SafeArea
            └── ListenableBuilder
                └── AdaptiveNavigationScaffold
                    ├── NavigationBar (or NavigationRail)
                    └── Body
                        └── YourPage
                            └── Scaffold
                                ├── AppBar
                                └── Content
                                    ├── ListView
                                    │   OR
                                    ├── GridView
                                    │   OR
                                    └── ResponsiveGridList
```

## Extension Usage Flow

```dart
Widget build(BuildContext context) {
  // 1. Check device type
  if (context.isPhone) {
    // 2. Access screen dimensions
    final width = context.screenWidth;
    
    // 3. Check orientation
    if (context.isLandscape) {
      return LandscapeLayout();
    }
    
    // 4. Check theme
    if (context.isDarkMode) {
      return DarkPhoneLayout();
    }
    
    return PhoneLayout();
  }
  
  return TabletLayout();
}
```

## Configuration Flow

```dart
// Set mode
ResponsiveConfig.instance.setLayoutMode(LayoutMode.responsive);

// Check mode
final isAdaptive = ResponsiveConfig.instance.shouldUseAdaptive(context);

// Get grid columns
final columns = ResponsiveConfig.instance.getGridColumns(screenWidth);

// Enable/disable features
ResponsiveConfig.instance.setGridLayoutsEnabled(true);
ResponsiveConfig.instance.setCustomLayoutsEnabled(true);
```

## Best Practices

1. **Always wrap app with ResponsiveConfigProvider**
2. **Use NavigationController for page state**
3. **Leverage context extensions for device detection**
4. **Let AdaptiveNavigationScaffold handle navigation UI**
5. **Use LayoutBuilder for dynamic layouts**
6. **Test on multiple screen sizes**


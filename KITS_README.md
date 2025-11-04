# Flutter Navigation & Layout Kits

Two separate, reusable Flutter libraries for building responsive, adaptive applications.

## Overview

This project demonstrates the clean separation of concerns between navigation state management and UI layout:

- **navigation_kit**: Pure state management, zero UI dependencies
- **layout_kit**: Responsive/adaptive UI components, consumes navigation state

## Quick Start

### 1. Copy the Kits

Copy both folders to your Flutter project:

```
your_project/
└── lib/
    ├── navigation_kit/    ← Copy this
    └── layout_kit/        ← Copy this
```

### 2. Set Up Navigation

```dart
import 'package:your_app/navigation_kit/navigation_kit.dart';

enum AppPage { home, profile, settings }

class AppNavigationController extends IndexedNavigationController {
  AppNavigationController() : super(initialIndex: 0);

  AppPage get currentPage => AppPage.values[selectedIndex];

  void navigateToPage(AppPage page) {
    navigateToIndex(page.index);
  }

  static const destinations = [
    NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
    NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
    NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
  ];
}
```

### 3. Set Up Layout

```dart
import 'package:your_app/layout_kit/layout_kit.dart';

void main() {
  runApp(
    ResponsiveConfigProvider(
      initialLayoutMode: LayoutMode.responsive,
      child: MaterialApp(
        home: HomeScreen(),
      ),
    ),
  );
}
```

### 4. Build Your UI

```dart
class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late AppNavigationController navigationController;

  @override
  void initState() {
    super.initState();
    navigationController = AppNavigationController();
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
          destinations: AppNavigationController.destinations,
          body: _buildCurrentPage(),
        );
      },
    );
  }

  Widget _buildCurrentPage() {
    switch (navigationController.currentPage) {
      case AppPage.home:
        return HomePage();
      case AppPage.profile:
        return ProfilePage();
      case AppPage.settings:
        return SettingsPage();
    }
  }
}
```

## Architecture

### Separation of Concerns

```
┌─────────────────────────────────────────────┐
│           Your Application                  │
│  ┌─────────────┐      ┌─────────────────┐  │
│  │ Navigation  │◄────►│   Layout Kit    │  │
│  │    Kit      │      │  (UI Widgets)   │  │
│  │  (State)    │      └─────────────────┘  │
│  └─────────────┘                            │
└─────────────────────────────────────────────┘
```

### Why Separate?

1. **Testability**: Test navigation logic without UI
2. **Reusability**: Use navigation_kit in any UI framework
3. **Maintainability**: Clear boundaries between concerns
4. **Flexibility**: Mix and match with custom UI
5. **Type Safety**: Navigation is type-safe and UI agnostic

## Features

### Navigation Kit Features

- ✅ Generic type support
- ✅ Index-based navigation
- ✅ Item selection for master-detail
- ✅ Zero UI dependencies
- ✅ ChangeNotifier based
- ✅ Easy to test

### Layout Kit Features

- ✅ Responsive breakpoints (600dp, 840dp, 1200dp)
- ✅ Device detection (phone/tablet/desktop/foldable)
- ✅ Adaptive layouts
- ✅ Context extensions
- ✅ Material Design 3 compliant
- ✅ Configuration panel

## Usage Patterns

### Master-Detail Pattern

```dart
// In your list page
ListTile(
  title: Text('Item'),
  onTap: () => navigationController.selectItem('item-id'),
)

// In your detail page
final selectedId = navigationController.selectedItemId;
if (selectedId != null) {
  return DetailView(itemId: selectedId);
}
```

### Responsive Grid

```dart
LayoutBuilder(
  builder: (context, constraints) {
    int columns = context.isDesktop ? 4
                : context.isTablet ? 3
                : 2;

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
      ),
      itemBuilder: (context, index) => Card(),
    );
  },
)
```

### Device-Specific Layouts

```dart
AdaptiveLayoutBuilder(
  phoneBuilder: (context) => SingleColumnLayout(),
  tabletBuilder: (context) => TwoColumnLayout(),
  desktopBuilder: (context) => ThreeColumnLayout(),
)
```

## Documentation

- **Navigation Kit**: See `lib/navigation_kit/README.md`
- **Layout Kit**: See `lib/layout_kit/README.md`

## Example Project Structure

```
lib/
├── navigation_kit/          # Generic navigation state
│   ├── core/
│   │   └── navigation_controller.dart
│   ├── navigation_kit.dart
│   ���── README.md
│
├── layout_kit/             # Generic layout widgets
│   ├── core/
│   │   ├── config/
│   │   ├── responsive/
│   │   └── foldables/
│   ├── widgets/
│   │   ├── adaptive_layout_builder.dart
│   │   ├── adaptive_scaffold.dart
│   │   └── config_panel.dart
│   ├── layout_kit.dart
│   └── README.md
│
└── screens/                # Your app-specific code
    ├── app_navigation.dart  # App-specific navigation
    ├── app_pages.dart       # Your pages
    ├── detail_pages.dart    # Detail views
    └── detail_page_navigator.dart
```

## Benefits of This Architecture

### For Single Projects

1. **Clean Code**: Clear separation of concerns
2. **Easy Testing**: Test navigation without UI tests
3. **Maintainable**: Changes to navigation don't affect UI

### For Multiple Projects

1. **Copy Once**: Copy kits to any project
2. **Consistent**: Same patterns across projects
3. **Generic**: No project-specific code in kits
4. **Updatable**: Update kits independently

## Migration from Monolithic

If you have an existing monolithic responsive framework:

1. Extract navigation state to `navigation_kit`
2. Move layout widgets to `layout_kit`
3. Keep app-specific code in `screens`
4. Update imports
5. Test thoroughly

## Best Practices

### Navigation Kit

- Keep it pure (no UI imports)
- Use generics for type safety
- Extend for app-specific needs
- Unit test navigation logic

### Layout Kit

- Use provided breakpoints
- Leverage context extensions
- Test on multiple device sizes
- Consider foldable devices

### Integration

- Navigation controls state
- Layout observes state via ListenableBuilder
- Keep app logic in screens folder
- Reuse generic components

## Production Checklist

- [ ] Navigation Kit has no UI imports
- [ ] Layout Kit has no app-specific logic
- [ ] App-specific code is in screens folder
- [ ] Both kits have README files
- [ ] Example usage is documented
- [ ] Code compiles without errors
- [ ] Tested on phone/tablet/desktop
- [ ] Tested in both portrait and landscape

## License

Both kits are free to use in any project, personal or commercial.

## Contributing

Since these are generic libraries meant for copy-paste into projects:

1. Keep them generic (no app-specific code)
2. Maintain zero dependencies (except Flutter)
3. Document all public APIs
4. Provide usage examples
5. Keep backwards compatibility

## Support

For issues or questions:
1. Check the README files in each kit
2. Review the example code in `screens/`
3. Test the example app

## Version

This architecture supports:
- Flutter 3.0+
- Dart 3.0+
- Material Design 3

---

**Ready to build responsive, adaptive Flutter apps with clean architecture!** 🚀


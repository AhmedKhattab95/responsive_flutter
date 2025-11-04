import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:untitled1/layout_kit/layout_kit.dart';
import 'package:untitled1/navigation_kit/navigation_kit.dart';
import 'package:untitled1/screens/app_navigation.dart';
import 'package:untitled1/screens/app_pages.dart';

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
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Responsive App',
        theme: ThemeData(
          colorSchemeSeed: Colors.indigo,
          useMaterial3: true,
        ),
        darkTheme: ThemeData(
          colorSchemeSeed: Colors.indigo,
          useMaterial3: true,
          brightness: Brightness.dark,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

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
    return SafeArea(
      top: false,
      child: ListenableBuilder(
        listenable: navigationController,
        builder: (context, child) {
          return AdaptiveNavigationScaffold(
            selectedIndex: navigationController.selectedIndex,
            onDestinationSelected: navigationController.navigateToIndex,
            destinations: AppNavigationConfig.destinations,
            body: _buildCurrentPage(),
          );
        },
      ),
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


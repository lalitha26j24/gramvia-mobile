import 'package:material_ui/material_ui.dart';

import 'screens/calculator_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/document_scanner_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/issue_reporting_screen.dart';
import 'screens/tracking_screen.dart';
import 'services/accessibility_controller.dart';
import 'theme/app_theme.dart';

class RainWaterApp extends StatefulWidget {
  const RainWaterApp({super.key});

  @override
  State<RainWaterApp> createState() => _RainWaterAppState();
}

class _RainWaterAppState extends State<RainWaterApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  final _a11y = AccessibilityController.instance;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _a11y.load();
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(
        onCalculate: () => setState(() => _selectedIndex = 1),
        onReportIssue: () => setState(() => _selectedIndex = 3),
      ),
      const CalculatorScreen(),
      const DocumentScannerScreen(),
      const IssueReportingScreen(),
      const TrackingScreen(),
      const GuideScreen(),
    ];

    return AnimatedBuilder(
      animation: _a11y,
      builder: (context, _) => MaterialApp(
        title: 'RainWater Calculator',
        debugShowCheckedModeBanner: false,
        theme: _a11y.highContrast ? AppTheme.highContrastLight : AppTheme.light,
        darkTheme: _a11y.highContrast ? AppTheme.highContrastDark : AppTheme.dark,
        themeMode: _themeMode,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(_a11y.textScale),
            disableAnimations: _a11y.lowEndMode,
          ),
          child: child ?? const SizedBox.shrink(),
        ),
        home: Scaffold(
          body: IndexedStack(index: _selectedIndex, children: destinations),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) => setState(() => _selectedIndex = index),
            destinations: const [
              NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
              NavigationDestination(icon: Icon(Icons.calculate_outlined), selectedIcon: Icon(Icons.calculate), label: 'Calculate'),
              NavigationDestination(icon: Icon(Icons.document_scanner_outlined), selectedIcon: Icon(Icons.document_scanner), label: 'Scanner'),
              NavigationDestination(icon: Icon(Icons.report_problem_outlined), selectedIcon: Icon(Icons.report_problem), label: 'Issues'),
              NavigationDestination(icon: Icon(Icons.track_changes_outlined), selectedIcon: Icon(Icons.track_changes), label: 'Track'),
              NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Guide'),
            ],
          ),
        ),
      ),
    );
  }
}

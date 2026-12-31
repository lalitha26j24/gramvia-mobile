import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/app.dart';
import 'package:rainwater_calculator/screens/accessibility_settings_screen.dart';
import 'package:rainwater_calculator/screens/admin_dashboard_screen.dart';

void main() {
  testWidgets('Bottom navigation renders all primary tabs', (tester) async {
    await tester.pumpWidget(const RainWaterApp());
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Calculate'), findsOneWidget);
    expect(find.text('Scanner'), findsOneWidget);
    expect(find.text('Issues'), findsOneWidget);
    expect(find.text('Track'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
  });

  testWidgets('Accessibility screen renders readability and performance controls',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: AccessibilitySettingsScreen()),
    );
    expect(find.text('Display & Readability'), findsOneWidget);
    expect(find.text('High Contrast Mode'), findsOneWidget);
    expect(find.text('Low-End Android Mode'), findsOneWidget);
    expect(find.text('Data Saver (Low Internet)'), findsOneWidget);
  });

  testWidgets('Admin dashboard enforces PIN security gate', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: AdminDashboardScreen()),
    );
    expect(find.text('Secure Admin Access'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '0000');
    await tester.tap(find.text('Unlock Admin Dashboard'));
    await tester.pump();
    expect(find.textContaining('Invalid PIN'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '2026');
    await tester.tap(find.text('Unlock Admin Dashboard'));
    await tester.pump();
    expect(find.text('Content'), findsOneWidget);
    expect(find.text('Analytics'), findsOneWidget);
  });
}

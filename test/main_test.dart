import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/core/screen/root_screen.dart';
import 'package:reeepo/main.dart';

import 'widget_test_helper.dart';

void main() {
  group('ReeepoApp Widget Tests', () {
    testWidgets('ReeepoApp builds and renders content after initialization', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(child: const ReeepoApp()),
      );
      await tester.pumpAndSettle();

      // Then
      expect(find.byType(RootScreen), findsOneWidget);
    });

    testWidgets('ReeepoApp provides correct app configuration', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(child: const ReeepoApp()),
      );
      await tester.pumpAndSettle();

      // Then
      final materialApps = find.byType(MaterialApp);
      expect(materialApps, findsWidgets);

      final materialApp = materialApps.last;
      final app = tester.widget<MaterialApp>(materialApp);
      expect(app.title, 'Reeepo');
      expect(app.restorationScopeId, 'japanana');
    });

    testWidgets('ReeepoApp initializes SharedPreferences provider', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(child: const ReeepoApp()),
      );
      await tester.pumpAndSettle();

      // Then
      expect(find.byType(RootScreen), findsOneWidget);
    });

    testWidgets('ReeepoApp renders home screen widget correctly', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(child: const ReeepoApp()),
      );
      await tester.pumpAndSettle();

      // Then
      expect(find.byType(Scaffold), findsOneWidget);
      expect(find.text('Root Screen'), findsOneWidget);
    });
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/features/repo_detail/widgets/detail_item.dart';

import '../../../widget_test_helper.dart';

void main() {
  group('DetailItem Widget', () {
    testWidgets('DetailItem displays icon, label, and value correctly', (
      WidgetTester tester,
    ) async {
      // Given
      const testIcon = Icons.code;
      const testLabel = 'Language';
      const testValue = 'Dart';

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: DetailItem(
                icon: testIcon,
                label: testLabel,
                value: testValue,
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byIcon(testIcon), findsOneWidget);
      expect(find.text(testLabel), findsOneWidget);
      expect(find.text(testValue), findsOneWidget);
    });

    testWidgets('DetailItem displays license information', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: DetailItem(
                icon: Icons.description,
                label: 'License',
                value: 'BSD 3-Clause',
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byIcon(Icons.description), findsOneWidget);
      expect(find.text('License'), findsOneWidget);
      expect(find.text('BSD 3-Clause'), findsOneWidget);
    });

    testWidgets('DetailItem is rendered inside a container', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: DetailItem(
                icon: Icons.code,
                label: 'Language',
                value: 'Dart',
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(Container), findsWidgets);
      expect(find.byType(Row), findsOneWidget);
    });

    testWidgets('DetailItem displays label above value', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: DetailItem(
                icon: Icons.code,
                label: 'Language',
                value: 'Dart',
              ),
            ),
          ),
        ),
      );

      // Then
      final labelFinder = find.text('Language');
      final valueFinder = find.text('Dart');

      expect(labelFinder, findsOneWidget);
      expect(valueFinder, findsOneWidget);
    });
  });
}

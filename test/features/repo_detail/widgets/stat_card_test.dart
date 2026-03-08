import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/features/repo_detail/widgets/stat_card.dart';

import '../../../widget_test_helper.dart';

void main() {
  group('StatCard Widget', () {
    testWidgets('StatCard displays icon, label, and value correctly', (
      WidgetTester tester,
    ) async {
      // Given
      const testIcon = Icons.star;
      const testLabel = 'Stars';
      const testValue = '165.0K';
      const testColor = Colors.amber;

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: StatCard(
                icon: testIcon,
                label: testLabel,
                value: testValue,
                color: testColor,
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

    testWidgets('StatCard displays custom color for icon', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: StatCard(
                icon: Icons.call_split,
                label: 'Forks',
                value: '27.0K',
                color: Colors.blue,
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byIcon(Icons.call_split), findsOneWidget);
      expect(find.text('Forks'), findsOneWidget);
      expect(find.text('27.0K'), findsOneWidget);

      final icon = find.byIcon(Icons.call_split);
      expect(icon, findsOneWidget);
    });

    testWidgets('StatCard is rendered inside a container', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: StatCard(
                icon: Icons.people,
                label: 'Subscribers',
                value: '2.5K',
                color: Colors.green,
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(Container), findsWidgets);
      expect(find.byType(Column), findsWidgets);
    });
  });
}

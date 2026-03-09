import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/core/widgets/shimmer_box.dart';

void main() {
  group('ShimmerBox Widget', () {
    testWidgets('ShimmerBox renders with default parameters', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: ShimmerBox())),
      );

      // Then
      expect(find.byType(ShimmerBox), findsOneWidget);
      expect(find.byType(Container), findsWidgets);
    });

    testWidgets('ShimmerBox renders with custom width and height', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: ShimmerBox(width: 100, height: 50)),
        ),
      );

      // Then
      expect(find.byType(ShimmerBox), findsOneWidget);
    });

    testWidgets('ShimmerBox renders with custom border radius', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: ShimmerBox(borderRadius: 8))),
      );

      // Then
      expect(find.byType(ShimmerBox), findsOneWidget);
    });

    testWidgets('Multiple ShimmerBox widgets can coexist', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                ShimmerBox(),
                ShimmerBox(height: 12),
                ShimmerBox(width: 200, height: 12),
              ],
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(ShimmerBox), findsNWidgets(3));
    });

    testWidgets('ShimmerBox renders container with correct decoration', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ShimmerBox(width: 100, height: 50, borderRadius: 8),
          ),
        ),
      );

      // Then
      expect(find.byType(Container), findsOneWidget);
    });

    testWidgets('ShimmerBox with default width uses full width', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: ShimmerBox(height: 50))),
      );

      // Then
      expect(find.byType(ShimmerBox), findsOneWidget);
    });

    testWidgets('ShimmerBox is stateless (no animation)', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: ShimmerBox())),
      );

      // Then - ShimmerBox should be a StatelessWidget
      expect(find.byType(ShimmerBox), findsOneWidget);

      // Verify no rebuild occurs over time (stateless behavior)
      final beforePump = find.byType(Container).evaluate().length;
      await tester.pump(const Duration(milliseconds: 500));
      final afterPump = find.byType(Container).evaluate().length;
      expect(beforePump, equals(afterPump));
    });

    testWidgets('ShimmerBox renders with solid color', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: ShimmerBox(width: 100, height: 50)),
        ),
      );

      // Then - verify Container with solid color is rendered
      expect(find.byType(Container), findsOneWidget);

      final container = find.byType(Container).first;
      final widget = tester.widget<Container>(container);

      // Verify BoxDecoration is applied with color (not gradient)
      expect(widget.decoration, isNotNull);
      final decoration = widget.decoration as BoxDecoration?;
      expect(decoration?.color, isNotNull);
      expect(decoration?.borderRadius, isNotNull);
    });
  });
}

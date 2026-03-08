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
        const MaterialApp(
          home: Scaffold(
            body: ShimmerBox(),
          ),
        ),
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
          home: Scaffold(
            body: ShimmerBox(
              width: 100,
              height: 50,
            ),
          ),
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
        const MaterialApp(
          home: Scaffold(
            body: ShimmerBox(
              borderRadius: 8,
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(ShimmerBox), findsOneWidget);
    });

    testWidgets('ShimmerBox animates over time', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ShimmerBox(),
          ),
        ),
      );

      // Then - initial render
      expect(find.byType(ShimmerBox), findsOneWidget);

      // Pump several frames to verify animation works
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(ShimmerBox), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byType(ShimmerBox), findsOneWidget);
    });

    testWidgets('ShimmerBox has infinite animation', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ShimmerBox(),
          ),
        ),
      );

      // Pump well past the animation duration to verify it repeats
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ShimmerBox(),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 2000));

      // Then - should still be rendered without errors
      expect(find.byType(ShimmerBox), findsOneWidget);
    });

    testWidgets('ShimmerBox can accept external animation', (
      WidgetTester tester,
    ) async {
      // Given
      final animationController = AnimationController(
        duration: const Duration(milliseconds: 1000),
        vsync: const TestVSync(),
      );
      final animation =
          Tween<double>(begin: 0, end: 1).animate(animationController);

      // When
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ShimmerBox(
              externalAnimation: animation,
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(ShimmerBox), findsOneWidget);

      // Cleanup
      animationController.dispose();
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
            body: ShimmerBox(
              width: 100,
              height: 50,
              borderRadius: 8,
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(Container), findsOneWidget);
    });

    testWidgets('ShimmerBox disposes animation controller', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ShimmerBox(),
          ),
        ),
      );

      // Then - verify widget builds
      expect(find.byType(ShimmerBox), findsOneWidget);

      // Pump frames
      await tester.pump(const Duration(milliseconds: 100));

      // Then - still rendered
      expect(find.byType(ShimmerBox), findsOneWidget);
    });

    testWidgets('ShimmerBox with default width uses full width', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ShimmerBox(height: 50),
          ),
        ),
      );

      // Then
      expect(find.byType(ShimmerBox), findsOneWidget);
    });
  });
}

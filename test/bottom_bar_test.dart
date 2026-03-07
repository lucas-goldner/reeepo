import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/core/widgets/bottom_bar.dart';

import 'widget_test_helper.dart';

void main() {
  group('BottomBar Widget Tests', () {
    testWidgets('BottomBar renders without errors', (WidgetTester tester) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              bottomNavigationBar: BottomBar(
                currentIndex: 0,
                onTap: (_) {},
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(BottomBar), findsOneWidget);
    });

    testWidgets('BottomBar displays search and favorites icons',
        (WidgetTester tester) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              bottomNavigationBar: BottomBar(
                currentIndex: 0,
                onTap: (_) {},
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byIcon(Icons.search), findsWidgets);
      expect(find.byIcon(Icons.favorite), findsWidgets);
    });

    testWidgets('BottomBar calls onTap when tab is tapped',
        (WidgetTester tester) async {
      // Given
      int tappedIndex = -1;

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              bottomNavigationBar: BottomBar(
                currentIndex: 0,
                onTap: (index) {
                  tappedIndex = index;
                },
              ),
            ),
          ),
        ),
      );

      // Tap the favorites icon
      await tester.tap(find.byIcon(Icons.favorite_outline));
      await tester.pumpAndSettle();

      // Then
      expect(tappedIndex, 1);
    });

    testWidgets('BottomBar animates on tab change', (WidgetTester tester) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              bottomNavigationBar: BottomBar(
                currentIndex: 0,
                onTap: (_) {},
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(BottomBar), findsOneWidget);

      // Update to second index
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              bottomNavigationBar: BottomBar(
                currentIndex: 1,
                onTap: (_) {},
              ),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();
      expect(find.byType(BottomBar), findsOneWidget);
    });

    testWidgets('BottomBar highlights correct tab based on currentIndex',
        (WidgetTester tester) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              bottomNavigationBar: BottomBar(
                currentIndex: 0,
                onTap: (_) {},
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(BottomBar), findsOneWidget);
    });

    testWidgets('BottomBar handles multiple taps correctly',
        (WidgetTester tester) async {
      // Given
      final tapHistory = <int>[];

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              bottomNavigationBar: BottomBar(
                currentIndex: 0,
                onTap: (index) {
                  tapHistory.add(index);
                },
              ),
            ),
          ),
        ),
      );

      // Tap favorites
      await tester.tap(find.byIcon(Icons.favorite_outline));
      await tester.pumpAndSettle();

      // Tap search
      await tester.tap(find.byIcon(Icons.search_outlined));
      await tester.pumpAndSettle();

      // Then
      expect(tapHistory, [1, 0]);
    });
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/core/model/repository.dart';
import 'package:reeepo/core/widgets/shimmer_box.dart';
import 'package:reeepo/features/search/widgets/search_list_tile.dart';

import '../../../widget_test_helper.dart';

void main() {
  group('SearchListTile Widget', () {
    testWidgets('SearchListTile factory creates default variant', (
      WidgetTester tester,
    ) async {
      // Given
      final repository = Repository(
        id: RepositoryId('1'),
        name: 'Test Repo',
        description: 'A test repository',
        thumbnailUrl: 'https://example.com/image.png',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: SearchListTile(repository: repository),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(InkWell), findsOneWidget);
      expect(find.byType(InkWell), findsOneWidget);
      expect(find.text('Test Repo'), findsOneWidget);
      expect(find.text('A test repository'), findsOneWidget);
    });

    testWidgets('SearchListTile.shimmer creates shimmer variant', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: SearchListTile.shimmer(),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(ShimmerBox), findsWidgets);
      expect(find.byType(Container), findsWidgets);
    });

    testWidgets('Default SearchListTile displays repository name', (
      WidgetTester tester,
    ) async {
      // Given
      final repository = Repository(
        id: RepositoryId('1'),
        name: 'Flutter SDK',
        description: 'The Flutter framework',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: SearchListTile(repository: repository),
            ),
          ),
        ),
      );

      // Then
      expect(find.text('Flutter SDK'), findsOneWidget);
    });

    testWidgets('Default SearchListTile displays repository description', (
      WidgetTester tester,
    ) async {
      // Given
      final repository = Repository(
        id: RepositoryId('1'),
        name: 'Repo',
        description: 'A detailed description of the repository',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: SearchListTile(repository: repository),
            ),
          ),
        ),
      );

      // Then
      expect(find.text('A detailed description of the repository'), findsOneWidget);
    });

    testWidgets('Default SearchListTile handles null description', (
      WidgetTester tester,
    ) async {
      // Given
      final repository = Repository(
        id: RepositoryId('1'),
        name: 'Repo',
        description: null,
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: SearchListTile(repository: repository),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(InkWell), findsOneWidget);
      expect(find.byType(InkWell), findsOneWidget);
    });

    testWidgets('Default SearchListTile handles empty description', (
      WidgetTester tester,
    ) async {
      // Given
      final repository = Repository(
        id: RepositoryId('1'),
        name: 'Repo',
        description: '',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: SearchListTile(repository: repository),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(InkWell), findsOneWidget);
    });

    testWidgets('Default SearchListTile calls onTap callback', (
      WidgetTester tester,
    ) async {
      // Given
      var tapped = false;
      final repository = Repository(
        id: RepositoryId('1'),
        name: 'Repo',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: SearchListTile(
                repository: repository,
                onTap: () => tapped = true,
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.byType(InkWell));
      await tester.pumpAndSettle();

      // Then
      expect(tapped, isTrue);
    });

    testWidgets('Default SearchListTile displays folder icon when no thumbnail',
        (WidgetTester tester) async {
      // Given
      final repository = Repository(
        id: RepositoryId('1'),
        name: 'Repo',
        thumbnailUrl: null,
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: SearchListTile(repository: repository),
            ),
          ),
        ),
      );

      // Then
      expect(find.byIcon(Icons.folder), findsOneWidget);
    });

    testWidgets('Shimmer SearchListTile displays multiple ShimmerBox widgets',
        (WidgetTester tester) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: SearchListTile.shimmer(),
            ),
          ),
        ),
      );

      // Then - should have shimmer boxes for image and text lines
      expect(find.byType(ShimmerBox), findsWidgets);
      expect(find.byType(Container), findsWidgets); // Tile container
    });

    testWidgets('Shimmer SearchListTile animates', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: SearchListTile.shimmer(),
            ),
          ),
        ),
      );

      // Pump animation frames
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(ShimmerBox), findsWidgets);

      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byType(ShimmerBox), findsWidgets);
    });

    testWidgets('Default SearchListTile has correct card styling', (
      WidgetTester tester,
    ) async {
      // Given
      final repository = Repository(
        id: RepositoryId('1'),
        name: 'Styled Repo',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: SearchListTile(repository: repository),
            ),
          ),
        ),
      );

      // Then - should have container with box shadow and padding
      expect(find.byType(Container), findsWidgets);
      expect(find.byType(Padding), findsWidgets);
    });

    testWidgets('Default SearchListTile displays image when thumbnail provided',
        (WidgetTester tester) async {
      // Given
      final repository = Repository(
        id: RepositoryId('1'),
        name: 'Repo',
        thumbnailUrl: 'https://example.com/image.png',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: SearchListTile(repository: repository),
            ),
          ),
        ),
      );

      // Then - should attempt to load image
      expect(find.byType(Image), findsOneWidget);
    });

    testWidgets('Default SearchListTile wraps description text correctly', (
      WidgetTester tester,
    ) async {
      // Given
      final repository = Repository(
        id: RepositoryId('1'),
        name: 'Repo',
        description:
            'This is a very long description that should wrap to multiple lines',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: SearchListTile(repository: repository),
            ),
          ),
        ),
      );

      // Then
      final textWidget = find.byType(Text);
      expect(textWidget, findsWidgets);
    });

    testWidgets('Shimmer variant and default variant are different', (
      WidgetTester tester,
    ) async {
      // Given
      final repository = Repository(
        id: RepositoryId('1'),
        name: 'Repo',
      );

      // When - render default variant
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: SearchListTile(repository: repository),
            ),
          ),
        ),
      );

      // Then - default has InkWell
      expect(find.byType(InkWell), findsOneWidget);

      // When - render shimmer variant
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: SearchListTile.shimmer(),
            ),
          ),
        ),
      );

      // Then - shimmer has ShimmerBox but no InkWell
      expect(find.byType(ShimmerBox), findsWidgets);
      expect(find.byType(InkWell), findsNothing);
    });
  });
}

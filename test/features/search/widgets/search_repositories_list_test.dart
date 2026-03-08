import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/core/model/repository.dart';
import 'package:reeepo/features/search/widgets/search_repositories_list.dart';

import '../../../widget_test_helper.dart';

void main() {
  group('SearchRepositoriesList Widget', () {
    testWidgets('SearchRepositoriesList renders with empty list', (
      WidgetTester tester,
    ) async {
      // Given
      const repositories = <Repository>[];

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesList(repositories: repositories),
                ],
              ),
            ),
          ),
        ),
      );

      // Then - no tiles are rendered for empty list
      expect(find.byType(InkWell), findsNothing);
      expect(find.byType(CustomScrollView), findsOneWidget);
    });

    testWidgets('SearchRepositoriesList renders single repository', (
      WidgetTester tester,
    ) async {
      // Given
      final repositories = [
        Repository(
          id: RepositoryId('1'),
          name: 'Test Repo',
          description: 'Test Description',
        ),
      ];

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesList(repositories: repositories),
                ],
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(SearchRepositoriesList), findsOneWidget);
      expect(find.byType(InkWell), findsOneWidget);
      expect(find.text('Test Repo'), findsOneWidget);
      expect(find.text('Test Description'), findsOneWidget);
    });

    testWidgets('SearchRepositoriesList renders multiple repositories', (
      WidgetTester tester,
    ) async {
      // Given
      final repositories = [
        Repository(
          id: RepositoryId('1'),
          name: 'Repo 1',
          description: 'Description 1',
        ),
        Repository(
          id: RepositoryId('2'),
          name: 'Repo 2',
          description: 'Description 2',
        ),
        Repository(
          id: RepositoryId('3'),
          name: 'Repo 3',
          description: 'Description 3',
        ),
      ];

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesList(repositories: repositories),
                ],
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(InkWell), findsNWidgets(3));
      expect(find.text('Repo 1'), findsOneWidget);
      expect(find.text('Repo 2'), findsOneWidget);
      expect(find.text('Repo 3'), findsOneWidget);
    });

    testWidgets('SearchRepositoriesList calls onRepositoryTap callback', (
      WidgetTester tester,
    ) async {
      // Given
      final repositories = [
        Repository(
          id: RepositoryId('1'),
          name: 'Repo 1',
        ),
      ];
      Repository? tappedRepo;

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesList(
                    repositories: repositories,
                    onRepositoryTap: (repo) => tappedRepo = repo,
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.byType(InkWell));
      await tester.pumpAndSettle();

      // Then
      expect(tappedRepo, isNotNull);
      expect(tappedRepo?.name, equals('Repo 1'));
    });

    testWidgets('SearchRepositoriesList callback provides correct repository', (
      WidgetTester tester,
    ) async {
      // Given
      final repo1 = Repository(
        id: RepositoryId('1'),
        name: 'First Repo',
      );
      final repo2 = Repository(
        id: RepositoryId('2'),
        name: 'Second Repo',
      );
      final repositories = [repo1, repo2];
      Repository? tappedRepo;

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesList(
                    repositories: repositories,
                    onRepositoryTap: (repo) => tappedRepo = repo,
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      // Tap the second repository
      await tester.tap(find.byType(InkWell).at(1));
      await tester.pumpAndSettle();

      // Then
      expect(tappedRepo?.name, equals('Second Repo'));
      expect(tappedRepo?.id.value, equals('2'));
    });

    testWidgets('SearchRepositoriesList handles null onRepositoryTap', (
      WidgetTester tester,
    ) async {
      // Given
      final repositories = [
        Repository(
          id: RepositoryId('1'),
          name: 'Repo 1',
        ),
      ];

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesList(
                    repositories: repositories,
                    onRepositoryTap: null,
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      // Then - should not throw error
      await tester.tap(find.byType(InkWell));
      await tester.pumpAndSettle();

      expect(find.byType(InkWell), findsOneWidget);
    });

    testWidgets('SearchRepositoriesList is a SliverList', (
      WidgetTester tester,
    ) async {
      // Given
      final repositories = [
        Repository(
          id: RepositoryId('1'),
          name: 'Repo',
        ),
      ];

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesList(repositories: repositories),
                ],
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(SliverList), findsOneWidget);
    });

    testWidgets('SearchRepositoriesList creates correct number of tiles', (
      WidgetTester tester,
    ) async {
      // Given
      final repositories = List.generate(
        5,
        (index) => Repository(
          id: RepositoryId('$index'),
          name: 'Repo $index',
        ),
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesList(repositories: repositories),
                ],
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(InkWell), findsNWidgets(5));
    });

    testWidgets('SearchRepositoriesList preserves repository data', (
      WidgetTester tester,
    ) async {
      // Given
      final repositories = [
        Repository(
          id: RepositoryId('123'),
          name: 'Flutter SDK',
          description: 'The Flutter framework and related packages.',
          thumbnailUrl: 'https://example.com/flutter.png',
          owner: 'Google',
        ),
      ];

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesList(repositories: repositories),
                ],
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.text('Flutter SDK'), findsOneWidget);
      expect(
        find.text('The Flutter framework and related packages.'),
        findsOneWidget,
      );
    });

    testWidgets('SearchRepositoriesList updates when repositories change', (
      WidgetTester tester,
    ) async {
      // Given
      var repositories = [
        Repository(
          id: RepositoryId('1'),
          name: 'Initial Repo',
        ),
      ];

      // When - initial render
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesList(repositories: repositories),
                ],
              ),
            ),
          ),
        ),
      );

      expect(find.text('Initial Repo'), findsOneWidget);

      // Update repositories
      repositories = [
        Repository(
          id: RepositoryId('2'),
          name: 'Updated Repo',
        ),
      ];

      // When - rebuild with new repositories
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesList(repositories: repositories),
                ],
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.text('Updated Repo'), findsOneWidget);
    });
  });
}

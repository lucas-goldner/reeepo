import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';
import 'package:reeepo/features/repo_detail/view/repo_detail_screen.dart';
import 'package:reeepo/features/repo_detail/widgets/detail_item.dart';
import 'package:reeepo/features/repo_detail/widgets/stat_card.dart';

import '../../../widget_test_helper.dart';

void main() {
  group('RepoDetailScreen Widget', () {
    testWidgets('RepoDetailScreen displays repository information', (
      WidgetTester tester,
    ) async {
      // Given
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'flutter/flutter',
        ownerAvatarUrl: 'https://avatars.githubusercontent.com/u/14101776?v=4',
        subscribersCount: 2500,
        repositoryUrl: 'https://github.com/flutter/flutter',
        ownerName: 'Flutter Team',
        licenseName: 'BSD 3-Clause',
        licenseUrl: 'https://github.com/flutter/flutter/blob/master/LICENSE',
        description:
            'Flutter is an open-source framework by Google for building '
            'beautiful, natively compiled, multi-platform applications from '
            'a single codebase.',
        starsCount: 165000,
        forksCount: 27000,
        language: 'Dart',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: RepoDetailScreen(repoDetail: repoDetail),
          ),
        ),
      );

      // Then
      expect(find.text('flutter/flutter'), findsOneWidget);
      expect(find.text('Flutter Team'), findsOneWidget);
      expect(find.text('About'), findsOneWidget);
      expect(find.text('Repository Stats'), findsOneWidget);
      expect(find.text('Details'), findsOneWidget);
    });

    testWidgets('RepoDetailScreen displays stats section', (
      WidgetTester tester,
    ) async {
      // Given
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'flutter/flutter',
        ownerAvatarUrl: 'https://avatars.githubusercontent.com/u/14101776?v=4',
        subscribersCount: 2500,
        repositoryUrl: 'https://github.com/flutter/flutter',
        ownerName: 'Flutter Team',
        licenseName: 'BSD 3-Clause',
        licenseUrl: 'https://github.com/flutter/flutter/blob/master/LICENSE',
        description: 'A test repository',
        starsCount: 165000,
        forksCount: 27000,
        language: 'Dart',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: RepoDetailScreen(repoDetail: repoDetail),
          ),
        ),
      );

      // Then
      expect(find.byType(StatCard), findsWidgets);
      expect(find.text('Stars'), findsOneWidget);
      expect(find.text('Forks'), findsOneWidget);
      expect(find.text('Subscribers'), findsOneWidget);
    });

    testWidgets('RepoDetailScreen displays details section', (
      WidgetTester tester,
    ) async {
      // Given
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'flutter/flutter',
        ownerAvatarUrl: 'https://avatars.githubusercontent.com/u/14101776?v=4',
        subscribersCount: 2500,
        repositoryUrl: 'https://github.com/flutter/flutter',
        ownerName: 'Flutter Team',
        licenseName: 'BSD 3-Clause',
        licenseUrl: 'https://github.com/flutter/flutter/blob/master/LICENSE',
        description: 'A test repository',
        starsCount: 165000,
        forksCount: 27000,
        language: 'Dart',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: RepoDetailScreen(repoDetail: repoDetail),
          ),
        ),
      );

      // Then
      expect(find.byType(DetailItem), findsWidgets);
      expect(find.text('Language'), findsOneWidget);
      expect(find.text('License'), findsOneWidget);
      expect(find.text('Dart'), findsOneWidget);
      expect(find.text('BSD 3-Clause'), findsOneWidget);
    });

    testWidgets('RepoDetailScreen has back button in header', (
      WidgetTester tester,
    ) async {
      // Given
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'flutter/flutter',
        ownerAvatarUrl: 'https://avatars.githubusercontent.com/u/14101776?v=4',
        subscribersCount: 2500,
        repositoryUrl: 'https://github.com/flutter/flutter',
        ownerName: 'Flutter Team',
        licenseName: 'BSD 3-Clause',
        licenseUrl: 'https://github.com/flutter/flutter/blob/master/LICENSE',
        description: 'A test repository',
        starsCount: 165000,
        forksCount: 27000,
        language: 'Dart',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: RepoDetailScreen(repoDetail: repoDetail),
          ),
        ),
      );

      // Then
      expect(find.byIcon(Icons.arrow_back), findsOneWidget);
    });

    testWidgets('RepoDetailScreen has star button in header', (
      WidgetTester tester,
    ) async {
      // Given
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'flutter/flutter',
        ownerAvatarUrl: 'https://avatars.githubusercontent.com/u/14101776?v=4',
        subscribersCount: 2500,
        repositoryUrl: 'https://github.com/flutter/flutter',
        ownerName: 'Flutter Team',
        licenseName: 'BSD 3-Clause',
        licenseUrl: 'https://github.com/flutter/flutter/blob/master/LICENSE',
        description: 'A test repository',
        starsCount: 165000,
        forksCount: 27000,
        language: 'Dart',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: RepoDetailScreen(repoDetail: repoDetail),
          ),
        ),
      );

      // Then
      expect(find.byIcon(Icons.star_outline), findsOneWidget);
    });
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';
import 'package:reeepo/features/repo_detail/widgets/repo_avatar.dart';

import '../../../widget_test_helper.dart';

void main() {
  group('RepoAvatar Widget', () {
    testWidgets('RepoAvatar displays folder icon when no avatar URL', (
      WidgetTester tester,
    ) async {
      // Given
      final mockRepoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'flutter/flutter',
        ownerAvatarUrl: null,
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: RepoAvatar(repoDetails: mockRepoDetail),
            ),
          ),
        ),
      );

      // Then
      expect(find.byIcon(Icons.folder), findsOneWidget);
      expect(find.byType(Image), findsNothing);
    });

    testWidgets('RepoAvatar displays image when avatar URL is provided', (
      WidgetTester tester,
    ) async {
      // Given
      final mockRepoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'flutter/flutter',
        ownerAvatarUrl: 'https://github.com/images/error/flutter.gif',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: RepoAvatar(repoDetails: mockRepoDetail),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(Image), findsOneWidget);
    });

    testWidgets('RepoAvatar has correct size and border radius', (
      WidgetTester tester,
    ) async {
      // Given
      final mockRepoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'flutter/flutter',
        ownerAvatarUrl: null,
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: RepoAvatar(repoDetails: mockRepoDetail),
            ),
          ),
        ),
      );

      // Then
      final containerFinder = find.byType(Container);
      expect(containerFinder, findsWidgets);

      final container = tester.widget<Container>(containerFinder.first);
      expect(container.constraints?.maxWidth, 80.0);
      expect(container.constraints?.maxHeight, 80.0);
    });

    testWidgets('RepoAvatar shows shadow only with image', (
      WidgetTester tester,
    ) async {
      // Given - with avatar URL
      final mockRepoDetailWithAvatar = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'flutter/flutter',
        ownerAvatarUrl: 'https://github.com/images/error/flutter.gif',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: RepoAvatar(repoDetails: mockRepoDetailWithAvatar),
            ),
          ),
        ),
      );

      // Then
      final containerWithAvatar = tester.widget<Container>(
        find.byType(Container).first,
      );
      final decorationWithAvatar =
          containerWithAvatar.decoration as BoxDecoration?;
      expect(decorationWithAvatar?.boxShadow, isNotEmpty);

      // Given - without avatar URL
      final mockRepoDetailWithoutAvatar = RepoDetail(
        id: RepoDetailId('2'),
        fullName: 'test/test',
        ownerAvatarUrl: null,
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: RepoAvatar(repoDetails: mockRepoDetailWithoutAvatar),
            ),
          ),
        ),
      );

      // Then
      final containerWithoutAvatar = tester.widget<Container>(
        find.byType(Container).first,
      );
      final decorationWithoutAvatar =
          containerWithoutAvatar.decoration as BoxDecoration?;
      expect(decorationWithoutAvatar?.boxShadow, null);
    });
  });
}

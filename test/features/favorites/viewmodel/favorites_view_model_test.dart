import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:reeepo/core/application/shared_preferences_provider.dart';
import 'package:reeepo/core/model/repository.dart';
import 'package:reeepo/core/model/view_phase.dart';
import 'package:reeepo/core/store/favorites_store.dart';
import 'package:reeepo/features/favorites/viewmodel/favorites_view_model.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';

import '../../../helpers/fake/fake_shared_preferences.dart';

ProviderContainer _createContainer() {
  final fakeSharedPreferences = FakeSharedPreferences();

  return ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(fakeSharedPreferences),
    ],
  );
}

void main() {
  group('FavoritesViewModel', () {
    test('Given a new FavoritesViewModel, when built, '
        'then initializes with initializing state', () {
      // Given
      final container = _createContainer();

      // When
      final favoritesPhase = container.read(favoritesViewModelProvider);

      // Then
      expect(favoritesPhase.isInitializing, true);
      expect(favoritesPhase.isSubmitting, false);
    });

    test('Given FavoritesViewModel, when initState completes, '
        'then completes successfully', () async {
      // Given
      final container = _createContainer();
      final viewModel = container.read(favoritesViewModelProvider.notifier);

      // When & Then
      expect(viewModel.initState(), completes);
    });

    test('Given FavoritesViewModel, when addFavorite completes, '
        'then completes successfully', () async {
      // Given
      final container = _createContainer();
      final viewModel = container.read(favoritesViewModelProvider.notifier);
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'flutter/flutter',
      );

      // When & Then
      expect(viewModel.addFavorite(repoDetail), completes);
    });

    test('Given FavoritesViewModel, when removeFavorite completes, '
        'then completes successfully', () async {
      // Given
      final container = _createContainer();
      final viewModel = container.read(favoritesViewModelProvider.notifier);
      final repositoryId = RepositoryId('1');

      // When & Then
      expect(viewModel.removeFavorite(repositoryId), completes);
    });

    test('Given FavoritesViewModel, when addFavorite is called, '
        'then favorite is added to store', () async {
      // Given
      final container = _createContainer();
      final viewModel = container.read(favoritesViewModelProvider.notifier);
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'flutter/flutter',
      );

      // When
      await viewModel.addFavorite(repoDetail);

      // Then - favorite is in store
      final favorites = container.read(favoritesStoreProvider);
      expect(favorites, contains(RepositoryId('1')));
      expect(favorites[RepositoryId('1')]?.fullName, equals('flutter/flutter'));
    });

    test('Given FavoritesViewModel with favorite in store, when removeFavorite '
        'is called, then favorite is removed from store', () async {
      // Given
      final container = _createContainer();
      final viewModel = container.read(favoritesViewModelProvider.notifier);
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'flutter/flutter',
      );
      await viewModel.addFavorite(repoDetail);

      // When
      await viewModel.removeFavorite(RepositoryId('1'));

      // Then - favorite is removed from store
      final favorites = container.read(favoritesStoreProvider);
      expect(favorites, isNot(contains(RepositoryId('1'))));
    });

    test('Given FavoritesViewModel, when multiple addFavorites are called, '
        'then handles sequential additions', () async {
      // Given
      final container = _createContainer();
      final viewModel = container.read(favoritesViewModelProvider.notifier);
      final repo1 = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'flutter/flutter',
      );
      final repo2 = RepoDetail(
        id: RepoDetailId('2'),
        fullName: 'dart-lang/sdk',
      );

      // When
      await viewModel.addFavorite(repo1);
      await viewModel.addFavorite(repo2);

      // Then
      final favorites = container.read(favoritesStoreProvider);
      expect(favorites.length, equals(2));
      expect(favorites[RepositoryId('1')]?.fullName, equals('flutter/flutter'));
      expect(favorites[RepositoryId('2')]?.fullName, equals('dart-lang/sdk'));
    });

    test('Given FavoritesViewModel, when build is called, '
        'then returns FavoritesPhase with initializing stage', () {
      // Given
      final container = _createContainer();

      // When
      final phase = container.read(favoritesViewModelProvider);

      // Then
      expect(phase, isA<FavoritesPhase>());
      expect(phase.stages, contains(ViewStage.initializing));
    });

    test('Given FavoritesViewModel with favorites, when initState is called, '
        'then restores favorites from storage', () async {
      // Given
      final container = _createContainer();
      final viewModel = container.read(favoritesViewModelProvider.notifier);
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'flutter/flutter',
      );
      // First, add a favorite to save it
      await viewModel.addFavorite(repoDetail);

      // Create a new container to simulate app restart
      final newContainer = _createContainer();
      // Copy the saved data to the new container's shared preferences
      final sharedPrefs = newContainer.read(sharedPreferencesProvider);
      final originalSharedPrefs = container.read(sharedPreferencesProvider);
      final savedData = originalSharedPrefs.getString('favorites');
      if (savedData != null) {
        await sharedPrefs.setString('favorites', savedData);
      }

      final newViewmodel =
          newContainer.read(favoritesViewModelProvider.notifier);

      // When
      await newViewmodel.initState();

      // Then - favorite is restored
      final favorites = newContainer.read(favoritesStoreProvider);
      expect(favorites, contains(RepositoryId('1')));
    });
  });
}

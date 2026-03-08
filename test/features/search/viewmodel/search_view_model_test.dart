import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:reeepo/core/model/view_phase.dart';
import 'package:reeepo/features/search/viewmodel/search_view_model.dart';

void main() {
  group('SearchViewModel', () {
    test(
      'Given a new SearchViewModel, when built, '
      'then initializes with empty state',
      () {
        // Given
        final container = ProviderContainer();

        // When
        final searchPhase = container.read(searchViewModelProvider);

        // Then
        expect(searchPhase.isInitializing, true);
        expect(searchPhase.isFetching, false);
      },
    );

    test(
      'Given SearchViewModel, when search is called, '
      'then sets isFetching to true',
      () async {
        // Given
        final container = ProviderContainer();
        final viewModel = container.read(searchViewModelProvider.notifier);

        // When
        final searchFuture = viewModel.search(query: 'flutter');
        // Let the event loop process the state update
        await Future<void>.value();

        // Then - while fetching
        final phase = container.read(searchViewModelProvider);
        expect(phase.isFetching, true);

        await searchFuture;
      },
    );

    test(
      'Given SearchViewModel with active search, when search completes, '
      'then sets isFetching to false',
      () async {
        // Given
        final container = ProviderContainer();
        final viewModel = container.read(searchViewModelProvider.notifier);

        // When
        await viewModel.search(query: 'flutter');

        // Then - after fetching
        final phase = container.read(searchViewModelProvider);
        expect(phase.isFetching, false);
      },
    );

    test(
      'Given SearchViewModel, when search is called multiple times, '
      'then handles sequential searches',
      () async {
        // Given
        final container = ProviderContainer();
        final viewModel = container.read(searchViewModelProvider.notifier);

        // When
        await viewModel.search(query: 'first');
        final phase = container.read(searchViewModelProvider);
        expect(phase.isFetching, false);

        await viewModel.search(query: 'second');
        final secondPhase = container.read(searchViewModelProvider);

        // Then
        expect(secondPhase.isFetching, false);
      },
    );

    test(
      'Given SearchViewModel, when initState is called, '
      'then completes without error',
      () async {
        // Given
        final container = ProviderContainer();
        final viewModel = container.read(searchViewModelProvider.notifier);

        // When & Then
        expect(viewModel.initState, returnsNormally);
      },
    );

    test(
      'Given SearchViewModel, when dispose is called, '
      'then completes without error',
      () {
        // Given
        final container = ProviderContainer();
        final viewModel = container.read(searchViewModelProvider.notifier);

        // When & Then
        expect(viewModel.dispose, returnsNormally);
      },
    );

    test(
      'Given SearchViewModel, when build is called, '
      'then returns SearchPhase with initializing stage',
      () {
        // Given
        final container = ProviderContainer();

        // When
        final phase = container.read(searchViewModelProvider);

        // Then
        expect(phase, isA<SearchPhase>());
        expect(phase.stages, contains(ViewStage.initializing));
      },
    );
  });
}

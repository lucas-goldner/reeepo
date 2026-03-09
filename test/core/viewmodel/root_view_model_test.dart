import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:reeepo/core/application/shared_preferences_provider.dart';
import 'package:reeepo/core/model/view_phase.dart';
import 'package:reeepo/core/viewmodel/root_view_model.dart';

import '../../helpers/fake/fake_shared_preferences.dart';

ProviderContainer _createContainer() {
  final fakeSharedPreferences = FakeSharedPreferences();

  return ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(fakeSharedPreferences),
    ],
  );
}

void main() {
  group('RootViewModel', () {
    test('Given a new RootViewModel, when built, '
        'then initializes with initializing state', () {
      // Given
      final container = _createContainer();

      // When
      final rootPhase = container.read(rootViewModelProvider);

      // Then
      expect(rootPhase.isInitializing, true);
    });

    test('Given RootViewModel, when initState completes, '
        'then completes successfully', () async {
      // Given
      final container = _createContainer();
      final viewModel = container.read(rootViewModelProvider.notifier);

      // When & Then
      expect(viewModel.initState(), completes);
    });

    test('Given RootViewModel, when initState completes, '
        'then sets isInitializing to false', () async {
      // Given
      final container = _createContainer();
      final viewModel = container.read(rootViewModelProvider.notifier);

      // When
      await viewModel.initState();

      // Then - after initializing
      final phase = container.read(rootViewModelProvider);
      expect(phase.isInitializing, false);
    });

    test('Given RootViewModel, when build is called, '
        'then returns RootPhase with initializing stage', () {
      // Given
      final container = _createContainer();

      // When
      final phase = container.read(rootViewModelProvider);

      // Then
      expect(phase, isA<RootPhase>());
      expect(phase.stages, contains(ViewStage.initializing));
    });
  });
}

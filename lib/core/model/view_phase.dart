import 'package:flutter/foundation.dart';

import 'package:reeepo/system/foundation/state_transition.dart';

/// Marker interface of view phase.
abstract interface class ViewPhase {
  // marker interface
}

/// Marker interface of view phase transition factory.
final class ViewPhaseTransitionFactory<T extends ViewPhase> {
  const ViewPhaseTransitionFactory();
}

extension type const ViewStage(String value) implements String {
  static const ViewStage initializing = ViewStage('initializing');
  static const ViewStage fetching = ViewStage('fetching');
  static const ViewStage paging = ViewStage('paging');
  static const ViewStage submitting = ViewStage('submitting');
}

@immutable
abstract base class ViewPhaseAdapter<T extends ViewPhaseAdapter<T>>
    implements ViewPhase {
  const ViewPhaseAdapter([this._stages = const {ViewStage.initializing}]);

  ViewPhaseAdapter.from(Set<ViewStage> stages) : _stages = {...stages};

  final Set<ViewStage> _stages;

  Set<ViewStage> get stages => _stages;

  T copyWith(Set<ViewStage> stages);

  T union(Set<ViewStage> stages) => copyWith(_stages.union(stages));

  T difference(Set<ViewStage> stages) => copyWith(_stages.difference(stages));

  T operator +(Set<ViewStage> stages) => union(stages);

  T operator -(Set<ViewStage> stages) => difference(stages);

  bool contains(ViewStage stage) => _stages.contains(stage);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ViewPhaseAdapter &&
            runtimeType == other.runtimeType &&
            setEquals(_stages, other._stages);
  }

  @override
  int get hashCode => _stages.hashCode;
}

// =====
// Initialize
// =====
base mixin ViewPhaseAdapterInitializing<
  T extends ViewPhaseAdapterInitializing<T>
>
    on ViewPhaseAdapter<T> {
  bool get isInitializing => contains(ViewStage.initializing);

  T startInit() => this + {ViewStage.initializing};

  T endInit() => this - {ViewStage.initializing};
}

extension ViewPhaseInitializingTransitioning<
  T extends ViewPhaseAdapterInitializing<T>
>
    on ViewPhaseTransitionFactory<T> {
  StateTransitionSet<T> init() => StateTransitionSet.pair(
    start: StateTransitionAdapter((phase) => phase.startInit()),
    end: StateTransitionAdapter((phase) => phase.endInit()),
  );
}

// =====
// Fetch
// =====
base mixin ViewPhaseAdapterFetching<T extends ViewPhaseAdapterFetching<T>>
    on ViewPhaseAdapter<T> {
  bool get isFetching => contains(ViewStage.fetching);

  T startFetch() => this + {ViewStage.fetching};

  T endFetch() => this - {ViewStage.fetching};
}

extension ViewPhaseFetchingTransitioning<T extends ViewPhaseAdapterFetching<T>>
    on ViewPhaseTransitionFactory<T> {
  StateTransitionSet<T> fetch() => StateTransitionSet.pair(
    start: StateTransitionAdapter((phase) => phase.startFetch()),
    end: StateTransitionAdapter((phase) => phase.endFetch()),
  );
}

// =====
// Paging
// =====
base mixin ViewPhaseAdapterPaging<T extends ViewPhaseAdapterPaging<T>>
    on ViewPhaseAdapter<T> {
  bool get isPaging => contains(ViewStage.paging);

  T startPaging() => this + {ViewStage.fetching, ViewStage.paging};

  T endPaging() => this - {ViewStage.fetching, ViewStage.paging};
}

extension ViewPhasePagingTransitioning<T extends ViewPhaseAdapterPaging<T>>
    on ViewPhaseTransitionFactory<T> {
  StateTransitionSet<T> paging() => StateTransitionSet.pair(
    start: StateTransitionAdapter((phase) => phase.startPaging()),
    end: StateTransitionAdapter((phase) => phase.endPaging()),
  );
}

// =====
// Submit
// =====
base mixin ViewPhaseAdapterSubmitting<T extends ViewPhaseAdapterSubmitting<T>>
    on ViewPhaseAdapter<T> {
  bool get isSubmitting => contains(ViewStage.submitting);

  T startSubmit() => this + {ViewStage.submitting};

  T endSubmit() => this - {ViewStage.submitting};
}

extension ViewPhaseSubmittingTransitioningX<
  T extends ViewPhaseAdapterSubmitting<T>
>
    on ViewPhaseTransitionFactory<T> {
  StateTransitionSet<T> submit() => StateTransitionSet.pair(
    start: StateTransitionAdapter((phase) => phase.startSubmit()),
    end: StateTransitionAdapter((phase) => phase.endSubmit()),
  );

  StateTransition<T> startSubmit() =>
      StateTransitionAdapter((phase) => phase.startSubmit());

  StateTransition<T> endSubmit() =>
      StateTransitionAdapter((phase) => phase.endSubmit());
}

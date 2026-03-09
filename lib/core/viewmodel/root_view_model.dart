import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:reeepo/core/model/view_phase.dart';
import 'package:reeepo/features/favorites/facade/favorites_facade.dart';
import 'package:reeepo/system/foundation/view_model_mixin.dart';

final rootViewModelProvider = NotifierProvider<RootViewModel, RootPhase>(
  RootViewModel.new,
);

const _transitions = ViewPhaseTransitionFactory<RootPhase>();

@immutable
final class RootPhase extends ViewPhaseAdapter<RootPhase>
    with ViewPhaseAdapterInitializing<RootPhase> {
  RootPhase({Set<ViewStage> stages = const {ViewStage.initializing}})
    : super.from(stages);

  @override
  RootPhase copyWith(Set<ViewStage> stages) {
    return RootPhase(stages: stages);
  }
}

class RootViewModel extends Notifier<RootPhase> with ViewModelMixin<RootPhase> {
  @override
  RootPhase build() {
    return RootPhase();
  }

  Future<void> initState() async {
    await runWithTransitions(_transitions.init(), () async {
      await FavoritesFacade.fetch(ref: ref);
    });
  }
}

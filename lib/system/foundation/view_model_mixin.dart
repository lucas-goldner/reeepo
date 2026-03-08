import 'package:flutter/foundation.dart';

import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'state_transition.dart';

mixin ViewModelMixin<State> on AutoDisposeNotifier<State> {
  /// Execute state transition if mounted, else do nothing.
  @protected
  void emit(StateTransition<State> transition) {
    return emitAll([transition]);
  }

  /// Execute state transition if mounted, else do nothing.
  @protected
  void emitAll(Iterable<StateTransition<State>> transitions) {
    state = transitions.fold(state, (acc, t) => t(acc));
  }

  /// Execute async action with enclosing state transition pair.
  @protected
  Future<U> runWithTransitions<U>(
    StateTransitionSet<State> transitions,
    Future<U> Function() action,
  ) async {
    try {
      emit(transitions.start);
      return await action();
    } finally {
      emit(transitions.end);
    }
  }
}

import 'package:flutter/foundation.dart';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reeepo/system/foundation/state_transition.dart';

mixin ViewModelMixin<State> on AnyNotifier<State, State> {
  /// Execute state transition if mounted, else do nothing.
  @protected
  void emit(StateTransition<State> transition) {
    return emitAll([transition]);
  }

  /// Execute state transition if mounted, else do nothing.
  @protected
  void emitAll(Iterable<StateTransition<State>> transitions) {
    state = transitions.fold(state, (acc, t) => t.next(acc));
  }

  /// Execute async action with enclosing state transition pair.
  @protected
  Future<U> runWithTransitions<U>(
    StateTransitionSet<State> transitions,
    Future<U> Function() action,
  ) async {
    try {
      emitAll(transitions.start);
      return await action();
    } finally {
      emitAll(transitions.end);
    }
  }
}

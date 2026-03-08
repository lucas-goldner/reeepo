/// Base interface for state transitions
// ignore: one_member_abstracts
abstract interface class StateTransition<T> {
  T call(T state);
}

/// Adapter implementation for state transitions
class StateTransitionAdapter<T> implements StateTransition<T> {
  const StateTransitionAdapter(this._transition);

  final T Function(T state) _transition;

  @override
  T call(T state) => _transition(state);
}

/// Pair of state transitions (start and end)
class StateTransitionSet<T> {
  const StateTransitionSet({required this.start, required this.end});

  factory StateTransitionSet.pair({
    required StateTransition<T> start,
    required StateTransition<T> end,
  }) => StateTransitionSet(start: start, end: end);

  final StateTransition<T> start;
  final StateTransition<T> end;
}

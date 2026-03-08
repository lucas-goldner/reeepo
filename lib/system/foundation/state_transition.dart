// ignore: one_member_abstracts
abstract interface class StateTransition<T> {
  T next(T value);
}

base class StateTransitionAdapter<T> implements StateTransition<T> {
  const StateTransitionAdapter(this.callback);

  final T Function(T) callback;

  @override
  T next(T value) => callback(value);
}

class StateTransitionSet<T> {
  const StateTransitionSet({required this.start, required this.end});

  StateTransitionSet.pair({
    required StateTransition<T> start,
    required StateTransition<T> end,
  }) : start = [start],
       end = [end];

  final List<StateTransition<T>> start;
  final List<StateTransition<T>> end;
}

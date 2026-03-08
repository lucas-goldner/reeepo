import 'dart:async';

import 'package:flutter_hooks/flutter_hooks.dart';

class Debouncer<T> {
  Debouncer({required this.duration, required this.callback});

  final Duration duration;
  final void Function(T) callback;
  Timer? _timer;

  void call(T value) {
    _timer?.cancel();
    _timer = Timer(duration, () => callback(value));
  }

  void cancel() {
    _timer?.cancel();
  }

  void dispose() {
    _timer?.cancel();
  }
}

Debouncer<T> useDebouncer<T>({
  required Duration duration,
  required void Function(T) callback,
}) {
  final debouncer = useMemoized(
    () => Debouncer<T>(duration: duration, callback: callback),
    [duration, callback],
  );

  useEffect(() => debouncer.dispose, [duration, callback]);

  return debouncer;
}

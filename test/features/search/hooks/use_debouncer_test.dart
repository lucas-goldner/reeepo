import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/features/search/hooks/use_debouncer.dart';

void main() {
  group('Debouncer', () {
    test('calls callback after duration', () async {
      var callCount = 0;
      final debouncer = Debouncer<int>(
        duration: const Duration(milliseconds: 100),
        callback: (_) => callCount++,
      )..call(1);

      expect(callCount, 0);

      await Future<void>.delayed(const Duration(milliseconds: 150));
      expect(callCount, 1);

      debouncer.dispose();
    });

    test('cancels previous timer on new call', () async {
      var callCount = 0;
      final debouncer = Debouncer<int>(
        duration: const Duration(milliseconds: 100),
        callback: (_) => callCount++,
      )..call(1);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      debouncer.call(2);

      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(callCount, 0);

      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(callCount, 1);

      debouncer.dispose();
    });

    test('cancel stops the timer', () async {
      var callCount = 0;
      final debouncer =
          Debouncer<int>(
              duration: const Duration(milliseconds: 100),
              callback: (_) => callCount++,
            )
            ..call(1)
            ..cancel();

      await Future<void>.delayed(const Duration(milliseconds: 150));
      expect(callCount, 0);

      debouncer.dispose();
    });

    test('dispose stops the timer', () async {
      var callCount = 0;
      Debouncer<int>(
          duration: const Duration(milliseconds: 100),
          callback: (_) => callCount++,
        )
        ..call(1)
        ..dispose();

      await Future<void>.delayed(const Duration(milliseconds: 150));
      expect(callCount, 0);
    });

    test('passes correct value to callback', () async {
      late int receivedValue;
      final debouncer = Debouncer<int>(
        duration: const Duration(milliseconds: 100),
        callback: (value) => receivedValue = value,
      )..call(42);

      await Future<void>.delayed(const Duration(milliseconds: 150));

      expect(receivedValue, 42);

      debouncer.dispose();
    });

    test('works with String values', () async {
      late String receivedValue;
      final debouncer = Debouncer<String>(
        duration: const Duration(milliseconds: 100),
        callback: (value) => receivedValue = value,
      )..call('test');

      await Future<void>.delayed(const Duration(milliseconds: 150));

      expect(receivedValue, 'test');

      debouncer.dispose();
    });
  });
}

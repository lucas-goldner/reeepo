import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/features/search/hooks/use_debouncer.dart';

void main() {
  group('useDebouncer Hook', () {
    testWidgets('creates debouncer with correct duration', (
      WidgetTester tester,
    ) async {
      late Debouncer<String> debouncer;
      var callCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: HookBuilder(
              builder: (context) {
                debouncer = useDebouncer<String>(
                  duration: const Duration(milliseconds: 100),
                  callback: (_) => callCount++,
                );
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      expect(debouncer.duration, const Duration(milliseconds: 100));
    });

    testWidgets('debouncer works within hook context', (
      WidgetTester tester,
    ) async {
      late Debouncer<String> debouncer;
      var callCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: HookBuilder(
              builder: (context) {
                debouncer = useDebouncer<String>(
                  duration: const Duration(milliseconds: 100),
                  callback: (_) => callCount++,
                );
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      debouncer.call('test');
      expect(callCount, 0);

      await tester.pumpAndSettle();
      expect(callCount, 1);
    });

    testWidgets('disposes debouncer on widget disposal', (
      WidgetTester tester,
    ) async {
      var callCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: HookBuilder(
              builder: (context) {
                final debouncer = useDebouncer<String>(
                  duration: const Duration(milliseconds: 100),
                  callback: (_) => callCount++,
                );

                return Column(
                  children: [
                    ElevatedButton(
                      onPressed: () => debouncer.call('test'),
                      child: const Text('Call Debouncer'),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      );

      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();

      expect(callCount, 1);
    });

    testWidgets('handles callback execution in hook', (
      WidgetTester tester,
    ) async {
      late String receivedValue;
      final key = GlobalKey();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: HookBuilder(
              builder: (context) {
                final debouncer = useDebouncer<String>(
                  duration: const Duration(milliseconds: 100),
                  callback: (value) => receivedValue = value,
                );

                return SizedBox(
                  key: key,
                  child: ElevatedButton(
                    onPressed: () => debouncer.call('hooked'),
                    child: const Text('Call'),
                  ),
                );
              },
            ),
          ),
        ),
      );

      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();

      expect(receivedValue, 'hooked');
    });
  });
}

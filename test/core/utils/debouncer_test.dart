import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morpheme_flutter_lite/core/utils/debouncer.dart';

void main() {
  group('Debouncer', () {
    test('should run action after default delay (1000ms)', () {
      fakeAsync((async) {
        final debouncer = Debouncer();
        int callCount = 0;

        debouncer.run(() => callCount++);

        expect(callCount, 0);

        async.elapse(const Duration(milliseconds: 500));
        expect(callCount, 0);

        async.elapse(const Duration(milliseconds: 500));
        expect(callCount, 1);
      });
    });

    test('should run action after custom delay', () {
      fakeAsync((async) {
        const customDelay = 500;
        final debouncer = Debouncer(milliseconds: customDelay);
        int callCount = 0;

        debouncer.run(() => callCount++);

        expect(callCount, 0);

        async.elapse(const Duration(milliseconds: 499));
        expect(callCount, 0);

        async.elapse(const Duration(milliseconds: 1));
        expect(callCount, 1);
      });
    });

    test('should debounce multiple calls and only run the last one', () {
      fakeAsync((async) {
        final debouncer = Debouncer(milliseconds: 1000);
        int callCount = 0;
        String? lastValue;

        void action(String value) {
          callCount++;
          lastValue = value;
        }

        debouncer.run(() => action('first'));
        async.elapse(const Duration(milliseconds: 500));

        debouncer.run(() => action('second'));
        async.elapse(const Duration(milliseconds: 500));

        debouncer.run(() => action('third'));
        async.elapse(const Duration(milliseconds: 1000));

        expect(callCount, 1);
        expect(lastValue, 'third');
      });
    });

    test('should NOT run action if close() is called before delay', () {
      fakeAsync((async) {
        final debouncer = Debouncer(milliseconds: 1000);
        int callCount = 0;

        debouncer.run(() => callCount++);

        async.elapse(const Duration(milliseconds: 500));
        debouncer.close();

        async.elapse(const Duration(milliseconds: 500));
        expect(callCount, 0);
      });
    });

    test('should be able to run new action after close()', () {
      fakeAsync((async) {
        final debouncer = Debouncer(milliseconds: 1000);
        int callCount = 0;

        debouncer.run(() => callCount++);
        debouncer.close();

        debouncer.run(() => callCount++);
        async.elapse(const Duration(milliseconds: 1000));

        expect(callCount, 1);
      });
    });

    test('should be safe to call close() multiple times', () {
      final debouncer = Debouncer();
      expect(() => debouncer.close(), returnsNormally);
      expect(() => debouncer.close(), returnsNormally);
    });

    test('should handle rapid successive calls correctly', () {
      fakeAsync((async) {
        final debouncer = Debouncer(milliseconds: 100);
        int callCount = 0;

        for (int i = 0; i < 10; i++) {
          debouncer.run(() => callCount++);
          async.elapse(const Duration(milliseconds: 50));
        }

        // Total time elapsed: 10 * 50ms = 500ms
        // But each call reset the timer. The last call happened at 450ms.
        // It needs another 100ms from the last call to trigger.
        expect(callCount, 0);

        async.elapse(
          const Duration(milliseconds: 50),
        ); // Total 550ms, 100ms since last run
        expect(callCount, 1);
      });
    });
  });
}

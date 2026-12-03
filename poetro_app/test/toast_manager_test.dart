import 'package:flutter_test/flutter_test.dart';
import 'package:poetro_app/presentation/toast/toast_manager.dart';

void main() {
  // testWidgets runs in fake time, so tester.pump(duration) drives timers.
  const exit = ToastManager.exitDuration;

  List<String> visibleIds(ToastManager m) =>
      m.visible.map((t) => t.id).toList();

  testWidgets('generates unique ids', (tester) async {
    final m = ToastManager();
    final a = m.info('a');
    final b = m.info('b');
    expect(a, isNot(b));
    m.dispose();
  });

  testWidgets('an existing id updates in place instead of duplicating', (
    tester,
  ) async {
    final m = ToastManager();
    m.info('first', id: 'x');
    m.success('second', id: 'x');
    expect(m.visible, hasLength(1));
    expect(m.visible.single.message, 'second');
    m.dispose();
  });

  testWidgets('shows at most 3 and queues the rest by priority', (
    tester,
  ) async {
    final m = ToastManager();
    m.info('1', id: '1', duration: null);
    m.info('2', id: '2', duration: null);
    m.info('3', id: '3', duration: null);
    m.info('low', id: 'low', duration: null);
    m.info('high', id: 'high', priority: 5, duration: null);

    expect(visibleIds(m), ['1', '2', '3']);
    expect(m.queued.map((t) => t.id), ['high', 'low']);

    m.remove('1');
    expect(visibleIds(m), ['2', '3', 'high']);
    m.dispose();
  });

  testWidgets('only the top toast counts down', (tester) async {
    final m = ToastManager();
    m.info('a', id: 'a');
    m.info('b', id: 'b');
    m.info('c', id: 'c');

    await tester.pump(const Duration(seconds: 3));
    expect(m.isClosing('a'), isTrue);
    expect(m.isClosing('b'), isFalse);

    await tester.pump(exit);
    expect(visibleIds(m), ['b', 'c']);

    // b only started counting when a began leaving.
    await tester.pump(const Duration(seconds: 2));
    expect(visibleIds(m), ['b', 'c']);
    expect(m.isClosing('b'), isFalse);

    await tester.pump(const Duration(seconds: 1) + exit);
    expect(visibleIds(m), ['c']);
    m.dispose();
  });

  testWidgets('a toast without duration holds the ones below', (tester) async {
    final m = ToastManager();
    m.info('pinned', id: 'p', duration: null);
    m.info('timed', id: 't');

    await tester.pump(const Duration(seconds: 10));
    expect(visibleIds(m), ['p', 't']);

    m.dismiss('p');
    await tester.pump(exit);
    expect(visibleIds(m), ['t']);

    await tester.pump(const Duration(seconds: 3) + exit);
    expect(m.visible, isEmpty);
    m.dispose();
  });

  testWidgets('dismissing a queued toast removes it at once', (tester) async {
    final m = ToastManager();
    for (final id in ['1', '2', '3', 'q']) {
      m.info(id, id: id, duration: null);
    }
    m.dismiss('q');
    expect(m.queued, isEmpty);
    m.dispose();
  });

  testWidgets('remove is instant', (tester) async {
    final m = ToastManager();
    m.info('a', id: 'a');
    m.remove('a');
    expect(m.visible, isEmpty);
    m.dispose();
  });
}

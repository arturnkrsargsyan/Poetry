import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/toast/toast.dart';
import 'package:poetro_app/presentation/toast/toast_manager.dart';
import 'package:poetro_app/presentation/toast/toast_overlay.dart';

void main() {
  setUp(() {
    if (getIt.isRegistered<ToastManager>()) getIt.unregister<ToastManager>();
    getIt.registerSingleton(ToastManager());
  });

  Future<void> pumpOverlay(WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: ToastOverlay(child: Scaffold())),
    );
    toasts.info('Hello', id: 't', duration: null);
    await tester.pumpAndSettle();
    expect(find.text('Hello'), findsOneWidget);
  }

  testWidgets('swiping right dismisses', (tester) async {
    await pumpOverlay(tester);
    await tester.fling(find.text('Hello'), const Offset(300, 0), 1500);
    await tester.pumpAndSettle();
    expect(toasts.visible, isEmpty);
  });

  testWidgets('swiping left dismisses', (tester) async {
    await pumpOverlay(tester);
    await tester.fling(find.text('Hello'), const Offset(-300, 0), 1500);
    await tester.pumpAndSettle();
    expect(toasts.visible, isEmpty);
  });

  testWidgets('swiping up dismisses', (tester) async {
    await pumpOverlay(tester);
    await tester.fling(find.text('Hello'), const Offset(0, -80), 1000);
    await tester.pumpAndSettle();
    expect(toasts.visible, isEmpty);
  });

  testWidgets('a short drag springs back', (tester) async {
    await pumpOverlay(tester);
    await tester.drag(find.text('Hello'), const Offset(30, 0));
    await tester.pumpAndSettle();
    expect(toasts.visible, hasLength(1));
  });

  testWidgets('dragging down does not dismiss', (tester) async {
    await pumpOverlay(tester);
    await tester.drag(find.text('Hello'), const Offset(0, 200));
    await tester.pumpAndSettle();
    expect(toasts.visible, hasLength(1));
  });

  testWidgets('tapping the action runs it and closes the toast', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: ToastOverlay(child: Scaffold())),
    );
    var undone = 0;
    toasts.success(
      'Removed from favorites',
      duration: null,
      action: ToastAction(label: 'Undo', onPressed: () => undone++),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    expect(undone, 1);
    expect(toasts.visible, isEmpty);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call_store.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/api_inspector/api_inspector_overlay.dart';
import 'package:poetro_app/presentation/router/app_router.dart';

void main() {
  setUp(() {
    if (getIt.isRegistered<ApiCallStore>()) getIt.unregister<ApiCallStore>();
    getIt.registerSingleton(ApiCallStore());
  });

  Future<double> dropAt(WidgetTester tester, Offset to) async {
    await tester.pumpWidget(
      const MaterialApp(home: ApiInspectorOverlay(child: Scaffold())),
    );
    final cube = find.text('0');
    await tester.timedDrag(
      cube,
      to - tester.getCenter(cube),
      const Duration(seconds: 1),
    );
    await tester.pumpAndSettle();
    return tester.getCenter(cube).dx;
  }

  testWidgets('dropped left of center, it glides to the left edge', (
    tester,
  ) async {
    final width = tester.view.physicalSize.width / tester.view.devicePixelRatio;
    expect(await dropAt(tester, Offset(width * 0.4, 300)), 24);
  });

  testWidgets('dropped right of center, it glides to the right edge', (
    tester,
  ) async {
    final width = tester.view.physicalSize.width / tester.view.devicePixelRatio;
    expect(await dropAt(tester, Offset(width * 0.6, 300)), width - 24);
  });

  testWidgets('hidden while the inspector is open, back after', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: rootNavigatorKey,
        builder: (_, child) => ApiInspectorOverlay(child: child!),
        home: const Scaffold(),
      ),
    );

    await tester.tap(find.text('0'));
    await tester.pumpAndSettle();
    expect(find.text('0'), findsNothing);

    rootNavigatorKey.currentState!.pop();
    await tester.pumpAndSettle();
    expect(find.text('0'), findsOneWidget);
  });
}

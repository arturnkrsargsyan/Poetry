import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call_store.dart';
import 'package:poetro_app/data/remote/api_inspector/api_inspector_switch.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/api_inspector/api_inspector_overlay.dart';
import 'package:poetro_app/presentation/router/app_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  setUp(() {
    if (getIt.isRegistered<ApiCallStore>()) getIt.unregister<ApiCallStore>();
    final store = ApiCallStore();
    getIt.registerSingleton(store);

    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    if (getIt.isRegistered<ApiInspectorSwitch>()) {
      getIt.unregister<ApiInspectorSwitch>();
    }
    // On by default here: tests run as a debug build.
    getIt.registerSingleton(
      ApiInspectorSwitch(SharedPreferencesAsync(), store),
    );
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

  testWidgets('switched off, the box goes; the app underneath stays', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ApiInspectorOverlay(child: Scaffold(body: _Counter())),
      ),
    );
    await tester.tap(find.text('taps: 0'));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);

    await getIt<ApiInspectorSwitch>().toggle();
    await tester.pump();

    expect(find.text('0'), findsNothing);
    // Same widget below, state kept.
    expect(find.text('taps: 1'), findsOneWidget);
  });
}

/// Counts its own taps, to show its state survives the switch.
class _Counter extends StatefulWidget {
  const _Counter();

  @override
  State<_Counter> createState() => _CounterState();
}

class _CounterState extends State<_Counter> {
  int _taps = 0;

  @override
  Widget build(BuildContext context) => Center(
    child: GestureDetector(
      onTap: () => setState(() => _taps++),
      child: Text('taps: $_taps'),
    ),
  );
}

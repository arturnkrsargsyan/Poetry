import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call_store.dart';
import 'package:poetro_app/data/remote/api_inspector/api_inspector_switch.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/drawer/app_drawer.dart';
import 'package:poetro_app/presentation/toast/toast_manager.dart';
import 'package:poetro_app/presentation/toast/toast_overlay.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  setUp(() {
    PackageInfo.setMockInitialValues(
      appName: 'Poetro',
      packageName: 'poetro_app',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    if (getIt.isRegistered<ApiInspectorSwitch>()) {
      getIt.unregister<ApiInspectorSwitch>();
    }
    if (getIt.isRegistered<ToastManager>()) getIt.unregister<ToastManager>();
    getIt
      ..registerSingleton(
        ApiInspectorSwitch(SharedPreferencesAsync(), ApiCallStore()),
      )
      ..registerSingleton(ToastManager());
  });

  Future<Finder> openDrawer(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        builder: (_, child) => ToastOverlay(child: child!),
        home: const Scaffold(drawer: AppDrawer()),
      ),
    );
    tester.state<ScaffoldState>(find.byType(Scaffold)).openDrawer();
    await tester.pumpAndSettle();
    return find.text('Version 1.0.0 (1)');
  }

  Future<void> tapTimes(WidgetTester tester, Finder target, int times) async {
    for (var i = 0; i < times; i++) {
      await tester.tap(target);
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('the version sits at the bottom of the drawer', (tester) async {
    final version = await openDrawer(tester);

    expect(version, findsOneWidget);
    expect(
      tester.getTopLeft(version).dy,
      greaterThan(tester.getBottomLeft(find.text('Reading settings')).dy),
    );
  });

  testWidgets('7 taps in a row flip the API inspector, and back', (
    tester,
  ) async {
    final version = await openDrawer(tester);
    final inspector = getIt<ApiInspectorSwitch>();
    final before = inspector.value;

    await tapTimes(tester, version, 5);
    expect(find.text('2 more taps to hide the API inspector'), findsOneWidget);

    await tapTimes(tester, version, 2);
    expect(inspector.value, !before);
    expect(find.text('API inspector hidden'), findsOneWidget);

    await tester.pump(const Duration(seconds: 1)); // A pause: count restarts.
    await tapTimes(tester, version, 7);
    expect(inspector.value, before);

    await tester.pumpAndSettle(const Duration(seconds: 4));
  });

  testWidgets('a pause between taps starts the count over', (tester) async {
    final version = await openDrawer(tester);
    final inspector = getIt<ApiInspectorSwitch>();
    final before = inspector.value;

    await tapTimes(tester, version, 4);
    await tester.pump(const Duration(seconds: 1));
    await tapTimes(tester, version, 3);

    expect(inspector.value, before);
    await tester.pumpAndSettle(const Duration(seconds: 4));
  });
}

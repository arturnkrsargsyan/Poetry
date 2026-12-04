import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:poetro_app/presentation/drawer/app_drawer.dart';

void main() {
  testWidgets('the version sits at the bottom of the drawer', (tester) async {
    PackageInfo.setMockInitialValues(
      appName: 'Poetro',
      packageName: 'poetro_app',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );

    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(drawer: AppDrawer())),
    );
    tester.state<ScaffoldState>(find.byType(Scaffold)).openDrawer();
    await tester.pumpAndSettle();

    final version = find.text('Version 1.0.0 (1)');
    expect(version, findsOneWidget);
    // Below every menu item.
    expect(
      tester.getTopLeft(version).dy,
      greaterThan(tester.getBottomLeft(find.text('Reading settings')).dy),
    );
  });
}

import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/api_inspector/api_inspector_overlay.dart';
import 'package:poetro_app/presentation/router/app_router.dart';
import 'package:poetro_app/presentation/theme/app_theme.dart';
import 'package:poetro_app/presentation/toast/toast_overlay.dart';

class PoetroApp extends StatelessWidget {
  const PoetroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Poetro',
      theme: AppTheme.light,
      routerConfig: appRouter,
      // Both sit above every route, dialogs included. The API inspector
      // shows nothing in release builds.
      builder: (context, child) =>
          ApiInspectorOverlay(child: ToastOverlay(child: child!)),
    );
  }
}

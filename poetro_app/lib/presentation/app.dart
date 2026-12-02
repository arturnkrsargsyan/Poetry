import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/router/app_router.dart';

class PoetroApp extends StatelessWidget {
  const PoetroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Poetro',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerConfig: appRouter,
    );
  }
}

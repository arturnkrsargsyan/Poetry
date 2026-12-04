import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/favorite_poems/favorite_poems_fetcher/favorite_poems_fetcher_cubit.dart';
import 'package:poetro_app/app/reading_settings/reading_settings_fetcher/reading_settings_fetcher_cubit.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/api_inspector/api_inspector_overlay.dart';
import 'package:poetro_app/presentation/router/app_router.dart';
import 'package:poetro_app/presentation/theme/app_theme.dart';
import 'package:poetro_app/presentation/toast/toast_overlay.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PoetroApp extends StatelessWidget {
  const PoetroApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Favorites are shared by the details and favorites screens; loading
    // them at launch means the heart and the list are ready on first open.
    // Reading settings too: a poem must open in the reader's size, not jump.
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          lazy: false,
          create: (_) => getIt<FavoritePoemsFetcherCubit>()..fetch(),
        ),
        BlocProvider(
          lazy: false,
          create: (_) => getIt<ReadingSettingsFetcherCubit>()..fetch(),
        ),
      ],
      child: MaterialApp.router(
        title: 'Poetro',
        theme: AppTheme.light,
        routerConfig: appRouter,
        // Both sit above every route, dialogs included. The API inspector
        // shows nothing in release builds.
        builder: (context, child) => SkeletonizerConfig(
          data: AppTheme.skeleton,
          child: ApiInspectorOverlay(child: ToastOverlay(child: child!)),
        ),
      ),
    );
  }
}

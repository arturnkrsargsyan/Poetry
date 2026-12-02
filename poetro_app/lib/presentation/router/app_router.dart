import 'package:go_router/go_router.dart';
import 'package:poetro_app/domain/entities/poetry_entity.dart';
import 'package:poetro_app/presentation/home/home_page.dart';
import 'package:poetro_app/presentation/poem_details/poem_details_page.dart';
import 'package:poetro_app/presentation/router/app_routes.dart';
import 'package:poetro_app/presentation/router/slide_transition_page.dart';
import 'package:poetro_app/presentation/saved_poems/saved_poems_page.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: AppRoutes.home.path,
      builder: (_, _) => const HomePage(),
      routes: [
        GoRoute(
          path: AppRoutes.poemDetails.path,
          // `extra` is the poem to show; without it a random poem is loaded.
          pageBuilder: (_, state) => SlideTransitionPage(
            child: PoemDetailsPage(poem: state.extra as PoetryEntity?),
          ),
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes.savedPoems.path,
      pageBuilder: (_, _) => const SlideTransitionPage(child: SavedPoemsPage()),
    ),
  ],
);

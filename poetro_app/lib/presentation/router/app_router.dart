import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/presentation/authors/author_poems_page.dart';
import 'package:poetro_app/presentation/authors/authors_page.dart';
import 'package:poetro_app/presentation/favorite_poems/favorite_poems_page.dart';
import 'package:poetro_app/presentation/home/home_page.dart';
import 'package:poetro_app/presentation/poem_details/poem_details_page.dart';
import 'package:poetro_app/presentation/router/app_routes.dart';

/// Lets widgets above the router (e.g. the API inspector overlay) navigate.
final rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  routes: [
    GoRoute(
      path: AppRoutes.home.path,
      builder: (_, _) => const HomePage(),
      routes: [
        GoRoute(
          path: AppRoutes.poemDetails.path,
          // `extra` is the poem to show; without it a random poem is loaded.
          builder: (_, state) =>
              PoemDetailsPage(poem: state.extra as PoemEntity?),
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes.favoritePoems.path,
      builder: (_, _) => const FavoritePoemsPage(),
    ),
    GoRoute(
      path: AppRoutes.authors.path,
      builder: (_, _) => const AuthorsPage(),
      routes: [
        GoRoute(
          path: AppRoutes.authorPoems.path,
          // `extra` is the author's name, as the API lists it.
          builder: (_, state) =>
              AuthorPoemsPage(author: state.extra! as String),
        ),
      ],
    ),
  ],
);

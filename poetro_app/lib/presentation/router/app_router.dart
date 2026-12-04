import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/entities/poem_summary_entity.dart';
import 'package:poetro_app/presentation/authors/author_poems_page.dart';
import 'package:poetro_app/presentation/authors/authors_page.dart';
import 'package:poetro_app/presentation/favorite_poems/favorite_poems_page.dart';
import 'package:poetro_app/presentation/home/home_page.dart';
import 'package:poetro_app/presentation/poem_details/poem_details_page.dart';
import 'package:poetro_app/presentation/reading_history/reading_history_page.dart';
import 'package:poetro_app/presentation/reading_settings/reading_settings_page.dart';
import 'package:poetro_app/presentation/router/app_routes.dart';
import 'package:poetro_app/presentation/search/search_page.dart';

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
          // `extra` is the poem to show, or a search result to load; without
          // it a random poem is loaded.
          builder: (_, state) => switch (state.extra) {
            final PoemEntity poem => PoemDetailsPage(poem: poem),
            final PoemSummaryEntity summary => PoemDetailsPage(
              summary: summary,
            ),
            _ => const PoemDetailsPage(),
          },
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes.favoritePoems.path,
      builder: (_, _) => const FavoritePoemsPage(),
    ),
    GoRoute(path: AppRoutes.search.path, builder: (_, _) => const SearchPage()),
    GoRoute(
      path: AppRoutes.readingSettings.path,
      builder: (_, _) => const ReadingSettingsPage(),
    ),
    GoRoute(
      path: AppRoutes.readingHistory.path,
      builder: (_, _) => const ReadingHistoryPage(),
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

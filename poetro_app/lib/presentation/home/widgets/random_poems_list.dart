import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/home/random_poems_fetcher/random_poems_fetcher_cubit.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/presentation/router/app_routes.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';
import 'package:poetro_app/presentation/widgets/feed_message.dart';
import 'package:poetro_app/presentation/widgets/frosted_bar_background.dart';
import 'package:poetro_app/presentation/widgets/poem_preview_item.dart';
import 'package:poetro_app/presentation/widgets/skeleton_data.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// The home feed: a large "Poetro" header over an endless list of random
/// poems, loaded page by page through [RandomPoemsFetcherCubit].
/// Pull down to get a fresh set.
class RandomPoemsList extends StatefulWidget {
  const RandomPoemsList({super.key});

  @override
  State<RandomPoemsList> createState() => _RandomPoemsListState();
}

class _RandomPoemsListState extends State<RandomPoemsList> {
  static const _firstPageSize = 10;
  static const _pageSize = 5;

  late final PagingController<int, PoemEntity> _pagingController =
      PagingController<int, PoemEntity>(
        getNextPageKey: (state) {
          if (state.lastPageIsEmpty) return null;
          return state.keys.isEmpty ? _firstPageSize : _pageSize;
        },
        fetchPage: _fetchPage,
      );

  /// Fetches [count] poems through [RandomPoemsFetcherCubit].
  Future<List<PoemEntity>> _fetchPage(int count) async {
    final cubit = context.read<RandomPoemsFetcherCubit>();

    await cubit.fetch(count);

    return cubit.state.maybeMap(
      loaded: (state) => state.poems,
      failure: (state) => throw Exception(state.message),
      orElse: () => const [],
    );
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async => _pagingController.refresh(),
      child: PagingListener<int, PoemEntity>(
        controller: _pagingController,
        builder: (context, state, fetchNextPage) => CustomScrollView(
          slivers: [
            const _Header(),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Text(
                  'Poems picked at random. Pull down for a new set.',
                  style: AppTypography.meta,
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
              sliver: PagedSliverList<int, PoemEntity>.separated(
                state: state,
                fetchNextPage: fetchNextPage,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                builderDelegate: PagedChildBuilderDelegate<PoemEntity>(
                  itemBuilder: (context, poem, index) =>
                      PoemPreviewItem(poem: poem),
                  firstPageProgressIndicatorBuilder: (_) => Skeletonizer(
                    child: Column(
                      children: [
                        for (final (i, poem) in SkeletonData.poems.indexed) ...[
                          if (i > 0) const SizedBox(height: 12),
                          PoemPreviewItem(poem: poem),
                        ],
                      ],
                    ),
                  ),
                  newPageProgressIndicatorBuilder: (_) => const Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: Skeletonizer(
                      child: PoemPreviewItem(poem: SkeletonData.poem),
                    ),
                  ),
                  firstPageErrorIndicatorBuilder: (_, _) => FeedMessage(
                    title: "Couldn't load poems",
                    body: 'Check your internet connection and try again.',
                    actionLabel: 'Try again',
                    onAction: _pagingController.refresh,
                  ),
                  newPageErrorIndicatorBuilder: (_, _) => Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Center(
                      child: TextButton(
                        onPressed: fetchNextPage,
                        child: const Text("Couldn't load more. Tap to retry."),
                      ),
                    ),
                  ),
                  noItemsFoundIndicatorBuilder: (_) => FeedMessage(
                    title: 'No poems this time',
                    body: 'Pull down to get a new set.',
                    actionLabel: 'Load poems',
                    onAction: _pagingController.refresh,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Compact pinned bar: menu, the Poetro wordmark and favorites in one row.
/// Frosted, so cards scrolling under it stay faintly visible.
class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      backgroundColor: Colors.transparent,
      flexibleSpace: const FrostedBarBackground(),
      titleSpacing: 4,
      title: Text(
        'Poetro',
        style: AppTypography.wordmark.copyWith(fontSize: 26),
      ),
      actions: [
        IconButton(
          tooltip: 'Search',
          icon: const Icon(Icons.search, color: AppColors.ink),
          onPressed: () => context.push(AppRoutes.search.fullPath),
        ),
        const _FavoritesLink(),
        const SizedBox(width: 8),
      ],
    );
  }
}

/// "Favorites ›": plain tappable text, no button chrome.
class _FavoritesLink extends StatelessWidget {
  const _FavoritesLink();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => context.push(AppRoutes.favoritePoems.fullPath),
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Favorites',
                style: TextStyle(
                  fontFamily: AppTypography.sans,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.plum,
                ),
              ),
              SizedBox(width: 4),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 12,
                color: AppColors.plum,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/search/poem_search_fetcher/poem_search_fetcher_cubit.dart';
import 'package:poetro_app/domain/entities/poem_summary_entity.dart';
import 'package:poetro_app/presentation/router/app_routes.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';

/// Search results in one card, built lazily as they scroll in. Ends with a
/// note when the list was cut at [PoemSearchFetcherCubit.limit].
class SearchResults extends StatelessWidget {
  final List<PoemSummaryEntity> results;
  final bool isCapped;

  const SearchResults({
    super.key,
    required this.results,
    this.isCapped = false,
  });

  static const _radius = Radius.circular(16);

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          sliver: DecoratedSliver(
            decoration: const BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.all(_radius),
              border: Border.fromBorderSide(
                BorderSide(color: AppColors.hairline),
              ),
            ),
            sliver: SliverList.separated(
              itemCount: results.length,
              separatorBuilder: (_, _) => const Divider(
                height: 1,
                indent: 18,
                color: AppColors.hairline,
              ),
              itemBuilder: (_, index) => _ResultRow(
                poem: results[index],
                isFirst: index == 0,
                isLast: index == results.length - 1,
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(24, 14, 24, 32),
          sliver: SliverToBoxAdapter(
            child: isCapped
                ? const Text(
                    'Showing the first ${PoemSearchFetcherCubit.limit}. '
                    'Add a word to narrow it down.',
                    style: AppTypography.meta,
                    textAlign: TextAlign.center,
                  )
                : const SizedBox.shrink(),
          ),
        ),
      ],
    );
  }
}

class _ResultRow extends StatelessWidget {
  final PoemSummaryEntity poem;
  final bool isFirst;
  final bool isLast;

  const _ResultRow({
    required this.poem,
    required this.isFirst,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.vertical(
      top: isFirst ? SearchResults._radius : Radius.zero,
      bottom: isLast ? SearchResults._radius : Radius.zero,
    );
    final lines = poem.linecount == 1 ? '1 line' : '${poem.linecount} lines';

    // The card is painted by the sliver, so the ink needs its own Material.
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        borderRadius: radius,
        onTap: () => context.push(AppRoutes.poemDetails.fullPath, extra: poem),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 16, 14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      poem.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: AppTypography.serif,
                        fontSize: 17,
                        height: 1.3,
                        fontWeight: FontWeight.w500,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${poem.author} · $lines',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.meta,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 13,
                color: AppColors.slate,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

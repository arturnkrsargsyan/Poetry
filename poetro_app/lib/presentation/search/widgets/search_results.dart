import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/search/poem_search_fetcher/poem_search_fetcher_cubit.dart';
import 'package:poetro_app/domain/entities/poem_summary_entity.dart';
import 'package:poetro_app/presentation/router/app_routes.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';
import 'package:poetro_app/presentation/widgets/card_sliver_list.dart';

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

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        const SliverPadding(padding: EdgeInsets.only(top: 8)),
        CardSliverList(
          itemCount: results.length,
          itemBuilder: (context, index, corners) {
            final poem = results[index];
            final lines = poem.linecount == 1
                ? '1 line'
                : '${poem.linecount} lines';
            return CardListRow(
              title: poem.title,
              subtitle: Text('${poem.author} · $lines'),
              corners: corners,
              onTap: () =>
                  context.push(AppRoutes.poemDetails.fullPath, extra: poem),
            );
          },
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

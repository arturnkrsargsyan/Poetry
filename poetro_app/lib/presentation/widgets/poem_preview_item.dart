import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/favorite_poems/favorite_poems_fetcher/favorite_poems_fetcher_cubit.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/presentation/router/app_routes.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';

/// A poem card: title, author, length, and the opening lines so the reader
/// can taste the poem before opening it. Liked poems get a small plum heart
/// and a plum rule; only those two parts rebuild when the poem is liked.
class PoemPreviewItem extends StatelessWidget {
  final PoemEntity poem;

  const PoemPreviewItem({super.key, required this.poem});

  static const _radius = BorderRadius.all(Radius.circular(16));

  /// The first two non-empty lines.
  List<String> get _opening =>
      poem.lines.where((line) => line.trim().isNotEmpty).take(2).toList();

  @override
  Widget build(BuildContext context) {
    final opening = _opening;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        borderRadius: _radius,
        onTap: () => context.push(AppRoutes.poemDetails.fullPath, extra: poem),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                poem.title,
                style: AppTypography.poemTitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      poem.author,
                      style: AppTypography.author,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 12),
                  _LikedMark(poem: poem),
                  Text(
                    poem.linecount == 1 ? '1 line' : '${poem.linecount} lines',
                    style: AppTypography.meta,
                  ),
                ],
              ),
              if (opening.isNotEmpty) ...[
                const SizedBox(height: 16),
                _Opening(poem: poem, lines: opening),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Whether [poem] is liked, from the app-wide favorites. Rebuilds the
/// caller only when this poem's own answer changes.
bool _isLiked(BuildContext context, PoemEntity poem) => context.select(
  (FavoritePoemsFetcherCubit cubit) => cubit.state.contains(poem) ?? false,
);

/// Small filled heart before the line count; nothing when not liked.
class _LikedMark extends StatelessWidget {
  final PoemEntity poem;

  const _LikedMark({required this.poem});

  @override
  Widget build(BuildContext context) {
    if (!_isLiked(context, poem)) return const SizedBox.shrink();

    return const Padding(
      padding: EdgeInsets.only(right: 6),
      child: Icon(
        Icons.favorite,
        size: 14,
        color: AppColors.plum,
        semanticLabel: 'Favorite',
      ),
    );
  }
}

/// The quoted opening, set off by a thin rule like a margin mark: bookcloth
/// green, or plum when the poem is liked.
class _Opening extends StatelessWidget {
  final PoemEntity poem;
  final List<String> lines;

  const _Opening({required this.poem, required this.lines});

  @override
  Widget build(BuildContext context) {
    final liked = _isLiked(context, poem);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.only(left: 14),
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(
            color: liked ? AppColors.plum : AppColors.bookcloth,
            width: 2,
          ),
        ),
      ),
      // One Text per verse line so line breaks stay where the poet put them.
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final line in lines)
            Text(
              line.trim(),
              style: AppTypography.poemExcerpt,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
        ],
      ),
    );
  }
}

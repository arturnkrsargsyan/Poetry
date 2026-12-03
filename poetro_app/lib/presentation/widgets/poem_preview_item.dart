import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/presentation/router/app_routes.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';

/// A poem card: title, author, length, and the opening lines so the reader
/// can taste the poem before opening it.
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
                  Text(
                    poem.linecount == 1 ? '1 line' : '${poem.linecount} lines',
                    style: AppTypography.meta,
                  ),
                ],
              ),
              if (opening.isNotEmpty) ...[
                const SizedBox(height: 16),
                _Opening(lines: opening),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// The quoted opening, set off by a thin bookcloth rule like a margin mark.
class _Opening extends StatelessWidget {
  final List<String> lines;

  const _Opening({required this.lines});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 14),
      decoration: const BoxDecoration(
        border: Border(left: BorderSide(color: AppColors.bookcloth, width: 2)),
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

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/router/app_routes.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';

/// Poets A–Z: a letter, then that letter's poets in one card.
///
/// Every letter is its own lazy sliver, so a row is built only when it
/// scrolls into view. Building a whole letter at once is what caused the
/// hitch each time a new letter appeared.
class AuthorsList extends StatelessWidget {
  final List<String> authors;

  const AuthorsList({super.key, required this.authors});

  static const _radius = Radius.circular(16);

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        for (final (letter, names) in _groupByLetter(authors)) ...[
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            sliver: SliverToBoxAdapter(
              child: Text(letter, style: _letterStyle),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            // The card look, drawn around a lazy list.
            sliver: DecoratedSliver(
              decoration: const BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.all(_radius),
                border: Border.fromBorderSide(
                  BorderSide(color: AppColors.hairline),
                ),
              ),
              sliver: SliverList.separated(
                itemCount: names.length,
                separatorBuilder: (_, _) => const Divider(
                  height: 1,
                  indent: 18,
                  color: AppColors.hairline,
                ),
                itemBuilder: (_, index) => _AuthorRow(
                  author: names[index],
                  isFirst: index == 0,
                  isLast: index == names.length - 1,
                ),
              ),
            ),
          ),
        ],
        const SliverPadding(padding: EdgeInsets.only(bottom: 32)),
      ],
    );
  }

  static const _letterStyle = TextStyle(
    fontFamily: AppTypography.sans,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.2,
    color: AppColors.bookcloth,
  );

  /// Sorted names split into (letter, names) runs.
  static List<(String, List<String>)> _groupByLetter(List<String> authors) {
    final sorted = [...authors]
      ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    final groups = <(String, List<String>)>[];
    for (final author in sorted) {
      final letter = author.isEmpty ? '#' : author[0].toUpperCase();
      if (groups.isEmpty || groups.last.$1 != letter) {
        groups.add((letter, []));
      }
      groups.last.$2.add(author);
    }
    return groups;
  }
}

class _AuthorRow extends StatelessWidget {
  final String author;
  final bool isFirst;
  final bool isLast;

  const _AuthorRow({
    required this.author,
    required this.isFirst,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    // Rounds the press highlight to match the card's corners.
    final radius = BorderRadius.vertical(
      top: isFirst ? AuthorsList._radius : Radius.zero,
      bottom: isLast ? AuthorsList._radius : Radius.zero,
    );

    // The card is painted by the sliver, so the ink needs its own Material
    // on top of it to be visible.
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        borderRadius: radius,
        onTap: () =>
            context.push(AppRoutes.authorPoems.fullPath, extra: author),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 15, 16, 15),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  author,
                  style: const TextStyle(
                    fontFamily: AppTypography.serif,
                    fontSize: 17,
                    height: 1.3,
                    fontWeight: FontWeight.w500,
                    color: AppColors.ink,
                  ),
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

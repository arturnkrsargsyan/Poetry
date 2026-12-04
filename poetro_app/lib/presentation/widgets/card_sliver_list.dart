import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';

/// Rows inside one rounded card, with hairline dividers. Rows are built
/// lazily as they scroll in, so long lists stay smooth.
class CardSliverList extends StatelessWidget {
  static const radius = Radius.circular(16);

  final int itemCount;

  /// [corners] rounds a row's press highlight (or swipe background) to the
  /// card: the first row's top, the last row's bottom.
  final Widget Function(BuildContext context, int index, BorderRadius corners)
  itemBuilder;

  const CardSliverList({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: DecoratedSliver(
        decoration: const BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.all(radius),
          border: Border.fromBorderSide(BorderSide(color: AppColors.hairline)),
        ),
        sliver: SliverList.separated(
          itemCount: itemCount,
          separatorBuilder: (_, _) =>
              const Divider(height: 1, indent: 18, color: AppColors.hairline),
          itemBuilder: (context, index) => itemBuilder(
            context,
            index,
            BorderRadius.vertical(
              top: index == 0 ? radius : Radius.zero,
              bottom: index == itemCount - 1 ? radius : Radius.zero,
            ),
          ),
        ),
      ),
    );
  }
}

/// A small heading above a [CardSliverList], e.g. a letter or "Today".
class CardSectionLabel extends StatelessWidget {
  final String text;

  const CardSectionLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      sliver: SliverToBoxAdapter(
        child: Text(
          text,
          style: const TextStyle(
            fontFamily: AppTypography.sans,
            fontSize: 13,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
            color: AppColors.bookcloth,
          ),
        ),
      ),
    );
  }
}

/// One tappable row of a [CardSliverList]: a serif title, an optional
/// subtitle line, and a small arrow.
class CardListRow extends StatelessWidget {
  final String title;

  /// Shown under the title, e.g. "Emily Dickinson · 16 lines".
  final Widget? subtitle;
  final BorderRadius corners;
  final VoidCallback onTap;

  const CardListRow({
    super.key,
    required this.title,
    required this.corners,
    required this.onTap,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final vertical = subtitle == null ? 15.0 : 14.0;

    // The card is painted by the sliver, so the ink needs its own Material.
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        borderRadius: corners,
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.fromLTRB(18, vertical, 16, vertical),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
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
                    if (subtitle case final subtitle?) ...[
                      const SizedBox(height: 3),
                      DefaultTextStyle.merge(
                        style: AppTypography.meta,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        child: subtitle,
                      ),
                    ],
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

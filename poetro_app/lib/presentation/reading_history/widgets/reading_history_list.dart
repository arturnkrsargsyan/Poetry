import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/domain/entities/read_poem_entity.dart';
import 'package:poetro_app/presentation/reading_history/widgets/history_sections.dart';
import 'package:poetro_app/presentation/router/app_routes.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';
import 'package:poetro_app/presentation/widgets/card_sliver_list.dart';
import 'package:poetro_app/presentation/widgets/liked_mark.dart';

/// The history under Today / Yesterday / This week / Earlier headings.
/// Swipe a row left to remove it.
class ReadingHistoryList extends StatefulWidget {
  /// Newest first.
  final List<ReadPoemEntity> poems;
  final ValueChanged<ReadPoemEntity> onRemove;

  const ReadingHistoryList({
    super.key,
    required this.poems,
    required this.onRemove,
  });

  @override
  State<ReadingHistoryList> createState() => _ReadingHistoryListState();
}

class _ReadingHistoryListState extends State<ReadingHistoryList> {
  /// Swiped away, but the database hasn't sent the new list yet. A swiped
  /// row must leave the screen at once, or Flutter reports an error.
  final _removed = <String>{};

  @override
  void didUpdateWidget(ReadingHistoryList oldWidget) {
    super.didUpdateWidget(oldWidget);
    // A new list from the database already reflects the removals.
    if (!identical(oldWidget.poems, widget.poems)) _removed.clear();
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final sections = <HistorySection, List<ReadPoemEntity>>{};
    for (final entry in widget.poems) {
      if (_removed.contains(entry.poem.key)) continue;
      sections
          .putIfAbsent(HistorySection.of(entry.readAt, now), () => [])
          .add(entry);
    }

    return CustomScrollView(
      slivers: [
        for (final MapEntry(key: section, value: entries)
            in sections.entries) ...[
          CardSectionLabel(section.label),
          CardSliverList(
            itemCount: entries.length,
            itemBuilder: (context, index, corners) => _HistoryRow(
              entry: entries[index],
              section: section,
              corners: corners,
              onRemove: () {
                setState(() => _removed.add(entries[index].poem.key));
                widget.onRemove(entries[index]);
              },
            ),
          ),
        ],
        const SliverPadding(padding: EdgeInsets.only(bottom: 32)),
      ],
    );
  }
}

class _HistoryRow extends StatelessWidget {
  final ReadPoemEntity entry;
  final HistorySection section;
  final BorderRadius corners;
  final VoidCallback onRemove;

  const _HistoryRow({
    required this.entry,
    required this.section,
    required this.corners,
    required this.onRemove,
  });

  /// The time for today and yesterday, the date for older ones; in the
  /// phone's own format (12/24 hours, language).
  String _when(BuildContext context) {
    final l10n = MaterialLocalizations.of(context);
    return switch (section) {
      HistorySection.today || HistorySection.yesterday => l10n.formatTimeOfDay(
        TimeOfDay.fromDateTime(entry.readAt),
        alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
      ),
      _ => l10n.formatMediumDate(entry.readAt),
    };
  }

  @override
  Widget build(BuildContext context) {
    final poem = entry.poem;

    return Dismissible(
      key: ValueKey(poem.key),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onRemove(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: AppColors.errorTint,
          borderRadius: corners,
        ),
        child: const Text(
          'Remove',
          style: TextStyle(
            fontFamily: AppTypography.sans,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.error,
          ),
        ),
      ),
      child: CardListRow(
        title: poem.title,
        corners: corners,
        // The whole poem is stored, so it opens instantly, even offline.
        onTap: () => context.push(AppRoutes.poemDetails.fullPath, extra: poem),
        subtitle: Row(
          children: [
            LikedMark(poem: poem),
            Flexible(
              child: Text(
                '${poem.author} · ${_when(context)}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

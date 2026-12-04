import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/reading_history/clear_reading_history_performer/clear_reading_history_performer_cubit.dart';
import 'package:poetro_app/app/reading_history/reading_history_fetcher/reading_history_fetcher_cubit.dart';
import 'package:poetro_app/app/reading_history/record_read_poem_performer/record_read_poem_performer_cubit.dart';
import 'package:poetro_app/app/reading_history/remove_read_poem_performer/remove_read_poem_performer_cubit.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/domain/entities/read_poem_entity.dart';
import 'package:poetro_app/presentation/reading_history/widgets/reading_history_list.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';
import 'package:poetro_app/presentation/toast/toast.dart';
import 'package:poetro_app/presentation/toast/toast_manager.dart';
import 'package:poetro_app/presentation/widgets/feed_message.dart';
import 'package:poetro_app/presentation/widgets/skeleton_data.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Poems the user opened, newest first. Swipe one away, or clear them all.
class ReadingHistoryPage extends StatelessWidget {
  const ReadingHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<ReadingHistoryFetcherCubit>()..fetch(),
        ),
        BlocProvider(create: (_) => getIt<RemoveReadPoemPerformerCubit>()),
        BlocProvider(create: (_) => getIt<ClearReadingHistoryPerformerCubit>()),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<
            RemoveReadPoemPerformerCubit,
            RemoveReadPoemPerformerState
          >(
            listener: (_, state) => state.mapOrNull(
              success: (s) => toasts.info(
                'Removed from Recently read',
                id: 'history_${s.removed.poem.key}',
                duration: const Duration(seconds: 5),
                action: ToastAction(
                  label: 'Undo',
                  onPressed: () => _putBack(s.removed),
                ),
              ),
              failure: (f) => toasts.error(f.message),
            ),
          ),
          BlocListener<
            ClearReadingHistoryPerformerCubit,
            ClearReadingHistoryPerformerState
          >(
            listener: (_, state) => state.mapOrNull(
              success: (_) => toasts.success('Recently read cleared'),
              failure: (f) => toasts.error(f.message),
            ),
          ),
        ],
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Recently read'),
            actions: const [_ClearAction(), SizedBox(width: 8)],
          ),
          body:
              BlocBuilder<
                ReadingHistoryFetcherCubit,
                ReadingHistoryFetcherState
              >(
                builder: (context, state) => state.maybeMap(
                  failure: (f) => FeedMessage(
                    title: "Couldn't load your history",
                    body: f.message,
                  ),
                  orElse: () {
                    final poems = state.mapOrNull(loaded: (s) => s.poems);
                    if (poems != null && poems.isEmpty) {
                      return const FeedMessage(
                        title: 'Nothing read yet',
                        body: 'Poems you open will show up here.',
                      );
                    }
                    return Skeletonizer(
                      enabled: poems == null,
                      child: ReadingHistoryList(
                        poems: poems ?? SkeletonData.readPoems,
                        onRemove: context
                            .read<RemoveReadPoemPerformerCubit>()
                            .perform,
                      ),
                    );
                  },
                ),
              ),
        ),
      ),
    );
  }

  /// Undo: puts the poem back where it was. A short-lived performer, as the
  /// toast can outlive this page; the list picks it up by itself.
  static Future<void> _putBack(ReadPoemEntity entry) async {
    final record = getIt<RecordReadPoemPerformerCubit>();
    await record.perform(entry.poem, readAt: entry.readAt);
    record.state.mapOrNull(failure: (f) => toasts.error(f.message));
    await record.close();
  }
}

/// "Clear" in the app bar, shown only when there is something to clear.
/// Asks first: clearing can't be undone.
class _ClearAction extends StatelessWidget {
  const _ClearAction();

  Future<void> _confirm(BuildContext context, int count) async {
    final clear = context.read<ClearReadingHistoryPerformerCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Recently read?'),
        content: Text(
          count == 1
              ? 'The poem will be removed from your history.'
              : 'All $count poems will be removed from your history.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
    if (confirmed ?? false) await clear.perform();
  }

  @override
  Widget build(BuildContext context) {
    final count = context.select(
      (ReadingHistoryFetcherCubit cubit) =>
          cubit.state.mapOrNull(loaded: (s) => s.poems.length) ?? 0,
    );
    if (count == 0) return const SizedBox.shrink();

    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _confirm(context, count),
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          child: Text(
            'Clear',
            style: TextStyle(
              fontFamily: AppTypography.sans,
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.bookcloth,
            ),
          ),
        ),
      ),
    );
  }
}

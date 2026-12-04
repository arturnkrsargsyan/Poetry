import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/favorite_poems/favorite_poems_fetcher/favorite_poems_fetcher_cubit.dart';
import 'package:poetro_app/app/favorite_poems/toggle_favorite_poem_performer/toggle_favorite_poem_performer_cubit.dart';
import 'package:poetro_app/app/poem_details/single_poem_fetcher/single_poem_fetcher_cubit.dart';
import 'package:poetro_app/app/reading_history/record_read_poem_performer/record_read_poem_performer_cubit.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/entities/poem_summary_entity.dart';
import 'package:poetro_app/presentation/poem_details/widgets/favorite_button.dart';
import 'package:poetro_app/presentation/poem_details/widgets/poem_line_item.dart';
import 'package:poetro_app/presentation/router/app_routes.dart';
import 'package:poetro_app/presentation/toast/toast.dart';
import 'package:poetro_app/presentation/toast/toast_manager.dart';

/// Shows [poem]; or loads the poem [summary] points to; or, with neither,
/// a random poem.
class PoemDetailsPage extends StatelessWidget {
  final PoemEntity? poem;
  final PoemSummaryEntity? summary;

  const PoemDetailsPage({super.key, this.poem, this.summary});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<SinglePoemFetcherCubit>()..fetch(poem: poem, summary: summary),
      child: BlocBuilder<SinglePoemFetcherCubit, SinglePoemFetcherState>(
        builder: (context, state) => state.maybeMap(
          loaded: (state) => _PoemView(poem: state.poem),
          failure: (state) => Scaffold(
            appBar: AppBar(),
            body: Center(child: Text(state.message)),
          ),
          // The title is known up front when opened from a search result.
          orElse: () => Scaffold(
            appBar: AppBar(
              title: summary == null ? null : Text(summary!.title),
            ),
            body: const Center(child: CircularProgressIndicator()),
          ),
        ),
      ),
    );
  }
}

class _PoemView extends StatelessWidget {
  final PoemEntity poem;

  const _PoemView({required this.poem});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Opening a poem counts as reading it: it goes to the top of the
        // history right away (not lazy, nothing reads this cubit).
        BlocProvider(
          lazy: false,
          create: (_) => getIt<RecordReadPoemPerformerCubit>()..perform(poem),
        ),
        // The toggle is scoped to the loaded poem.
        BlocProvider(create: (_) => getIt<ToggleFavoritePoemPerformerCubit>()),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: Text(poem.title),
          actions: [_FavoriteAction(poem: poem)],
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SelectionArea(
            child: Column(
              children: [
                TextButton(
                  child: Text(poem.author),
                  onPressed: () => context.push(
                    AppRoutes.authorPoems.fullPath,
                    extra: poem.author,
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: poem.lines.length,
                    itemBuilder: (context, index) =>
                        PoemLineItem(line: poem.lines[index]),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The heart: shows the stored status, switches the moment it's tapped, and
/// confirms with one toast per poem.
class _FavoriteAction extends StatelessWidget {
  final PoemEntity poem;

  const _FavoriteAction({required this.poem});

  @override
  Widget build(BuildContext context) {
    // One id per poem: repeated taps update the same toast.
    final toastId = 'favorite_${poem.key}';

    return BlocConsumer<
      ToggleFavoritePoemPerformerCubit,
      ToggleFavoritePoemPerformerState
    >(
      listener: (context, toggle) => toggle.mapOrNull(
        // Undo already answered the tap; no second toast.
        success: (s) => s.isUndo
            ? null
            : s.isFavorite
            ? toasts.success('Added to favorites', id: toastId)
            : toasts.success(
                'Removed from favorites',
                id: toastId,
                duration: const Duration(seconds: 5),
                action: ToastAction(
                  label: 'Undo',
                  // Read now: the page may be closed by the time Undo is tapped.
                  onPressed: _undoRemove(
                    context.read<ToggleFavoritePoemPerformerCubit>(),
                  ),
                ),
              ),
        failure: (f) => toasts.error(f.message, id: toastId),
      ),
      builder: (context, toggle) {
        // The app-wide favorites, loaded at launch, so this is known at once.
        final stored = context.select(
          (FavoritePoemsFetcherCubit cubit) => cubit.state.contains(poem),
        );
        // While saving and after, the toggle knows the newest status.
        final toggled = toggle.mapOrNull(
          inProgress: (s) => s.isFavorite,
          // Undo already answered the tap; no second toast.
          success: (s) => s.isUndo ? null : s.isFavorite,
        );
        final isFavorite = toggled ?? stored;

        return FavoriteButton(
          isFavorite: isFavorite ?? false,
          onPressed: isFavorite == null
              ? null
              : () => context.read<ToggleFavoritePoemPerformerCubit>().perform(
                  poem,
                  isFavorite: isFavorite,
                ),
        );
      },
    );
  }

  /// Puts the poem back, without a new toast. On this page the heart's own
  /// toggle does it, so the heart fills again; if the page was left, a
  /// short-lived toggle does it and the favorites list picks the poem up.
  VoidCallback _undoRemove(ToggleFavoritePoemPerformerCubit pageToggle) =>
      () async {
        if (!pageToggle.isClosed) {
          await pageToggle.perform(poem, isFavorite: false, isUndo: true);
          return;
        }

        final toggle = getIt<ToggleFavoritePoemPerformerCubit>();
        await toggle.perform(poem, isFavorite: false);
        toggle.state.mapOrNull(failure: (f) => toasts.error(f.message));
        await toggle.close();
      };
}

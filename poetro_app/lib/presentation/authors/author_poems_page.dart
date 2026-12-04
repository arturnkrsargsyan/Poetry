import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/authors/author_poems_fetcher/author_poems_fetcher_cubit.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';
import 'package:poetro_app/presentation/widgets/feed_message.dart';
import 'package:poetro_app/presentation/widgets/poem_preview_item.dart';
import 'package:poetro_app/presentation/widgets/skeleton_data.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Every poem by [author], as cards. Poems arrive whole, so opening one is
/// instant.
class AuthorPoemsPage extends StatelessWidget {
  final String author;

  const AuthorPoemsPage({super.key, required this.author});

  static const _padding = EdgeInsets.fromLTRB(16, 4, 16, 32);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AuthorPoemsFetcherCubit>()..fetch(author),
      child: Scaffold(
        appBar: AppBar(title: Text(author)),
        body: BlocBuilder<AuthorPoemsFetcherCubit, AuthorPoemsFetcherState>(
          builder: (context, state) => state.maybeMap(
            failure: (_) => FeedMessage(
              title: "Couldn't load poems",
              body: 'Check your internet connection and try again.',
              actionLabel: 'Try again',
              onAction: () =>
                  context.read<AuthorPoemsFetcherCubit>().fetch(author),
            ),
            orElse: () {
              final loaded = state.mapOrNull(loaded: (s) => s.poems);
              return Skeletonizer(
                enabled: loaded == null,
                child: _PoemList(poems: loaded ?? SkeletonData.poems),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _PoemList extends StatelessWidget {
  final List<PoemEntity> poems;

  const _PoemList({required this.poems});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: AuthorPoemsPage._padding,
      // The count sits above the first card.
      itemCount: poems.length + 1,
      separatorBuilder: (_, index) => SizedBox(height: index == 0 ? 4 : 12),
      itemBuilder: (_, index) {
        if (index == 0) {
          final count = poems.length;
          return Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
            child: Text(
              count == 1 ? '1 poem' : '$count poems',
              style: AppTypography.meta,
            ),
          );
        }
        final poem = poems[index - 1];
        return PoemPreviewItem(key: ValueKey(poem.key), poem: poem);
      },
    );
  }
}

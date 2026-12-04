import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/favorite_poems/favorite_poems_fetcher/favorite_poems_fetcher_cubit.dart';
import 'package:poetro_app/presentation/widgets/poem_preview_item.dart';
import 'package:poetro_app/presentation/widgets/skeleton_data.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// The user's favorites. Reads the app-wide [FavoritePoemsFetcherCubit], so
/// it opens with the list ready and drops a poem as soon as it's unliked.
class FavoritePoemsPage extends StatelessWidget {
  const FavoritePoemsPage({super.key});

  static const _padding = EdgeInsets.fromLTRB(16, 8, 16, 32);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorite Poems')),
      body: BlocBuilder<FavoritePoemsFetcherCubit, FavoritePoemsFetcherState>(
        builder: (context, state) => state.maybeMap(
          failure: (state) => Center(child: Text(state.message)),
          orElse: () {
            final poems = state.mapOrNull(loaded: (s) => s.poems);
            if (poems != null && poems.isEmpty) {
              return const Center(child: Text('No favorite poems yet'));
            }
            return Skeletonizer(
              enabled: poems == null,
              child: ListView.separated(
                padding: _padding,
                itemCount: (poems ?? SkeletonData.poems).length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final poem = (poems ?? SkeletonData.poems)[index];
                  return PoemPreviewItem(key: ValueKey(poem.key), poem: poem);
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

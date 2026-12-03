import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/favorite_poems/favorite_poems_fetcher/favorite_poems_fetcher_cubit.dart';
import 'package:poetro_app/presentation/widgets/poem_preview_item.dart';
import 'package:poetro_app/presentation/widgets/poem_preview_skeleton.dart';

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
          loaded: (state) => state.poems.isEmpty
              ? const Center(child: Text('No favorite poems yet'))
              : ListView.separated(
                  padding: _padding,
                  itemCount: state.poems.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final poem = state.poems[index];
                    return PoemPreviewItem(
                      key: ValueKey(poem.title),
                      poem: poem,
                    );
                  },
                ),
          failure: (state) => Center(child: Text(state.message)),
          orElse: () => ListView.separated(
            padding: _padding,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 4,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (_, _) => const PoemPreviewSkeleton(),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/favorite_poems/favorite_poems_fetcher/favorite_poems_fetcher_cubit.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/widgets/poem_preview_item.dart';

class FavoritePoemsPage extends StatelessWidget {
  const FavoritePoemsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<FavoritePoemsFetcherCubit>()..fetch(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Favorite Poems')),
        body: BlocBuilder<FavoritePoemsFetcherCubit, FavoritePoemsFetcherState>(
          builder: (context, state) => state.maybeMap(
            loaded: (state) => state.poems.isEmpty
                ? const Center(child: Text('No favorite poems yet'))
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                    itemCount: state.poems.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) =>
                        PoemPreviewItem(poem: state.poems[index]),
                  ),
            failure: (state) => Center(child: Text(state.message)),
            orElse: () => const Center(child: CircularProgressIndicator()),
          ),
        ),
      ),
    );
  }
}

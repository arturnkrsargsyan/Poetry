import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/saved_poems/saved_poems_fetcher_cubit.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/widgets/poem_preview_item.dart';

class SavedPoemsPage extends StatelessWidget {
  const SavedPoemsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SavedPoemsFetcherCubit>()..fetch(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Saved Poems')),
        body: BlocBuilder<SavedPoemsFetcherCubit, SavedPoemsFetcherState>(
          builder: (context, state) => state.maybeMap(
            loaded: (state) => state.poems.isEmpty
                ? const Center(child: Text('No saved poems yet'))
                : ListView.builder(
                    itemCount: state.poems.length,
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

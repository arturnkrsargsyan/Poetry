import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/saved_poems/saved_poems_bloc.dart';
import 'package:poetro_app/presentation/widgets/poem_preview_item.dart';

class SavedPoemsPage extends StatefulWidget {
  const SavedPoemsPage({super.key});

  @override
  State<SavedPoemsPage> createState() => _SavedPoemsPageState();
}

class _SavedPoemsPageState extends State<SavedPoemsPage> {
  @override
  void initState() {
    super.initState();
    context.read<SavedPoemsBloc>().add(const SavedPoemsEvent.loadPoems());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved Poems')),
      body: BlocBuilder<SavedPoemsBloc, SavedPoemsState>(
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
    );
  }
}

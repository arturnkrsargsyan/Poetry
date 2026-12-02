import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/poem_details/poem_details_bloc.dart';
import 'package:poetro_app/app/saved_poems/saved_poems_bloc.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/domain/entities/poetry_entity.dart';
import 'package:poetro_app/presentation/poem_details/widgets/poem_line_item.dart';

/// Shows [poem], or a random poem when [poem] is null.
class PoemDetailsPage extends StatelessWidget {
  final PoetryEntity? poem;

  const PoemDetailsPage({super.key, this.poem});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<PoemDetailsBloc>()..add(PoemDetailsEvent.opened(poem)),
      child: BlocListener<SavedPoemsBloc, SavedPoemsState>(
        listener: (context, state) {
          final message = state.mapOrNull(
            saved: (_) => 'Poem saved',
            failure: (failure) => failure.message,
          );
          if (message != null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(message)));
          }
        },
        child: BlocBuilder<PoemDetailsBloc, PoemDetailsState>(
          builder: (context, state) => state.maybeMap(
            loaded: (state) => _PoemView(poem: state.poem),
            failure: (state) => Scaffold(
              appBar: AppBar(),
              body: Center(child: Text(state.message)),
            ),
            orElse: () => const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
          ),
        ),
      ),
    );
  }
}

class _PoemView extends StatelessWidget {
  final PoetryEntity poem;

  const _PoemView({required this.poem});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(poem.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () => context.read<SavedPoemsBloc>().add(
              SavedPoemsEvent.savePoem(poem),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SelectionArea(
          child: Column(
            children: [
              TextButton(child: Text(poem.author), onPressed: () {}),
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
    );
  }
}

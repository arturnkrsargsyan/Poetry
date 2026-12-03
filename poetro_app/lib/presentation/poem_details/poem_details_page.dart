import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/poem_details/poem_fetcher_cubit.dart';
import 'package:poetro_app/app/saved_poems/save_poem_performer_cubit.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/domain/entities/poetry_entity.dart';
import 'package:poetro_app/presentation/poem_details/widgets/poem_line_item.dart';

/// Shows [poem], or a random poem when [poem] is null.
class PoemDetailsPage extends StatelessWidget {
  final PoetryEntity? poem;

  const PoemDetailsPage({super.key, this.poem});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<PoemFetcherCubit>()..fetch(poem)),
        BlocProvider(create: (_) => getIt<SavePoemPerformerCubit>()),
      ],
      child: BlocListener<SavePoemPerformerCubit, SavePoemPerformerState>(
        listener: (context, state) {
          final message = state.mapOrNull(
            success: (_) => 'Poem saved',
            failure: (failure) => failure.message,
          );
          if (message != null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(message)));
          }
        },
        child: BlocBuilder<PoemFetcherCubit, PoemFetcherState>(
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
            onPressed: () =>
                context.read<SavePoemPerformerCubit>().perform(poem),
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

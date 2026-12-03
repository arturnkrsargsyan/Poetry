import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/poem_details/single_poem_fetcher/single_poem_fetcher_cubit.dart';
import 'package:poetro_app/app/favorite_poems/add_favorite_poem_performer/add_favorite_poem_performer_cubit.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/presentation/poem_details/widgets/poem_line_item.dart';

/// Shows [poem], or a random poem when [poem] is null.
class PoemDetailsPage extends StatelessWidget {
  final PoemEntity? poem;

  const PoemDetailsPage({super.key, this.poem});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<SinglePoemFetcherCubit>()..fetch(poem),
        ),
        BlocProvider(create: (_) => getIt<AddFavoritePoemPerformerCubit>()),
      ],
      child:
          BlocListener<
            AddFavoritePoemPerformerCubit,
            AddFavoritePoemPerformerState
          >(
            listener: (context, state) {
              final message = state.mapOrNull(
                success: (_) => 'Added to favorites',
                failure: (failure) => failure.message,
              );
              if (message != null) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(SnackBar(content: Text(message)));
              }
            },
            child: BlocBuilder<SinglePoemFetcherCubit, SinglePoemFetcherState>(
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
  final PoemEntity poem;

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
                context.read<AddFavoritePoemPerformerCubit>().perform(poem),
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

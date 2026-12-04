import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/search/poem_search_fetcher/poem_search_fetcher_cubit.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/search/widgets/search_field.dart';
import 'package:poetro_app/presentation/search/widgets/search_results.dart';
import 'package:poetro_app/presentation/widgets/choice_pills.dart';
import 'package:poetro_app/presentation/widgets/feed_message.dart';
import 'package:poetro_app/presentation/widgets/skeleton_data.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Search poems by title, or by a line the reader remembers.
class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PoemSearchFetcherCubit>(),
      child: const _SearchView(),
    );
  }
}

class _SearchView extends StatefulWidget {
  const _SearchView();

  @override
  State<_SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<_SearchView> {
  final _controller = TextEditingController();
  var _mode = PoemSearchMode.titles;

  PoemSearchFetcherCubit get _cubit => context.read<PoemSearchFetcherCubit>();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onModeChanged(PoemSearchMode mode) {
    setState(() => _mode = mode);
    _cubit.changeMode(mode);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.only(right: 16),
          child: SearchField(
            controller: _controller,
            hint: _mode == PoemSearchMode.titles
                ? 'Search titles'
                : 'Search lines',
            onChanged: (query) => _cubit.fetch(query),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: ChoicePills(
              options: const [
                (PoemSearchMode.titles, 'Titles'),
                (PoemSearchMode.lines, 'Lines'),
              ],
              selected: _mode,
              onChanged: _onModeChanged,
            ),
          ),
          Expanded(
            child: BlocBuilder<PoemSearchFetcherCubit, PoemSearchFetcherState>(
              builder: (context, state) => state.map(
                initial: (_) => _hint(),
                loading: (_) => const Skeletonizer(
                  child: SearchResults(results: SkeletonData.summaries),
                ),
                loaded: (state) => state.results.isEmpty
                    ? const FeedMessage(
                        title: 'No poems found',
                        body: 'Try fewer or different words.',
                      )
                    : SearchResults(
                        results: state.results,
                        isCapped: state.isCapped,
                      ),
                failure: (_) => FeedMessage(
                  title: "Couldn't search",
                  body: 'Check your internet connection and try again.',
                  actionLabel: 'Try again',
                  onAction: () => _cubit.retry(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Before a search: what to type, or that it's still too short.
  Widget _hint() {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final typed = _controller.text.trim();
        if (typed.isNotEmpty) {
          return const FeedMessage(
            title: 'Keep typing',
            body:
                'Type at least ${PoemSearchFetcherCubit.minLength} letters '
                'to search.',
          );
        }
        return _mode == PoemSearchMode.titles
            ? const FeedMessage(
                title: 'Find a poem by its title',
                body: 'Any part of the title works, e.g. "raven".',
              )
            : const FeedMessage(
                title: 'Find a poem by a line',
                body: 'Type words you remember, e.g. "fly buzz".',
              );
      },
    );
  }
}

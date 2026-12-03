import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/home/random_poems_fetcher/random_poems_fetcher_cubit.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/presentation/widgets/poem_preview_item.dart';

/// Endless list of random poems, loaded page by page through [RandomPoemsFetcherCubit].
class RandomPoemsList extends StatefulWidget {
  const RandomPoemsList({super.key});

  @override
  State<RandomPoemsList> createState() => _RandomPoemsListState();
}

class _RandomPoemsListState extends State<RandomPoemsList> {
  static const _firstPageSize = 10;
  static const _pageSize = 5;

  late final PagingController<int, PoemEntity> _pagingController =
      PagingController<int, PoemEntity>(
        getNextPageKey: (state) {
          if (state.lastPageIsEmpty) return null;
          return state.keys.isEmpty ? _firstPageSize : _pageSize;
        },
        fetchPage: _fetchPage,
      );

  /// Fetches [count] poems through [RandomPoemsFetcherCubit].
  Future<List<PoemEntity>> _fetchPage(int count) async {
    final cubit = context.read<RandomPoemsFetcherCubit>();

    await cubit.fetch(count);

    return cubit.state.maybeMap(
      loaded: (state) => state.poems,
      failure: (state) => throw Exception(state.message),
      orElse: () => const [],
    );
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PagingListener<int, PoemEntity>(
      controller: _pagingController,
      builder: (context, state, fetchNextPage) =>
          PagedListView<int, PoemEntity>(
            state: state,
            fetchNextPage: fetchNextPage,
            builderDelegate: PagedChildBuilderDelegate<PoemEntity>(
              itemBuilder: (context, poem, index) =>
                  PoemPreviewItem(poem: poem),
            ),
          ),
    );
  }
}

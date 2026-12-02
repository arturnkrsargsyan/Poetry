import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/home/home_bloc.dart';
import 'package:poetro_app/domain/entities/poetry_entity.dart';
import 'package:poetro_app/presentation/widgets/poem_preview_item.dart';

/// Endless list of random poems, loaded page by page through [HomeBloc].
class RandomPoemsList extends StatefulWidget {
  const RandomPoemsList({super.key});

  @override
  State<RandomPoemsList> createState() => _RandomPoemsListState();
}

class _RandomPoemsListState extends State<RandomPoemsList> {
  static const _firstPageSize = 10;
  static const _pageSize = 5;

  late final PagingController<int, PoetryEntity> _pagingController =
      PagingController<int, PoetryEntity>(
        getNextPageKey: (state) {
          if (state.lastPageIsEmpty) return null;
          return state.keys.isEmpty ? _firstPageSize : _pageSize;
        },
        fetchPage: _fetchPage,
      );

  /// Asks [HomeBloc] for [count] poems and waits for the result.
  Future<List<PoetryEntity>> _fetchPage(int count) async {
    final bloc = context.read<HomeBloc>();

    // Subscribe before dispatching so the resulting state is not missed.
    final result = bloc.stream.firstWhere(
      (state) => state.maybeMap(
        loaded: (_) => true,
        failure: (_) => true,
        orElse: () => false,
      ),
    );

    bloc.add(HomeEvent.fetchRandomPoems(count));

    return (await result).maybeMap(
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
    return PagingListener<int, PoetryEntity>(
      controller: _pagingController,
      builder: (context, state, fetchNextPage) =>
          PagedListView<int, PoetryEntity>(
            state: state,
            fetchNextPage: fetchNextPage,
            builderDelegate: PagedChildBuilderDelegate<PoetryEntity>(
              itemBuilder: (context, poem, index) =>
                  PoemPreviewItem(poem: poem),
            ),
          ),
    );
  }
}

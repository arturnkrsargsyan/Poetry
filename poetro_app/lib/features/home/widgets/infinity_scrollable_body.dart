import 'dart:developer';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:poetro_app/features/poetry/presentation/bloc/poetry_bloc/poetry_bloc.dart';
import 'package:poetro_app/features/poetry/presentation/models/poetry_model.dart';
import 'package:poetro_app/features/poetry/presentation/widgets/poetry_previw_item.dart';

class HomeScreenBody extends StatefulWidget {
  const HomeScreenBody({super.key});

  @override
  State<HomeScreenBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeScreenBody> {
  late final PagingController<int, PoetryModel> _pagingController;

  @override
  void initState() {
    super.initState();
    _pagingController = PagingController<int, PoetryModel>(
      // First page loads 10 poems (key 2), every next page loads 5 (key 1).
      getNextPageKey: (state) {
        if (state.lastPageIsEmpty) return null;
        return state.keys.isEmpty ? 2 : 1;
      },
      fetchPage: _fetchPage,
    );
  }

  Future<List<PoetryModel>> _fetchPage(int pageKey) async {
    final bloc = context.read<PoetryBloc>();

    // Subscribe before dispatching so the resulting state is not missed.
    final result = bloc.stream.firstWhere(
      (state) => state.maybeMap(
        fetched: (_) => true,
        failure: (_) => true,
        orElse: () => false,
      ),
    );

    // INFO MAX 3162, number bigger that this will always return 3162 items
    bloc.add(PoetryEvent.fetchRandomSequencePoems(pageKey * 5));

    final state = await result;
    return state.maybeMap(
      fetched: (fetchedState) => fetchedState.poetryList,
      failure: (failure) {
        log(failure.message, name: 'HomeBody');
        throw Exception(failure.message);
      },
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
    return PagingListener<int, PoetryModel>(
      controller: _pagingController,
      builder: (context, state, fetchNextPage) =>
          PagedListView<int, PoetryModel>(
            state: state,
            fetchNextPage: fetchNextPage,
            builderDelegate: PagedChildBuilderDelegate<PoetryModel>(
              itemBuilder: (context, item, index) {
                return PoetryPreviwItem(poetryDTO: item);
              },
            ),
          ),
    );
  }
}

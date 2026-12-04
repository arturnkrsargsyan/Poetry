import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/entities/poem_summary_entity.dart';
import 'package:poetro_app/domain/repositories/poem_repository.dart';

part 'single_poem_fetcher_cubit.freezed.dart';
part 'single_poem_fetcher_state.dart';

/// Fetches the one poem shown on the poem details screen.
@injectable
class SinglePoemFetcherCubit extends Cubit<SinglePoemFetcherState> {
  final IPoemRepository _repository;

  SinglePoemFetcherCubit(this._repository)
    : super(const SinglePoemFetcherState.initial());

  /// Uses [poem] when given; otherwise loads the poem [summary] points to
  /// (e.g. a search result); with neither, fetches a random one.
  Future<void> fetch({PoemEntity? poem, PoemSummaryEntity? summary}) async {
    if (poem != null) {
      emit(SinglePoemFetcherState.loaded(poem));
      return;
    }

    emit(const SinglePoemFetcherState.loading());

    final result = summary == null
        ? await _repository.getRandomOne()
        : await _repository.getExact(
            title: summary.title,
            author: summary.author,
          );

    emit(
      result.fold(
        (error) => SinglePoemFetcherState.failure(error.message),
        SinglePoemFetcherState.loaded,
      ),
    );
  }
}

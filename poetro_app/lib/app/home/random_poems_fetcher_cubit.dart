import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/entities/poetry_entity.dart';
import 'package:poetro_app/domain/repositories/poetry_repository.dart';

part 'random_poems_fetcher_cubit.freezed.dart';
part 'random_poems_fetcher_state.dart';

/// Fetches pages of random poems for the home feed.
@injectable
class RandomPoemsFetcherCubit extends Cubit<RandomPoemsFetcherState> {
  final IPoetryRepository _repository;

  RandomPoemsFetcherCubit(this._repository)
    : super(const RandomPoemsFetcherState.initial());

  /// The API returns at most 3162 poems, whatever [count] is.
  Future<void> fetch(int count) async {
    emit(const RandomPoemsFetcherState.loading());

    final result = await _repository.getRandomSequencePoems(count);

    emit(
      result.fold(
        (error) => RandomPoemsFetcherState.failure(error.message),
        RandomPoemsFetcherState.loaded,
      ),
    );
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/repositories/poem_repository.dart';

part 'random_poems_fetcher_cubit.freezed.dart';
part 'random_poems_fetcher_state.dart';

/// Fetches pages of random poems for the home feed.
@injectable
class RandomPoemsFetcherCubit extends Cubit<RandomPoemsFetcherState> {
  final IPoemRepository _repository;

  RandomPoemsFetcherCubit(this._repository)
    : super(const RandomPoemsFetcherState.initial());

  Future<void> fetch(int count) async {
    emit(const RandomPoemsFetcherState.loading());

    final result = await _repository.getRandom(count);

    emit(
      result.fold(
        (error) => RandomPoemsFetcherState.failure(error.message),
        RandomPoemsFetcherState.loaded,
      ),
    );
  }
}

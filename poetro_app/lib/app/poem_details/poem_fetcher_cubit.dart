import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/entities/poetry_entity.dart';
import 'package:poetro_app/domain/repositories/poetry_repository.dart';

part 'poem_fetcher_cubit.freezed.dart';
part 'poem_fetcher_state.dart';

/// Fetches the poem shown on the details screen.
@injectable
class PoemFetcherCubit extends Cubit<PoemFetcherState> {
  final IPoetryRepository _repository;

  PoemFetcherCubit(this._repository) : super(const PoemFetcherState.initial());

  /// Uses [poem] when given, otherwise fetches a random one.
  Future<void> fetch([PoetryEntity? poem]) async {
    if (poem != null) {
      emit(PoemFetcherState.loaded(poem));
      return;
    }

    emit(const PoemFetcherState.loading());

    final result = await _repository.getRandomPoem();

    emit(
      result.fold(
        (error) => PoemFetcherState.failure(error.message),
        PoemFetcherState.loaded,
      ),
    );
  }
}

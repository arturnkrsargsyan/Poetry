import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/entities/poetry_entity.dart';
import 'package:poetro_app/domain/repositories/poetry_repository.dart';

part 'poem_details_bloc.freezed.dart';
part 'poem_details_event.dart';
part 'poem_details_state.dart';

/// Shows a given poem, or fetches a random one when none is given.
@injectable
class PoemDetailsBloc extends Bloc<PoemDetailsEvent, PoemDetailsState> {
  final IPoetryRepository _repository;

  PoemDetailsBloc(this._repository) : super(const PoemDetailsState.initial()) {
    on<_Opened>(_onOpened);
    on<_FetchRandomPoem>(_onFetchRandomPoem);
  }

  void _onOpened(_Opened event, Emitter<PoemDetailsState> emit) {
    final poem = event.poem;
    if (poem != null) {
      emit(PoemDetailsState.loaded(poem));
    } else {
      add(const PoemDetailsEvent.fetchRandomPoem());
    }
  }

  Future<void> _onFetchRandomPoem(
    _FetchRandomPoem event,
    Emitter<PoemDetailsState> emit,
  ) async {
    emit(const PoemDetailsState.loading());

    final result = await _repository.getRandomPoem();

    emit(
      result.fold(
        (error) => PoemDetailsState.failure(error.message),
        PoemDetailsState.loaded,
      ),
    );
  }
}

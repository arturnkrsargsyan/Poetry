import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/entities/poetry_entity.dart';
import 'package:poetro_app/domain/repositories/poetry_repository.dart';

part 'home_bloc.freezed.dart';
part 'home_event.dart';
part 'home_state.dart';

/// Loads pages of random poems for the home feed.
@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final IPoetryRepository _repository;

  HomeBloc(this._repository) : super(const HomeState.initial()) {
    on<_FetchRandomPoems>(_onFetchRandomPoems);
  }

  Future<void> _onFetchRandomPoems(
    _FetchRandomPoems event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeState.loading());

    final result = await _repository.getRandomSequencePoems(event.count);

    emit(
      result.fold(
        (error) => HomeState.failure(error.message),
        HomeState.loaded,
      ),
    );
  }
}

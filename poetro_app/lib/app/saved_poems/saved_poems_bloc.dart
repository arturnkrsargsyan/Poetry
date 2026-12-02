import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' show Some;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/entities/poetry_entity.dart';
import 'package:poetro_app/domain/repositories/poetry_repository.dart';

part 'saved_poems_bloc.freezed.dart';
part 'saved_poems_event.dart';
part 'saved_poems_state.dart';

/// Poems saved on the device. Provided app-wide.
@injectable
class SavedPoemsBloc extends Bloc<SavedPoemsEvent, SavedPoemsState> {
  final IPoetryRepository _repository;

  SavedPoemsBloc(this._repository) : super(const SavedPoemsState.initial()) {
    on<_LoadPoems>(_onLoadPoems);
    on<_SavePoem>(_onSavePoem);
    on<_DeletePoem>(_onDeletePoem);
  }

  Future<void> _onLoadPoems(
    _LoadPoems event,
    Emitter<SavedPoemsState> emit,
  ) async {
    emit(const SavedPoemsState.loading());
    await _emitSavedPoems(emit);
  }

  Future<void> _onSavePoem(
    _SavePoem event,
    Emitter<SavedPoemsState> emit,
  ) async {
    final error = (await _repository.savePoetry(event.poem)).getLeft();

    if (error case Some(value: final e)) {
      emit(SavedPoemsState.failure(e.message));
      return;
    }

    emit(SavedPoemsState.saved(event.poem));
    await _emitSavedPoems(emit);
  }

  Future<void> _onDeletePoem(
    _DeletePoem event,
    Emitter<SavedPoemsState> emit,
  ) async {
    final error = (await _repository.deletePoetry(event.title)).getLeft();

    if (error case Some(value: final e)) {
      emit(SavedPoemsState.failure(e.message));
      return;
    }

    await _emitSavedPoems(emit);
  }

  Future<void> _emitSavedPoems(Emitter<SavedPoemsState> emit) async {
    final result = await _repository.getSavedPoems();

    emit(
      result.fold(
        (error) => SavedPoemsState.failure(error.message),
        SavedPoemsState.loaded,
      ),
    );
  }
}

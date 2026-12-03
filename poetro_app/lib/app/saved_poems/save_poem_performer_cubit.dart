import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/entities/poetry_entity.dart';
import 'package:poetro_app/domain/repositories/poetry_repository.dart';

part 'save_poem_performer_cubit.freezed.dart';
part 'save_poem_performer_state.dart';

/// Saves a poem to the device.
@injectable
class SavePoemPerformerCubit extends Cubit<SavePoemPerformerState> {
  final IPoetryRepository _repository;

  SavePoemPerformerCubit(this._repository)
    : super(const SavePoemPerformerState.initial());

  Future<void> perform(PoetryEntity poem) async {
    emit(const SavePoemPerformerState.inProgress());

    final result = await _repository.savePoetry(poem);

    emit(
      result.fold(
        (error) => SavePoemPerformerState.failure(error.message),
        (_) => const SavePoemPerformerState.success(),
      ),
    );
  }
}

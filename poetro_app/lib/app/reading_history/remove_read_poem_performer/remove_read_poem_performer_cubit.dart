import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/entities/read_poem_entity.dart';
import 'package:poetro_app/domain/repositories/reading_history_repository.dart';

part 'remove_read_poem_performer_cubit.freezed.dart';
part 'remove_read_poem_performer_state.dart';

/// Removes one poem from the reading history.
@injectable
class RemoveReadPoemPerformerCubit extends Cubit<RemoveReadPoemPerformerState> {
  final IReadingHistoryRepository _repository;

  RemoveReadPoemPerformerCubit(this._repository)
    : super(const RemoveReadPoemPerformerState.initial());

  Future<void> perform(ReadPoemEntity entry) async {
    emit(const RemoveReadPoemPerformerState.inProgress());

    final result = await _repository.remove(entry.poem);

    emit(
      result.fold(
        (error) => RemoveReadPoemPerformerState.failure(error.message),
        (_) => RemoveReadPoemPerformerState.success(entry),
      ),
    );
  }
}

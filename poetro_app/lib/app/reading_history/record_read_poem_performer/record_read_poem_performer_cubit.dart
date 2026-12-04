import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/repositories/reading_history_repository.dart';

part 'record_read_poem_performer_cubit.freezed.dart';
part 'record_read_poem_performer_state.dart';

/// Puts a poem at the top of the reading history.
@injectable
class RecordReadPoemPerformerCubit extends Cubit<RecordReadPoemPerformerState> {
  final IReadingHistoryRepository _repository;

  RecordReadPoemPerformerCubit(this._repository)
    : super(const RecordReadPoemPerformerState.initial());

  /// [readAt] defaults to now; pass the old time to put back a poem that
  /// was removed (undo).
  Future<void> perform(PoemEntity poem, {DateTime? readAt}) async {
    emit(const RecordReadPoemPerformerState.inProgress());

    final result = await _repository.record(poem, readAt: readAt);

    emit(
      result.fold(
        (error) => RecordReadPoemPerformerState.failure(error.message),
        (_) => const RecordReadPoemPerformerState.success(),
      ),
    );
  }
}

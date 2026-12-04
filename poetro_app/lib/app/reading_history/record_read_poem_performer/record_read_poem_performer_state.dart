part of 'record_read_poem_performer_cubit.dart';

@freezed
sealed class RecordReadPoemPerformerState with _$RecordReadPoemPerformerState {
  const factory RecordReadPoemPerformerState.initial() = _Initial;
  const factory RecordReadPoemPerformerState.inProgress() = _InProgress;
  const factory RecordReadPoemPerformerState.success() = _Success;
  const factory RecordReadPoemPerformerState.failure(String message) = _Failure;
}

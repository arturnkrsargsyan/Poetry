part of 'clear_reading_history_performer_cubit.dart';

@freezed
sealed class ClearReadingHistoryPerformerState
    with _$ClearReadingHistoryPerformerState {
  const factory ClearReadingHistoryPerformerState.initial() = _Initial;
  const factory ClearReadingHistoryPerformerState.inProgress() = _InProgress;
  const factory ClearReadingHistoryPerformerState.success() = _Success;
  const factory ClearReadingHistoryPerformerState.failure(String message) =
      _Failure;
}

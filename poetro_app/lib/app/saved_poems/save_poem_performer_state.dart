part of 'save_poem_performer_cubit.dart';

@freezed
sealed class SavePoemPerformerState with _$SavePoemPerformerState {
  const factory SavePoemPerformerState.initial() = _Initial;
  const factory SavePoemPerformerState.inProgress() = _InProgress;
  const factory SavePoemPerformerState.success() = _Success;
  const factory SavePoemPerformerState.failure(String message) = _Failure;
}

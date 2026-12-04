part of 'remove_read_poem_performer_cubit.dart';

@freezed
sealed class RemoveReadPoemPerformerState with _$RemoveReadPoemPerformerState {
  const factory RemoveReadPoemPerformerState.initial() = _Initial;
  const factory RemoveReadPoemPerformerState.inProgress() = _InProgress;

  /// [removed] is what was removed, so it can be put back (undo).
  const factory RemoveReadPoemPerformerState.success(ReadPoemEntity removed) =
      _Success;
  const factory RemoveReadPoemPerformerState.failure(String message) = _Failure;
}

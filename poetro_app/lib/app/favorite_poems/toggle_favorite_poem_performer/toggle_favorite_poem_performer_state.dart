part of 'toggle_favorite_poem_performer_cubit.dart';

@freezed
sealed class ToggleFavoritePoemPerformerState
    with _$ToggleFavoritePoemPerformerState {
  const factory ToggleFavoritePoemPerformerState.initial() = _Initial;

  /// [isFavorite] is the status being saved, so the UI can show it at once.
  const factory ToggleFavoritePoemPerformerState.inProgress({
    required bool isFavorite,
  }) = _InProgress;

  /// [isFavorite] is the poem's status after the toggle. [isUndo] marks a
  /// toggle that reverted the previous one.
  const factory ToggleFavoritePoemPerformerState.success({
    required bool isFavorite,
    @Default(false) bool isUndo,
  }) = _Success;
  const factory ToggleFavoritePoemPerformerState.failure(String message) =
      _Failure;
}

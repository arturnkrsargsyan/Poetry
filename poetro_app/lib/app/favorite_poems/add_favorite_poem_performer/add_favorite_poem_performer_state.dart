part of 'add_favorite_poem_performer_cubit.dart';

@freezed
sealed class AddFavoritePoemPerformerState
    with _$AddFavoritePoemPerformerState {
  const factory AddFavoritePoemPerformerState.initial() = _Initial;
  const factory AddFavoritePoemPerformerState.inProgress() = _InProgress;
  const factory AddFavoritePoemPerformerState.success() = _Success;
  const factory AddFavoritePoemPerformerState.failure(String message) =
      _Failure;
}

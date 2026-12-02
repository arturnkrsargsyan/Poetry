part of 'saved_poems_bloc.dart';

@freezed
sealed class SavedPoemsState with _$SavedPoemsState {
  const factory SavedPoemsState.initial() = _Initial;
  const factory SavedPoemsState.loading() = _Loading;
  const factory SavedPoemsState.loaded(List<PoetryEntity> poems) = _Loaded;

  /// Emitted once right after [poem] is saved, before the list reloads.
  const factory SavedPoemsState.saved(PoetryEntity poem) = _Saved;
  const factory SavedPoemsState.failure(String message) = _Failure;
}

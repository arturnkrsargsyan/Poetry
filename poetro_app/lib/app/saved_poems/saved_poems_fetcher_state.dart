part of 'saved_poems_fetcher_cubit.dart';

@freezed
sealed class SavedPoemsFetcherState with _$SavedPoemsFetcherState {
  const factory SavedPoemsFetcherState.initial() = _Initial;
  const factory SavedPoemsFetcherState.loading() = _Loading;
  const factory SavedPoemsFetcherState.loaded(List<PoetryEntity> poems) =
      _Loaded;
  const factory SavedPoemsFetcherState.failure(String message) = _Failure;
}

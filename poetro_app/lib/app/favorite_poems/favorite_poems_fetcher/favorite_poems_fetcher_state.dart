part of 'favorite_poems_fetcher_cubit.dart';

@freezed
sealed class FavoritePoemsFetcherState with _$FavoritePoemsFetcherState {
  const factory FavoritePoemsFetcherState.initial() = _Initial;
  const factory FavoritePoemsFetcherState.loading() = _Loading;
  const factory FavoritePoemsFetcherState.loaded(List<PoemEntity> poems) =
      _Loaded;
  const factory FavoritePoemsFetcherState.failure(String message) = _Failure;
}

extension FavoritePoemsFetcherStateX on FavoritePoemsFetcherState {
  /// Whether the poem titled [title] is a favorite; null until loaded.
  bool? contains(String title) =>
      mapOrNull(loaded: (s) => s.poems.any((poem) => poem.title == title));
}

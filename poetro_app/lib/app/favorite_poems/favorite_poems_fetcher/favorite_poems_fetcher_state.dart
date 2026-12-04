part of 'favorite_poems_fetcher_cubit.dart';

@freezed
sealed class FavoritePoemsFetcherState with _$FavoritePoemsFetcherState {
  const factory FavoritePoemsFetcherState.initial() = _Initial;
  const factory FavoritePoemsFetcherState.loading() = _Loading;

  /// [keys] holds each poem's [PoemEntity.key], for instant lookups.
  const factory FavoritePoemsFetcherState.loaded({
    required List<PoemEntity> poems,
    required Set<String> keys,
  }) = _Loaded;
  const factory FavoritePoemsFetcherState.failure(String message) = _Failure;
}

extension FavoritePoemsFetcherStateX on FavoritePoemsFetcherState {
  /// Whether [poem] is a favorite; null until loaded.
  bool? contains(PoemEntity poem) =>
      mapOrNull(loaded: (s) => s.keys.contains(poem.key));
}

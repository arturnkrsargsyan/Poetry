part of 'favorite_poems_fetcher_cubit.dart';

@freezed
sealed class FavoritePoemsFetcherState with _$FavoritePoemsFetcherState {
  const factory FavoritePoemsFetcherState.initial() = _Initial;
  const factory FavoritePoemsFetcherState.loading() = _Loading;
  const factory FavoritePoemsFetcherState.loaded(List<PoemEntity> poems) =
      _Loaded;
  const factory FavoritePoemsFetcherState.failure(String message) = _Failure;
}

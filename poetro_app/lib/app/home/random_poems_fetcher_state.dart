part of 'random_poems_fetcher_cubit.dart';

@freezed
sealed class RandomPoemsFetcherState with _$RandomPoemsFetcherState {
  const factory RandomPoemsFetcherState.initial() = _Initial;
  const factory RandomPoemsFetcherState.loading() = _Loading;
  const factory RandomPoemsFetcherState.loaded(List<PoetryEntity> poems) =
      _Loaded;
  const factory RandomPoemsFetcherState.failure(String message) = _Failure;
}

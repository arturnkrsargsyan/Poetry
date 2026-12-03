part of 'single_poem_fetcher_cubit.dart';

@freezed
sealed class SinglePoemFetcherState with _$SinglePoemFetcherState {
  const factory SinglePoemFetcherState.initial() = _Initial;
  const factory SinglePoemFetcherState.loading() = _Loading;
  const factory SinglePoemFetcherState.loaded(PoemEntity poem) = _Loaded;
  const factory SinglePoemFetcherState.failure(String message) = _Failure;
}

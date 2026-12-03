part of 'poem_fetcher_cubit.dart';

@freezed
sealed class PoemFetcherState with _$PoemFetcherState {
  const factory PoemFetcherState.initial() = _Initial;
  const factory PoemFetcherState.loading() = _Loading;
  const factory PoemFetcherState.loaded(PoetryEntity poem) = _Loaded;
  const factory PoemFetcherState.failure(String message) = _Failure;
}

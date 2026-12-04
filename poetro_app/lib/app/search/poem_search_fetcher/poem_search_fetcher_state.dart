part of 'poem_search_fetcher_cubit.dart';

@freezed
sealed class PoemSearchFetcherState with _$PoemSearchFetcherState {
  /// Nothing to search yet: the query is empty or too short.
  const factory PoemSearchFetcherState.initial() = _Initial;
  const factory PoemSearchFetcherState.loading() = _Loading;

  /// [isCapped] is true when there may be more matches than shown.
  const factory PoemSearchFetcherState.loaded({
    required List<PoemSummaryEntity> results,
    required bool isCapped,
  }) = _Loaded;
  const factory PoemSearchFetcherState.failure(String message) = _Failure;
}

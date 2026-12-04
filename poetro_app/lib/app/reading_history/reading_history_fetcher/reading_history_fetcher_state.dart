part of 'reading_history_fetcher_cubit.dart';

@freezed
sealed class ReadingHistoryFetcherState with _$ReadingHistoryFetcherState {
  const factory ReadingHistoryFetcherState.initial() = _Initial;
  const factory ReadingHistoryFetcherState.loading() = _Loading;

  /// Newest first.
  const factory ReadingHistoryFetcherState.loaded(List<ReadPoemEntity> poems) =
      _Loaded;
  const factory ReadingHistoryFetcherState.failure(String message) = _Failure;
}

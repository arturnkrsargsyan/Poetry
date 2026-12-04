part of 'authors_fetcher_cubit.dart';

@freezed
sealed class AuthorsFetcherState with _$AuthorsFetcherState {
  const factory AuthorsFetcherState.initial() = _Initial;
  const factory AuthorsFetcherState.loading() = _Loading;
  const factory AuthorsFetcherState.loaded(List<String> authors) = _Loaded;
  const factory AuthorsFetcherState.failure(String message) = _Failure;
}

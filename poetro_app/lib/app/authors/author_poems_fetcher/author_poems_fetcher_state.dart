part of 'author_poems_fetcher_cubit.dart';

@freezed
sealed class AuthorPoemsFetcherState with _$AuthorPoemsFetcherState {
  const factory AuthorPoemsFetcherState.initial() = _Initial;
  const factory AuthorPoemsFetcherState.loading() = _Loading;
  const factory AuthorPoemsFetcherState.loaded(List<PoemEntity> poems) =
      _Loaded;
  const factory AuthorPoemsFetcherState.failure(String message) = _Failure;
}

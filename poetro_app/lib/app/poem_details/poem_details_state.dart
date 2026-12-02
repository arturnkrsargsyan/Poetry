part of 'poem_details_bloc.dart';

@freezed
sealed class PoemDetailsState with _$PoemDetailsState {
  const factory PoemDetailsState.initial() = _Initial;
  const factory PoemDetailsState.loading() = _Loading;
  const factory PoemDetailsState.loaded(PoetryEntity poem) = _Loaded;
  const factory PoemDetailsState.failure(String message) = _Failure;
}

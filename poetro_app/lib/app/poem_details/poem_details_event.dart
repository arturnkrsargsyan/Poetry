part of 'poem_details_bloc.dart';

@freezed
sealed class PoemDetailsEvent with _$PoemDetailsEvent {
  /// Opens the screen with [poem], or with a random poem when it is null.
  const factory PoemDetailsEvent.opened(PoetryEntity? poem) = _Opened;
  const factory PoemDetailsEvent.fetchRandomPoem() = _FetchRandomPoem;
}

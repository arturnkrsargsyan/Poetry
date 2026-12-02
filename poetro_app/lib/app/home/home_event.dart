part of 'home_bloc.dart';

@freezed
sealed class HomeEvent with _$HomeEvent {
  /// The API returns at most 3162 poems, whatever [count] is.
  const factory HomeEvent.fetchRandomPoems(int count) = _FetchRandomPoems;
}

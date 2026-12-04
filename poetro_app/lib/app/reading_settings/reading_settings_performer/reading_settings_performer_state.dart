part of 'reading_settings_performer_bloc.dart';

@freezed
sealed class ReadingSettingsPerformerState
    with _$ReadingSettingsPerformerState {
  const factory ReadingSettingsPerformerState.initial() = _Initial;
  const factory ReadingSettingsPerformerState.inProgress() = _InProgress;
  const factory ReadingSettingsPerformerState.success() = _Success;
  const factory ReadingSettingsPerformerState.failure(String message) =
      _Failure;
}

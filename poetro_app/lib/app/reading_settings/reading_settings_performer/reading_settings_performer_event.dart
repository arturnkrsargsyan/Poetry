part of 'reading_settings_performer_bloc.dart';

@freezed
sealed class ReadingSettingsPerformerEvent
    with _$ReadingSettingsPerformerEvent {
  /// The size slider moved; 1.0 is 100%.
  const factory ReadingSettingsPerformerEvent.textScaleChanged(
    double textScale,
  ) = _TextScaleChanged;

  const factory ReadingSettingsPerformerEvent.lineSpacingChanged(
    LineSpacing lineSpacing,
  ) = _LineSpacingChanged;

  const factory ReadingSettingsPerformerEvent.fontChanged(PoemFont font) =
      _FontChanged;

  /// Back to [ReadingSettingsEntity.defaults].
  const factory ReadingSettingsPerformerEvent.reset() = _Reset;
}

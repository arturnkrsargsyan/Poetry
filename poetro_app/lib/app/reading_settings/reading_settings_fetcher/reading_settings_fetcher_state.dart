part of 'reading_settings_fetcher_cubit.dart';

@freezed
sealed class ReadingSettingsFetcherState with _$ReadingSettingsFetcherState {
  const factory ReadingSettingsFetcherState.initial() = _Initial;
  const factory ReadingSettingsFetcherState.loading() = _Loading;
  const factory ReadingSettingsFetcherState.loaded(
    ReadingSettingsEntity settings,
  ) = _Loaded;
  const factory ReadingSettingsFetcherState.failure(String message) = _Failure;
}

extension ReadingSettingsFetcherStateX on ReadingSettingsFetcherState {
  /// The stored settings, or the defaults until (or unless) they load.
  ReadingSettingsEntity get settings =>
      mapOrNull(loaded: (s) => s.settings) ?? ReadingSettingsEntity.defaults;
}

import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/data/repositories/guard.dart';
import 'package:poetro_app/domain/core/api_response.dart';
import 'package:poetro_app/domain/entities/reading_settings_entity.dart';
import 'package:poetro_app/domain/repositories/reading_settings_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Reading settings in shared preferences: three small values.
@Singleton(as: IReadingSettingsRepository)
class ReadingSettingsRepositoryImpl implements IReadingSettingsRepository {
  static const _textScaleKey = 'reading.textScale';
  static const _lineSpacingKey = 'reading.lineSpacing';
  static const _fontKey = 'reading.font';

  final SharedPreferencesAsync _prefs;

  /// Tells watchers about each save.
  final _saved = StreamController<ReadingSettingsEntity>.broadcast();

  ReadingSettingsRepositoryImpl(this._prefs);

  @override
  Stream<ApiResponse<ReadingSettingsEntity>> watch() async* {
    yield await guard('ReadingSettingsRepository.watch', _load);
    yield* _saved.stream.map(right);
  }

  @override
  Future<ApiResponse<Unit>> save(ReadingSettingsEntity settings) =>
      guard('ReadingSettingsRepository.save', () async {
        await Future.wait([
          _prefs.setDouble(_textScaleKey, settings.textScale),
          _prefs.setString(_lineSpacingKey, settings.lineSpacing.name),
          _prefs.setString(_fontKey, settings.font.name),
        ]);
        _saved.add(settings);
        return unit;
      });

  /// Missing or unknown values fall back to the defaults.
  Future<ReadingSettingsEntity> _load() async {
    const defaults = ReadingSettingsEntity.defaults;
    final textScale = await _prefs.getDouble(_textScaleKey);
    final lineSpacing = await _prefs.getString(_lineSpacingKey);
    final font = await _prefs.getString(_fontKey);

    return ReadingSettingsEntity(
      textScale: (textScale ?? defaults.textScale).clamp(
        ReadingSettingsEntity.minTextScale,
        ReadingSettingsEntity.maxTextScale,
      ),
      lineSpacing:
          LineSpacing.values.asNameMap()[lineSpacing] ?? defaults.lineSpacing,
      font: PoemFont.values.asNameMap()[font] ?? defaults.font,
    );
  }
}

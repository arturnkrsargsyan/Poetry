import 'package:fpdart/fpdart.dart';
import 'package:poetro_app/domain/core/api_response.dart';
import 'package:poetro_app/domain/entities/reading_settings_entity.dart';

/// The reader's text settings, stored on the device.
abstract interface class IReadingSettingsRepository {
  /// The settings now, then again after every save.
  Stream<ApiResponse<ReadingSettingsEntity>> watch();

  Future<ApiResponse<Unit>> save(ReadingSettingsEntity settings);
}

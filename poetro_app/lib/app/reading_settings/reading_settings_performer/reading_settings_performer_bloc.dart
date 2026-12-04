import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' show Unit, left;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/core/api_response.dart';
import 'package:poetro_app/domain/entities/reading_settings_entity.dart';
import 'package:poetro_app/domain/repositories/reading_settings_repository.dart';

part 'reading_settings_performer_bloc.freezed.dart';
part 'reading_settings_performer_event.dart';
part 'reading_settings_performer_state.dart';

/// Changes and saves the reader's text settings, one control at a time.
///
/// Events run strictly in order: each reads the stored settings, changes
/// its one field and saves, so quick changes can't overwrite each other.
@injectable
class ReadingSettingsPerformerBloc
    extends Bloc<ReadingSettingsPerformerEvent, ReadingSettingsPerformerState> {
  final IReadingSettingsRepository _repository;

  ReadingSettingsPerformerBloc(this._repository)
    : super(const ReadingSettingsPerformerState.initial()) {
    on<ReadingSettingsPerformerEvent>(
      (event, emit) => _perform(event, emit),
      // One after another, never in parallel.
      transformer: (events, mapper) => events.asyncExpand(mapper),
    );
  }

  Future<void> _perform(
    ReadingSettingsPerformerEvent event,
    Emitter<ReadingSettingsPerformerState> emit,
  ) async {
    emit(const ReadingSettingsPerformerState.inProgress());

    final current = await _repository.watch().first;
    final result = await current.fold<Future<ApiResponse<Unit>>>(
      (error) async => left(error),
      (settings) => _repository.save(_apply(event, settings)),
    );

    emit(
      result.fold(
        (error) => ReadingSettingsPerformerState.failure(error.message),
        (_) => const ReadingSettingsPerformerState.success(),
      ),
    );
  }

  static ReadingSettingsEntity _apply(
    ReadingSettingsPerformerEvent event,
    ReadingSettingsEntity settings,
  ) => event.map(
    // Whole percents only, within the allowed range.
    textScaleChanged: (e) => settings.copyWith(
      textScale: ((e.textScale * 100).round() / 100).clamp(
        ReadingSettingsEntity.minTextScale,
        ReadingSettingsEntity.maxTextScale,
      ),
    ),
    lineSpacingChanged: (e) => settings.copyWith(lineSpacing: e.lineSpacing),
    fontChanged: (e) => settings.copyWith(font: e.font),
    reset: (_) => ReadingSettingsEntity.defaults,
  );
}

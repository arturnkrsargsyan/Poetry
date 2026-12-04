import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/entities/reading_settings_entity.dart';
import 'package:poetro_app/domain/repositories/reading_settings_repository.dart';

part 'reading_settings_fetcher_cubit.freezed.dart';
part 'reading_settings_fetcher_state.dart';

/// The reader's text settings, kept live: every change shows at once on
/// the poem behind the settings sheet.
///
/// Provided once for the whole app and started at launch, so a poem never
/// opens in the wrong size and then jumps.
@injectable
class ReadingSettingsFetcherCubit extends Cubit<ReadingSettingsFetcherState> {
  final IReadingSettingsRepository _repository;
  StreamSubscription<void>? _subscription;

  ReadingSettingsFetcherCubit(this._repository)
    : super(const ReadingSettingsFetcherState.initial());

  /// Starts (or restarts) following the stored settings.
  Future<void> fetch() async {
    await _subscription?.cancel();
    emit(const ReadingSettingsFetcherState.loading());

    _subscription = _repository.watch().listen(
      (result) => emit(
        result.fold(
          (error) => ReadingSettingsFetcherState.failure(error.message),
          ReadingSettingsFetcherState.loaded,
        ),
      ),
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}

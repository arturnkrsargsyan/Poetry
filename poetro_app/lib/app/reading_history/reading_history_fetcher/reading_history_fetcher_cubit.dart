import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/entities/read_poem_entity.dart';
import 'package:poetro_app/domain/repositories/reading_history_repository.dart';

part 'reading_history_fetcher_cubit.freezed.dart';
part 'reading_history_fetcher_state.dart';

/// The reading history, kept live: removing or reopening a poem shows up
/// right away.
@injectable
class ReadingHistoryFetcherCubit extends Cubit<ReadingHistoryFetcherState> {
  final IReadingHistoryRepository _repository;
  StreamSubscription<void>? _subscription;

  ReadingHistoryFetcherCubit(this._repository)
    : super(const ReadingHistoryFetcherState.initial());

  /// Starts (or restarts) following the stored history.
  Future<void> fetch() async {
    await _subscription?.cancel();
    emit(const ReadingHistoryFetcherState.loading());

    _subscription = _repository.watchAll().listen(
      (result) => emit(
        result.fold(
          (error) => ReadingHistoryFetcherState.failure(error.message),
          ReadingHistoryFetcherState.loaded,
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

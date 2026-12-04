import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/repositories/reading_history_repository.dart';

part 'clear_reading_history_performer_cubit.freezed.dart';
part 'clear_reading_history_performer_state.dart';

/// Empties the reading history.
@injectable
class ClearReadingHistoryPerformerCubit
    extends Cubit<ClearReadingHistoryPerformerState> {
  final IReadingHistoryRepository _repository;

  ClearReadingHistoryPerformerCubit(this._repository)
    : super(const ClearReadingHistoryPerformerState.initial());

  Future<void> perform() async {
    emit(const ClearReadingHistoryPerformerState.inProgress());

    final result = await _repository.clear();

    emit(
      result.fold(
        (error) => ClearReadingHistoryPerformerState.failure(error.message),
        (_) => const ClearReadingHistoryPerformerState.success(),
      ),
    );
  }
}

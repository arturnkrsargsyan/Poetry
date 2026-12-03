import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/repositories/favorite_poem_repository.dart';

part 'toggle_favorite_poem_performer_cubit.freezed.dart';
part 'toggle_favorite_poem_performer_state.dart';

/// Adds a poem to favorites, or removes it if it is already there.
@injectable
class ToggleFavoritePoemPerformerCubit
    extends Cubit<ToggleFavoritePoemPerformerState> {
  final IFavoritePoemRepository _repository;

  ToggleFavoritePoemPerformerCubit(this._repository)
    : super(const ToggleFavoritePoemPerformerState.initial());

  /// [isFavorite] is the poem's current status. Taps while a toggle is
  /// still saving are ignored, so fast repeated taps can't stack up.
  /// [isUndo] marks a toggle that reverts the previous one.
  Future<void> perform(
    PoemEntity poem, {
    required bool isFavorite,
    bool isUndo = false,
  }) async {
    if (state is _InProgress) return;
    emit(ToggleFavoritePoemPerformerState.inProgress(isFavorite: !isFavorite));

    final result = isFavorite
        ? await _repository.remove(poem.title)
        : await _repository.add(poem);

    emit(
      result.fold(
        (error) => ToggleFavoritePoemPerformerState.failure(error.message),
        (_) => ToggleFavoritePoemPerformerState.success(
          isFavorite: !isFavorite,
          isUndo: isUndo,
        ),
      ),
    );
  }
}

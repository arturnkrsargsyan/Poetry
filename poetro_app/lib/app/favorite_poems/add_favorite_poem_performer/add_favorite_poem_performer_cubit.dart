import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/repositories/favorite_poem_repository.dart';

part 'add_favorite_poem_performer_cubit.freezed.dart';
part 'add_favorite_poem_performer_state.dart';

/// Adds a poem to the user's favorites.
@injectable
class AddFavoritePoemPerformerCubit
    extends Cubit<AddFavoritePoemPerformerState> {
  final IFavoritePoemRepository _repository;

  AddFavoritePoemPerformerCubit(this._repository)
    : super(const AddFavoritePoemPerformerState.initial());

  Future<void> perform(PoemEntity poem) async {
    emit(const AddFavoritePoemPerformerState.inProgress());

    final result = await _repository.add(poem);

    emit(
      result.fold(
        (error) => AddFavoritePoemPerformerState.failure(error.message),
        (_) => const AddFavoritePoemPerformerState.success(),
      ),
    );
  }
}

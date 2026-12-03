import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/repositories/favorite_poem_repository.dart';

part 'favorite_poems_fetcher_cubit.freezed.dart';
part 'favorite_poems_fetcher_state.dart';

/// Fetches the user's favorite poems from the device.
@injectable
class FavoritePoemsFetcherCubit extends Cubit<FavoritePoemsFetcherState> {
  final IFavoritePoemRepository _repository;

  FavoritePoemsFetcherCubit(this._repository)
    : super(const FavoritePoemsFetcherState.initial());

  Future<void> fetch() async {
    emit(const FavoritePoemsFetcherState.loading());

    final result = await _repository.getAll();

    emit(
      result.fold(
        (error) => FavoritePoemsFetcherState.failure(error.message),
        FavoritePoemsFetcherState.loaded,
      ),
    );
  }
}

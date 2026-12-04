import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/repositories/favorite_poem_repository.dart';

part 'favorite_poems_fetcher_cubit.freezed.dart';
part 'favorite_poems_fetcher_state.dart';

/// The user's favorite poems, kept live: every add or remove anywhere in the
/// app shows up here right away.
///
/// Provided once for the whole app and started at launch, so screens never
/// wait for it.
@injectable
class FavoritePoemsFetcherCubit extends Cubit<FavoritePoemsFetcherState> {
  final IFavoritePoemRepository _repository;
  StreamSubscription<void>? _subscription;

  FavoritePoemsFetcherCubit(this._repository)
    : super(const FavoritePoemsFetcherState.initial());

  /// Starts (or restarts) following the stored favorites.
  Future<void> fetch() async {
    await _subscription?.cancel();
    emit(const FavoritePoemsFetcherState.loading());

    _subscription = _repository.watchAll().listen(
      (result) => emit(
        result.fold(
          (error) => FavoritePoemsFetcherState.failure(error.message),
          (poems) => FavoritePoemsFetcherState.loaded(
            poems: poems,
            keys: {for (final poem in poems) poem.key},
          ),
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

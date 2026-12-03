import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/entities/poetry_entity.dart';
import 'package:poetro_app/domain/repositories/poetry_repository.dart';

part 'saved_poems_fetcher_cubit.freezed.dart';
part 'saved_poems_fetcher_state.dart';

/// Fetches the poems saved on the device.
@injectable
class SavedPoemsFetcherCubit extends Cubit<SavedPoemsFetcherState> {
  final IPoetryRepository _repository;

  SavedPoemsFetcherCubit(this._repository)
    : super(const SavedPoemsFetcherState.initial());

  Future<void> fetch() async {
    emit(const SavedPoemsFetcherState.loading());

    final result = await _repository.getSavedPoems();

    emit(
      result.fold(
        (error) => SavedPoemsFetcherState.failure(error.message),
        SavedPoemsFetcherState.loaded,
      ),
    );
  }
}

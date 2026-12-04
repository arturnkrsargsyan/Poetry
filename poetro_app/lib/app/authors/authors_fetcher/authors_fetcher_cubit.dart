import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/repositories/poem_repository.dart';

part 'authors_fetcher_cubit.freezed.dart';
part 'authors_fetcher_state.dart';

/// Fetches every poet in the library.
@injectable
class AuthorsFetcherCubit extends Cubit<AuthorsFetcherState> {
  final IPoemRepository _repository;

  AuthorsFetcherCubit(this._repository)
    : super(const AuthorsFetcherState.initial());

  Future<void> fetch() async {
    emit(const AuthorsFetcherState.loading());

    final result = await _repository.getAuthors();

    emit(
      result.fold(
        (error) => AuthorsFetcherState.failure(error.message),
        AuthorsFetcherState.loaded,
      ),
    );
  }
}

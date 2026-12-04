import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/repositories/poem_repository.dart';

part 'author_poems_fetcher_cubit.freezed.dart';
part 'author_poems_fetcher_state.dart';

/// Fetches every poem by one poet.
@injectable
class AuthorPoemsFetcherCubit extends Cubit<AuthorPoemsFetcherState> {
  final IPoemRepository _repository;

  AuthorPoemsFetcherCubit(this._repository)
    : super(const AuthorPoemsFetcherState.initial());

  Future<void> fetch(String author) async {
    emit(const AuthorPoemsFetcherState.loading());

    final result = await _repository.getByAuthor(author);

    emit(
      result.fold(
        (error) => AuthorPoemsFetcherState.failure(error.message),
        AuthorPoemsFetcherState.loaded,
      ),
    );
  }
}

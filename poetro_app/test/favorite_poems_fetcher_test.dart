import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:poetro_app/app/favorite_poems/favorite_poems_fetcher/favorite_poems_fetcher_cubit.dart';
import 'package:poetro_app/domain/core/api_response.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/repositories/favorite_poem_repository.dart';

/// Favorites whose stream the test pushes to, like the database would.
class _FakeRepository implements IFavoritePoemRepository {
  final favorites = StreamController<ApiResponse<List<PoemEntity>>>();

  @override
  Stream<ApiResponse<List<PoemEntity>>> watchAll() => favorites.stream;

  @override
  Future<ApiResponse<Unit>> add(PoemEntity poem) async => right(unit);

  @override
  Future<ApiResponse<Unit>> remove(PoemEntity poem) async => right(unit);

  @override
  Future<ApiResponse<Unit>> update(PoemEntity poem) async => right(unit);
}

void main() {
  const poem = PoemEntity(
    title: 'Ozymandias',
    author: 'Percy Bysshe Shelley',
    lines: [],
    linecount: 14,
  );

  test('follows every change to the stored favorites', () async {
    final repo = _FakeRepository();
    final cubit = FavoritePoemsFetcherCubit(repo);

    await cubit.fetch();
    expect(cubit.state.contains(poem), isNull);

    repo.favorites.add(right(const [poem]));
    await pumpEventQueue();
    expect(cubit.state.contains(poem), isTrue);

    // Unliked somewhere else: the list updates without fetching again.
    repo.favorites.add(right(const []));
    await pumpEventQueue();
    expect(cubit.state.contains(poem), isFalse);

    await cubit.close();
  });

  test('a poem is matched by title and author, not title alone', () async {
    final repo = _FakeRepository();
    final cubit = FavoritePoemsFetcherCubit(repo);
    const sameTitle = PoemEntity(
      title: 'Ozymandias',
      author: 'Horace Smith',
      lines: [],
      linecount: 14,
    );

    await cubit.fetch();
    repo.favorites.add(right(const [poem]));
    await pumpEventQueue();

    expect(cubit.state.contains(poem), isTrue);
    expect(cubit.state.contains(sameTitle), isFalse);
    await cubit.close();
  });
}

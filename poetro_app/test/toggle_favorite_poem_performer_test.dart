import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:poetro_app/app/favorite_poems/toggle_favorite_poem_performer/toggle_favorite_poem_performer_cubit.dart';
import 'package:poetro_app/domain/core/api_response.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/repositories/favorite_poem_repository.dart';

/// In-memory favorites; [gate] lets a test hold a save "in flight".
class _FakeRepository implements IFavoritePoemRepository {
  final titles = <String>{};
  int adds = 0;
  int removes = 0;
  Completer<void>? gate;

  @override
  Future<ApiResponse<Unit>> add(PoemEntity poem) async {
    await gate?.future;
    adds++;
    titles.add(poem.title);
    return right(unit);
  }

  @override
  Future<ApiResponse<Unit>> remove(PoemEntity poem) async {
    await gate?.future;
    removes++;
    titles.remove(poem.title);
    return right(unit);
  }

  @override
  Stream<ApiResponse<List<PoemEntity>>> watchAll() => const Stream.empty();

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

  test('adds when not a favorite, removes when it is', () async {
    final repo = _FakeRepository();
    final cubit = ToggleFavoritePoemPerformerCubit(repo);

    await cubit.perform(poem, isFavorite: false);
    expect(repo.titles, contains(poem.title));
    expect(
      cubit.state,
      const ToggleFavoritePoemPerformerState.success(isFavorite: true),
    );

    await cubit.perform(poem, isFavorite: true);
    expect(repo.titles, isEmpty);
    expect(
      cubit.state,
      const ToggleFavoritePoemPerformerState.success(isFavorite: false),
    );
    await cubit.close();
  });

  test('shows the new status while saving', () async {
    final repo = _FakeRepository()..gate = Completer();
    final cubit = ToggleFavoritePoemPerformerCubit(repo);

    final saving = cubit.perform(poem, isFavorite: false);
    expect(
      cubit.state,
      const ToggleFavoritePoemPerformerState.inProgress(isFavorite: true),
    );

    repo.gate!.complete();
    await saving;
    await cubit.close();
  });

  test('taps while a save is in flight are ignored', () async {
    final repo = _FakeRepository()..gate = Completer();
    final cubit = ToggleFavoritePoemPerformerCubit(repo);

    final first = cubit.perform(poem, isFavorite: false);
    final second = cubit.perform(poem, isFavorite: false);
    final third = cubit.perform(poem, isFavorite: false);

    repo.gate!.complete();
    await Future.wait([first, second, third]);

    expect(repo.adds, 1);
    await cubit.close();
  });

  test('an undo is marked so the UI can stay quiet', () async {
    final cubit = ToggleFavoritePoemPerformerCubit(_FakeRepository());

    await cubit.perform(poem, isFavorite: false, isUndo: true);
    expect(
      cubit.state,
      const ToggleFavoritePoemPerformerState.success(
        isFavorite: true,
        isUndo: true,
      ),
    );
    await cubit.close();
  });
}

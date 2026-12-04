import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:poetro_app/app/search/poem_search_fetcher/poem_search_fetcher_cubit.dart';
import 'package:poetro_app/data/remote/api_client.dart';
import 'package:poetro_app/data/remote/api_endpoints.dart';
import 'package:poetro_app/data/repositories/poem_repository_impl.dart';
import 'package:poetro_app/domain/core/api_response.dart';
import 'package:poetro_app/domain/entities/poem_summary_entity.dart';
import 'package:poetro_app/domain/repositories/poem_repository.dart';

/// Records searches; [gates] lets a test hold a reply back.
class _FakeRepository implements IPoemRepository {
  final searches = <String>[];
  final gates = <String, Completer<void>>{};
  int resultCount = 1;

  Future<ApiResponse<List<PoemSummaryEntity>>> _search(String tag) async {
    searches.add(tag);
    await gates[tag]?.future;
    return right([
      for (var i = 0; i < resultCount; i++)
        PoemSummaryEntity(title: '$tag $i', author: 'Poet', linecount: 4),
    ]);
  }

  @override
  Future<ApiResponse<List<PoemSummaryEntity>>> searchTitles(
    String query, {
    required int limit,
  }) => _search('titles:$query');

  @override
  Future<ApiResponse<List<PoemSummaryEntity>>> searchLines(
    String query, {
    required int limit,
  }) => _search('lines:$query');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeApi implements ApiClient {
  final Object? reply;

  _FakeApi(this.reply);

  @override
  Future<dynamic> get(String path, {Map<String, dynamic>? query}) async =>
      reply;
}

Future<void> _afterDebounce() =>
    Future<void>.delayed(PoemSearchFetcherCubit.debounce * 1.5);

List<String>? _titles(PoemSearchFetcherState state) =>
    state.mapOrNull(loaded: (s) => [for (final r in s.results) r.title]);

void main() {
  test('fast typing sends one search, for the last text', () async {
    final repo = _FakeRepository();
    final cubit = PoemSearchFetcherCubit(repo);

    for (final text in ['r', 'ra', 'rav', 'rave', 'raven']) {
      cubit.fetch(text);
    }
    await _afterDebounce();

    expect(repo.searches, ['titles:raven']);
    expect(_titles(cubit.state), ['titles:raven 0']);
    await cubit.close();
  });

  test('too short a query searches nothing', () async {
    final repo = _FakeRepository();
    final cubit = PoemSearchFetcherCubit(repo)..fetch('ra');
    await _afterDebounce();

    expect(repo.searches, isEmpty);
    expect(cubit.state, const PoemSearchFetcherState.initial());
    await cubit.close();
  });

  test('a late reply to an older search is ignored', () async {
    final repo = _FakeRepository()..gates['titles:raven'] = Completer();
    final cubit = PoemSearchFetcherCubit(repo)..fetch('raven');
    await _afterDebounce();

    // Switch to lines while the titles search is still out.
    unawaited(cubit.changeMode(PoemSearchMode.lines));
    await pumpEventQueue();
    expect(_titles(cubit.state), ['lines:raven 0']);

    repo.gates['titles:raven']!.complete();
    await pumpEventQueue();
    expect(_titles(cubit.state), ['lines:raven 0']);
    await cubit.close();
  });

  test('a full page of results is marked as cut off', () async {
    final repo = _FakeRepository()..resultCount = PoemSearchFetcherCubit.limit;
    final cubit = PoemSearchFetcherCubit(repo)..fetch('love');
    await _afterDebounce();

    expect(cubit.state.mapOrNull(loaded: (s) => s.isCapped), isTrue);
    await cubit.close();
  });

  test('"not found" from the API means no results', () async {
    final repo = PoemRepositoryImpl(
      _FakeApi({'status': 404, 'reason': 'Not found'}),
    );
    final result = await repo.searchTitles('zzzqqq', limit: 50);
    expect(result.getOrElse((_) => throw StateError('failed')), isEmpty);
  });

  test('other API errors are failures with the reason', () async {
    final repo = PoemRepositoryImpl(
      _FakeApi({'status': '413', 'reason': 'Too many'}),
    );
    final result = await repo.searchTitles('love', limit: 50);
    expect(result.isLeft(), isTrue);
  });

  test('queries are encoded and capped', () {
    expect(
      ApiEndpoints.searchLines('fly buzz', 50),
      '/lines,poemcount/fly%20buzz;50/title,author,linecount',
    );
  });
}

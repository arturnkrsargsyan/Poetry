import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/domain/entities/poem_summary_entity.dart';
import 'package:poetro_app/domain/repositories/poem_repository.dart';

part 'poem_search_fetcher_cubit.freezed.dart';
part 'poem_search_fetcher_state.dart';

/// What the search looks in.
enum PoemSearchMode { titles, lines }

/// Searches poems as the user types: waits for a pause in typing, and only
/// the newest search may update the screen.
@injectable
class PoemSearchFetcherCubit extends Cubit<PoemSearchFetcherState> {
  /// Shorter queries match too much to be useful.
  static const minLength = 3;

  /// The API refuses searches matching over 500 poems unless capped.
  static const limit = 50;

  static const debounce = Duration(milliseconds: 350);

  final IPoemRepository _repository;

  Timer? _debounce;
  String _query = '';
  PoemSearchMode _mode = PoemSearchMode.titles;

  PoemSearchFetcherCubit(this._repository)
    : super(const PoemSearchFetcherState.initial());

  /// Searches [query] once typing pauses for [debounce]. Each call restarts
  /// the wait, so fast typing sends one search.
  void fetch(String query) {
    _debounce?.cancel();
    _debounce = Timer(debounce, () {
      _query = query.trim();
      _search();
    });
  }

  /// Switches between titles and lines, and searches again at once.
  Future<void> changeMode(PoemSearchMode mode) {
    _mode = mode;
    return _search();
  }

  /// Runs the current search again, e.g. after a network error.
  Future<void> retry() => _search();

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }

  Future<void> _search() async {
    final query = _query;
    final mode = _mode;

    if (query.length < minLength) {
      emit(const PoemSearchFetcherState.initial());
      return;
    }

    emit(const PoemSearchFetcherState.loading());

    final result = switch (mode) {
      PoemSearchMode.titles => await _repository.searchTitles(
        query,
        limit: limit,
      ),
      PoemSearchMode.lines => await _repository.searchLines(
        query,
        limit: limit,
      ),
    };

    // The page closed, or a newer query or mode took over while this one
    // was loading.
    if (isClosed || query != _query || mode != _mode) return;

    emit(
      result.fold(
        (error) => PoemSearchFetcherState.failure(error.message),
        (results) => PoemSearchFetcherState.loaded(
          results: results,
          isCapped: results.length >= limit,
        ),
      ),
    );
  }
}

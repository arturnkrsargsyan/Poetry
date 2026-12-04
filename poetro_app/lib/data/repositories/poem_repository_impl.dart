import 'package:injectable/injectable.dart';
import 'package:poetro_app/data/dto/poem_dto.dart';
import 'package:poetro_app/data/dto/poem_summary_dto.dart';
import 'package:poetro_app/data/remote/api_client.dart';
import 'package:poetro_app/data/remote/api_endpoints.dart';
import 'package:poetro_app/data/repositories/guard.dart';
import 'package:poetro_app/domain/core/api_response.dart';
import 'package:poetro_app/domain/core/api_exception.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/entities/poem_summary_entity.dart';
import 'package:poetro_app/domain/repositories/poem_repository.dart';

/// Poems from the PoetryDB API.
@Singleton(as: IPoemRepository)
class PoemRepositoryImpl implements IPoemRepository {
  final ApiClient _api;

  const PoemRepositoryImpl(this._api);

  @override
  Future<ApiResponse<List<String>>> getTitles() =>
      guard('PoemRepository.getTitles', () async {
        final data = await _api.get(ApiEndpoints.allPoems);
        return (data['titles'] as List).cast<String>();
      });

  @override
  Future<ApiResponse<PoemEntity>> getExact({
    required String title,
    required String author,
  }) => guard('PoemRepository.getExact', () async {
    // By title alone, then the author here: the API's combined title and
    // author lookup breaks on titles containing ";".
    final poems = await _getPoems(ApiEndpoints.poemsTitled(title));
    return poems.firstWhere(
      (poem) => poem.author == author,
      orElse: () => throw const ApiException(message: 'Poem not found'),
    );
  });

  @override
  Future<ApiResponse<List<String>>> getAuthors() =>
      guard('PoemRepository.getAuthors', () async {
        final data = await _api.get(ApiEndpoints.allAuthors);
        return (data['authors'] as List).cast<String>();
      });

  @override
  Future<ApiResponse<List<PoemEntity>>> getByAuthor(String author) => guard(
    'PoemRepository.getByAuthor',
    () => _getPoems(ApiEndpoints.authorPoems(author)),
  );

  @override
  Future<ApiResponse<List<PoemSummaryEntity>>> searchTitles(
    String query, {
    required int limit,
  }) => guard(
    'PoemRepository.searchTitles',
    () => _getSummaries(ApiEndpoints.searchTitles(query, limit)),
  );

  @override
  Future<ApiResponse<List<PoemSummaryEntity>>> searchLines(
    String query, {
    required int limit,
  }) => guard(
    'PoemRepository.searchLines',
    () => _getSummaries(ApiEndpoints.searchLines(query, limit)),
  );

  @override
  Future<ApiResponse<List<PoemEntity>>> getFirst(int count) => guard(
    'PoemRepository.getFirst',
    () => _getPoems(ApiEndpoints.poemByPoemCount(count)),
  );

  @override
  Future<ApiResponse<List<PoemEntity>>> getRandom(int count) => guard(
    'PoemRepository.getRandom',
    () => _getPoems(ApiEndpoints.randomSequence(count)),
  );

  @override
  Future<ApiResponse<PoemEntity>> getRandomOne() => guard(
    'PoemRepository.getRandomOne',
    () async => (await _getPoems(ApiEndpoints.randomSequence(1))).first,
  );

  /// GETs [path] and parses the search results. The API answers "no
  /// matches" with a 404 object instead of an empty list.
  Future<List<PoemSummaryEntity>> _getSummaries(String path) async {
    final data = await _api.get(path);
    // Errors come back as HTTP 200 with {"status", "reason"} in the body.
    if (data is Map) {
      if ('${data['status']}' == '404') return const [];
      throw ApiException(message: '${data['reason'] ?? 'Unexpected reply'}');
    }
    return (data as List)
        .map((json) => PoemSummaryDto.fromJson(json as Map<String, dynamic>))
        .map((dto) => dto.toEntity())
        .toList();
  }

  /// GETs [path] and parses the poem list it returns.
  Future<List<PoemEntity>> _getPoems(String path) async {
    final data = await _api.get(path);
    return (data as List)
        .map((json) => PoemDto.fromJson(json as Map<String, dynamic>))
        .map((dto) => dto.toEntity())
        .toList();
  }
}

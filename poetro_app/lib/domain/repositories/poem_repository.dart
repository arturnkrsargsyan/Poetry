import 'package:poetro_app/domain/core/api_response.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/entities/poem_summary_entity.dart';

/// Poems from the PoetryDB API.
abstract interface class IPoemRepository {
  Future<ApiResponse<List<String>>> getTitles();

  /// The one poem with exactly this [title] and [author].
  Future<ApiResponse<PoemEntity>> getExact({
    required String title,
    required String author,
  });

  /// Every poet in the library, A–Z by first name.
  Future<ApiResponse<List<String>>> getAuthors();

  /// Every poem by exactly [author], as named in [getAuthors].
  Future<ApiResponse<List<PoemEntity>>> getByAuthor(String author);

  /// Up to [limit] poems whose title contains [query], any case. Empty
  /// when nothing matches.
  Future<ApiResponse<List<PoemSummaryEntity>>> searchTitles(
    String query, {
    required int limit,
  });

  /// Up to [limit] poems with a line containing [query], any case. Empty
  /// when nothing matches.
  Future<ApiResponse<List<PoemSummaryEntity>>> searchLines(
    String query, {
    required int limit,
  });

  Future<ApiResponse<List<PoemEntity>>> getFirst(int count);

  /// The API returns at most 3162 poems, whatever [count] is.
  Future<ApiResponse<List<PoemEntity>>> getRandom(int count);

  Future<ApiResponse<PoemEntity>> getRandomOne();
}

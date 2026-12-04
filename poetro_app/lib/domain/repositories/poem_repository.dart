import 'package:poetro_app/domain/core/api_response.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';

/// Poems from the PoetryDB API.
abstract interface class IPoemRepository {
  Future<ApiResponse<List<String>>> getTitles();

  Future<ApiResponse<PoemEntity>> getByTitle(String title);

  /// Every poet in the library, A–Z by first name.
  Future<ApiResponse<List<String>>> getAuthors();

  /// Every poem by exactly [author], as named in [getAuthors].
  Future<ApiResponse<List<PoemEntity>>> getByAuthor(String author);

  Future<ApiResponse<List<PoemEntity>>> getByKeyword(String keyword);

  Future<ApiResponse<List<PoemEntity>>> getFirst(int count);

  /// The API returns at most 3162 poems, whatever [count] is.
  Future<ApiResponse<List<PoemEntity>>> getRandom(int count);

  Future<ApiResponse<PoemEntity>> getRandomOne();
}

import 'package:fpdart/fpdart.dart';
import 'package:poetro_app/domain/core/api_response.dart';
import 'package:poetro_app/domain/entities/poetry_entity.dart';

abstract interface class IPoetryRepository {
  // Remote
  Future<ApiResponse<List<String>>> getPoetryTitles();

  Future<ApiResponse<PoetryEntity>> getPoetryDetail(String title);

  Future<ApiResponse<List<PoetryEntity>>> getPoetryListByAuthor(String author);

  Future<ApiResponse<List<PoetryEntity>>> getPoetryListByCount(int count);

  Future<ApiResponse<List<PoetryEntity>>> getPoetryListByKeyword(
    String keyword,
  );

  Future<ApiResponse<List<PoetryEntity>>> getRandomSequencePoems(int count);

  Future<ApiResponse<PoetryEntity>> getRandomPoem();

  // Local
  Future<ApiResponse<List<PoetryEntity>>> getSavedPoems();

  Future<ApiResponse<Unit>> savePoetry(PoetryEntity poetry);

  Future<ApiResponse<Unit>> updatePoetry(PoetryEntity poetry);

  Future<ApiResponse<Unit>> deletePoetry(String title);
}

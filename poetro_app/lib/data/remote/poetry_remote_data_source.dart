import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/data/dto/poetry_dto.dart';
import 'package:poetro_app/data/remote/api_endpoints.dart';

/// Calls to the PoetryDB REST API.
@singleton
class PoetryRemoteDataSource {
  final Dio _dio;

  const PoetryRemoteDataSource(this._dio);

  Future<List<String>> getPoetryTitles() async {
    final response = await _dio.get(ApiEndpoints.allPoems);
    return (response.data['titles'] as List).cast<String>();
  }

  Future<PoetryDTO> getPoetryDetail(String title) async {
    final response = await _dio.get(ApiEndpoints.poem(title));
    return _poemList(response.data).first;
  }

  Future<List<PoetryDTO>> getPoetryListByAuthor(String author) async {
    final response = await _dio.get(ApiEndpoints.authorPoems(author));
    return _poemList(response.data);
  }

  Future<List<PoetryDTO>> getPoetryListByCount(int count) async {
    final response = await _dio.get(ApiEndpoints.poemByPoemCount(count));
    return _poemList(response.data);
  }

  Future<List<PoetryDTO>> getPoetryListByKeyword(String keyword) async {
    final response = await _dio.get(ApiEndpoints.poemByKeyword(keyword));
    return _poemList(response.data);
  }

  Future<List<PoetryDTO>> getRandomSequencePoems(int count) async {
    final response = await _dio.get(ApiEndpoints.randomSequence(count));
    return _poemList(response.data);
  }

  Future<PoetryDTO> getRandomPoem() async {
    final poems = await getRandomSequencePoems(1);
    return poems.first;
  }

  List<PoetryDTO> _poemList(dynamic data) => (data as List)
      .map((json) => PoetryDTO.fromJson(json as Map<String, dynamic>))
      .toList();
}

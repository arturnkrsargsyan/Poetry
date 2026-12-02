import 'dart:developer';

import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/data/dto/poetry_dto.dart';
import 'package:poetro_app/data/local/poetry_local_data_source.dart';
import 'package:poetro_app/data/remote/poetry_remote_data_source.dart';
import 'package:poetro_app/domain/core/api_exception.dart';
import 'package:poetro_app/domain/core/api_response.dart';
import 'package:poetro_app/domain/entities/poetry_entity.dart';
import 'package:poetro_app/domain/repositories/poetry_repository.dart';

@Singleton(as: IPoetryRepository)
class PoetryRepositoryImpl implements IPoetryRepository {
  final PoetryRemoteDataSource _remote;
  final PoetryLocalDataSource _local;

  const PoetryRepositoryImpl(this._remote, this._local);

  // Remote

  @override
  Future<ApiResponse<List<String>>> getPoetryTitles() =>
      _guard(_remote.getPoetryTitles);

  @override
  Future<ApiResponse<PoetryEntity>> getPoetryDetail(String title) =>
      _guard(() async => (await _remote.getPoetryDetail(title)).toEntity());

  @override
  Future<ApiResponse<List<PoetryEntity>>> getPoetryListByAuthor(
    String author,
  ) => _guardList(() => _remote.getPoetryListByAuthor(author));

  @override
  Future<ApiResponse<List<PoetryEntity>>> getPoetryListByCount(int count) =>
      _guardList(() => _remote.getPoetryListByCount(count));

  @override
  Future<ApiResponse<List<PoetryEntity>>> getPoetryListByKeyword(
    String keyword,
  ) => _guardList(() => _remote.getPoetryListByKeyword(keyword));

  @override
  Future<ApiResponse<List<PoetryEntity>>> getRandomSequencePoems(int count) =>
      _guardList(() => _remote.getRandomSequencePoems(count));

  @override
  Future<ApiResponse<PoetryEntity>> getRandomPoem() =>
      _guard(() async => (await _remote.getRandomPoem()).toEntity());

  // Local

  @override
  Future<ApiResponse<List<PoetryEntity>>> getSavedPoems() =>
      _guardList(_local.getPoetryList);

  @override
  Future<ApiResponse<Unit>> savePoetry(PoetryEntity poetry) => _guard(() async {
    await _local.savePoetry(PoetryDTO.fromEntity(poetry));
    return unit;
  });

  @override
  Future<ApiResponse<Unit>> updatePoetry(PoetryEntity poetry) =>
      _guard(() async {
        await _local.updatePoetry(PoetryDTO.fromEntity(poetry));
        return unit;
      });

  @override
  Future<ApiResponse<Unit>> deletePoetry(String title) => _guard(() async {
    await _local.deletePoetry(title);
    return unit;
  });

  /// Runs [call] and turns any thrown error into a [ApiException].
  Future<ApiResponse<T>> _guard<T>(Future<T> Function() call) async {
    try {
      return right(await call());
    } catch (e, stackTrace) {
      log(
        e.toString(),
        name: 'PoetryRepository',
        error: e,
        stackTrace: stackTrace,
      );
      return left(ApiException(message: e.toString()));
    }
  }

  Future<ApiResponse<List<PoetryEntity>>> _guardList(
    Future<List<PoetryDTO>> Function() call,
  ) => _guard(() async => (await call()).map((dto) => dto.toEntity()).toList());
}

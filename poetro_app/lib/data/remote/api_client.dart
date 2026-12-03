import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

/// The single entry point for HTTP calls. Repositories use this, never [Dio]
/// directly, so every request shares the global config and interceptors.
@singleton
class ApiClient {
  final Dio _dio;

  const ApiClient(this._dio);

  /// GETs [path] and returns the decoded JSON body.
  Future<dynamic> get(String path, {Map<String, dynamic>? query}) async {
    final response = await _dio.get<dynamic>(path, queryParameters: query);
    return response.data;
  }
}

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:poetro_app/data/remote/api_endpoints.dart';
import 'package:poetro_app/data/remote/interceptors/logging_interceptor.dart';

/// The app-wide [Dio] setup. Every API call goes through this instance.
Dio createDio() {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 20),
      responseType: ResponseType.json,
    ),
  );

  if (kDebugMode) {
    dio.interceptors.add(LoggingInterceptor());
  }

  return dio;
}

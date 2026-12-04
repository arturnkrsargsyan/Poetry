import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:poetro_app/data/remote/api_endpoints.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call_store.dart';
import 'package:poetro_app/data/remote/api_inspector/api_inspector_switch.dart';
import 'package:poetro_app/data/remote/interceptors/api_inspector_interceptor.dart';
import 'package:poetro_app/data/remote/interceptors/logging_interceptor.dart';

/// The app-wide [Dio] setup. Every API call goes through this instance.
Dio createDio(ApiCallStore apiCallStore, ApiInspectorSwitch inspectorSwitch) {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 20),
      responseType: ResponseType.json,
    ),
  );

  if (kDebugMode) dio.interceptors.add(LoggingInterceptor());

  // In every build: the inspector can be switched on in release too (tap
  // the version 7 times). It records nothing while off.
  dio.interceptors.add(ApiInspectorInterceptor(apiCallStore, inspectorSwitch));

  return dio;
}

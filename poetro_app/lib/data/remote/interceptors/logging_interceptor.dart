import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:poetro_app/data/remote/body_size.dart';

/// Prints each API call and its response size, e.g.
/// `[API] GET /title,random/;10 → 200 (12.4 KB)`.
class LoggingInterceptor extends Interceptor {
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    debugPrint(
      '[API] ${_call(response.requestOptions)} → '
      '${response.statusCode} (${formatBytes(bodySize(response.data))})',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final status = err.response?.statusCode ?? err.type.name;
    debugPrint('[API] ${_call(err.requestOptions)} → $status');
    handler.next(err);
  }

  String _call(RequestOptions options) => '${options.method} ${options.path}';
}

import 'package:dio/dio.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call_store.dart';
import 'package:poetro_app/data/remote/api_inspector/api_inspector_switch.dart';
import 'package:poetro_app/data/remote/body_size.dart';

/// Records each request and its response into [ApiCallStore], while the
/// [ApiInspectorSwitch] is on.
class ApiInspectorInterceptor extends Interceptor {
  static const _idKey = 'api_inspector_id';

  final ApiCallStore _store;
  final ApiInspectorSwitch _switch;

  ApiInspectorInterceptor(this._store, this._switch);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Off: not recorded, and its response is skipped too (it has no id).
    if (!_switch.value) return handler.next(options);

    final id = _store.nextId();
    options.extra[_idKey] = id;

    _store.add(
      ApiCall(
        id: id,
        method: options.method,
        uri: options.uri,
        startedAt: DateTime.now(),
        requestHeaders: _stringify(options.headers),
        queryParameters: _stringify(options.queryParameters),
        requestBody: options.data,
      ),
    );

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _complete(response.requestOptions, response);
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final reason = err.message ?? err.error?.toString();
    _complete(
      err.requestOptions,
      err.response,
      error: reason == null ? err.type.name : '${err.type.name}: $reason',
    );
    handler.next(err);
  }

  void _complete(RequestOptions options, Response? response, {String? error}) {
    final id = options.extra[_idKey];
    if (id is! int) return;

    // Missing when the list was cleared while the call was in flight.
    final call = _store.byId(id);
    if (call == null) return;

    _store.update(
      call.complete(
        duration: DateTime.now().difference(call.startedAt),
        statusCode: response?.statusCode,
        statusMessage: response?.statusMessage,
        responseHeaders: {
          for (final header
              in response?.headers.map.entries ??
                  const <MapEntry<String, List<String>>>[])
            header.key: header.value.join(', '),
        },
        responseBody: response?.data,
        responseSize: bodySize(response?.data),
        error: error,
      ),
    );
  }

  Map<String, String> _stringify(Map<String, dynamic> map) => {
    for (final entry in map.entries) entry.key: '${entry.value}',
  };
}

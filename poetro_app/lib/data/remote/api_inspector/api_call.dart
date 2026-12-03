/// One HTTP call recorded for the debug API inspector.
class ApiCall {
  final int id;
  final String method;
  final Uri uri;
  final DateTime startedAt;
  final Map<String, String> requestHeaders;
  final Map<String, String> queryParameters;
  final Object? requestBody;

  /// Null while the call is still in flight.
  final Duration? duration;
  final int? statusCode;
  final String? statusMessage;
  final Map<String, String> responseHeaders;
  final Object? responseBody;
  final int responseSize;

  /// Set when the call failed, e.g. a timeout or no connection.
  final String? error;

  const ApiCall({
    required this.id,
    required this.method,
    required this.uri,
    required this.startedAt,
    this.requestHeaders = const {},
    this.queryParameters = const {},
    this.requestBody,
    this.duration,
    this.statusCode,
    this.statusMessage,
    this.responseHeaders = const {},
    this.responseBody,
    this.responseSize = 0,
    this.error,
  });

  bool get isPending => duration == null;

  ApiCall complete({
    required Duration duration,
    int? statusCode,
    String? statusMessage,
    Map<String, String> responseHeaders = const {},
    Object? responseBody,
    int responseSize = 0,
    String? error,
  }) => ApiCall(
    id: id,
    method: method,
    uri: uri,
    startedAt: startedAt,
    requestHeaders: requestHeaders,
    queryParameters: queryParameters,
    requestBody: requestBody,
    duration: duration,
    statusCode: statusCode,
    statusMessage: statusMessage,
    responseHeaders: responseHeaders,
    responseBody: responseBody,
    responseSize: responseSize,
    error: error,
  );
}

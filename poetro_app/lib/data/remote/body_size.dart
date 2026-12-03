import 'dart:convert';

/// Approximate size in bytes of a request/response body.
int bodySize(Object? body) {
  try {
    return switch (body) {
      null => 0,
      String() => utf8.encode(body).length,
      List<int>() => body.length,
      _ => utf8.encode(jsonEncode(body)).length,
    };
  } catch (_) {
    return body.toString().length;
  }
}

/// `512 B`, `14.2 KB`, `1.3 MB`.
String formatBytes(int bytes) {
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
  return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
}

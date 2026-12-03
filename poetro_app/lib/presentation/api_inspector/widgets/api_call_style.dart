import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call.dart';

/// Colors and labels shared by the API inspector screens.
class ApiCallStyle {
  const ApiCallStyle._();

  static const pending = Color(0xFF78909C);
  static const success = Color(0xFF2E7D32);
  static const redirect = Color(0xFF1565C0);
  static const clientError = Color(0xFFEF6C00);
  static const serverError = Color(0xFFC62828);

  static const monospace = TextStyle(
    fontFamily: 'monospace',
    fontFamilyFallback: ['Courier New', 'Courier'],
  );

  static Color statusColor(ApiCall call) {
    if (call.isPending) return pending;
    final code = call.statusCode;
    if (code == null || code >= 500) return serverError;
    if (code >= 400) return clientError;
    if (code >= 300) return redirect;
    return success;
  }

  /// `200`, `404`, `ERR` for failures without a response, `···` while pending.
  static String statusLabel(ApiCall call) {
    if (call.isPending) return '···';
    return call.statusCode?.toString() ?? 'ERR';
  }

  /// `14:03:27`
  static String time(DateTime time) =>
      [time.hour, time.minute, time.second].map(_two).join(':');

  /// `840 ms`, `1.24 s`
  static String duration(Duration? duration) {
    if (duration == null) return '—';
    final ms = duration.inMilliseconds;
    return ms < 1000 ? '$ms ms' : '${(ms / 1000).toStringAsFixed(2)} s';
  }

  static String _two(int value) => value.toString().padLeft(2, '0');
}

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Whether the API inspector is on: the floating box shows and API calls
/// are recorded. Flipped by tapping the app version 7 times.
///
/// Remembered across launches. Until flipped, it's on in debug builds and
/// off in release builds.
@singleton
class ApiInspectorSwitch extends ValueNotifier<bool> {
  static const _key = 'debug.apiInspector';

  final SharedPreferencesAsync _prefs;
  final ApiCallStore _store;

  ApiInspectorSwitch(this._prefs, this._store) : super(kDebugMode) {
    _restore();
  }

  Future<void> _restore() async {
    try {
      final saved = await _prefs.getBool(_key);
      if (saved != null) value = saved;
    } catch (_) {
      // Unreadable: keep the build's default.
    }
  }

  /// Turns it on or off and remembers that. Turning it off also drops the
  /// recorded calls, so they don't sit in memory.
  Future<void> toggle() async {
    value = !value;
    if (!value) _store.clear();
    await _prefs.setBool(_key, value);
  }
}

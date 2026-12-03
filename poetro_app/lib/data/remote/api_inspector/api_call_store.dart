import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call.dart';

/// In-memory list of recent API calls, newest first. Debug builds only fill it.
@singleton
class ApiCallStore extends ValueNotifier<List<ApiCall>> {
  ApiCallStore() : super(const []);

  static const maxCalls = 200;

  int _nextId = 0;

  int nextId() => _nextId++;

  ApiCall? byId(int id) {
    for (final call in value) {
      if (call.id == id) return call;
    }
    return null;
  }

  void add(ApiCall call) => value = [call, ...value.take(maxCalls - 1)];

  void update(ApiCall call) =>
      value = [for (final c in value) c.id == call.id ? call : c];

  void clear() => value = const [];
}

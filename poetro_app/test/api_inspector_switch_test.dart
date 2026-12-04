import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call_store.dart';
import 'package:poetro_app/data/remote/api_inspector/api_inspector_switch.dart';
import 'package:poetro_app/data/remote/interceptors/api_inspector_interceptor.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

/// Answers every request with an empty JSON list, no network.
class _FakeAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    '[]',
    200,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  void close({bool force = false}) {}
}

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  test('the choice is remembered across launches', () async {
    final store = ApiCallStore();
    final first = ApiInspectorSwitch(SharedPreferencesAsync(), store);
    await pumpEventQueue();
    expect(first.value, isTrue); // Tests run as a debug build.

    await first.toggle();

    final relaunched = ApiInspectorSwitch(SharedPreferencesAsync(), store);
    await pumpEventQueue();
    expect(relaunched.value, isFalse);
  });

  test('switching off drops the recorded calls', () async {
    final store = ApiCallStore()
      ..add(
        ApiCall(
          id: 0,
          method: 'GET',
          uri: Uri.parse('https://poetrydb.org/author'),
          startedAt: DateTime(2026),
        ),
      );
    final inspector = ApiInspectorSwitch(SharedPreferencesAsync(), store);
    await pumpEventQueue();

    await inspector.toggle();
    expect(store.value, isEmpty);
  });

  test('records calls only while on', () async {
    final store = ApiCallStore();
    final inspector = ApiInspectorSwitch(SharedPreferencesAsync(), store);
    await pumpEventQueue();
    final dio = Dio()
      ..httpClientAdapter = _FakeAdapter()
      ..interceptors.add(ApiInspectorInterceptor(store, inspector));

    await dio.get<dynamic>('https://poetrydb.org/author');
    expect(store.value, hasLength(1));

    await inspector.toggle(); // Off.
    await dio.get<dynamic>('https://poetrydb.org/title');
    expect(store.value, isEmpty);
  });
}

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call_store.dart';
import 'package:poetro_app/data/remote/api_inspector/api_inspector_switch.dart';
import 'package:poetro_app/data/remote/dio_config.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Third-party objects that can't be annotated directly.
@module
abstract class RegisterModule {
  @lazySingleton
  Dio dio(ApiCallStore apiCallStore, ApiInspectorSwitch inspectorSwitch) =>
      createDio(apiCallStore, inspectorSwitch);

  @lazySingleton
  SharedPreferencesAsync get prefs => SharedPreferencesAsync();
}

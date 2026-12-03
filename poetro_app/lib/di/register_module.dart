import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/data/remote/dio_config.dart';

/// Third-party objects that can't be annotated directly.
@module
abstract class RegisterModule {
  @lazySingleton
  Dio get dio => createDio();
}

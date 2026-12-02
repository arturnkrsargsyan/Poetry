import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

/// Third-party objects that can't be annotated directly.
@module
abstract class RegisterModule {
  @lazySingleton
  Dio get dio => Dio();
}

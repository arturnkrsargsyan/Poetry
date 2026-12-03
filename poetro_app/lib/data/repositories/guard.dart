import 'dart:developer';

import 'package:fpdart/fpdart.dart';
import 'package:poetro_app/domain/core/api_exception.dart';
import 'package:poetro_app/domain/core/api_response.dart';

/// Runs [call] and turns any thrown error into a logged [ApiException].
///
/// [source] names the caller as `Repository.method`, e.g.
/// `'PoemRepository.getRandom'`, and is used as the log name.
Future<ApiResponse<T>> guard<T>(
  String source,
  Future<T> Function() call,
) async {
  try {
    return right(await call());
  } catch (e, stackTrace) {
    log(e.toString(), name: source, error: e, stackTrace: stackTrace);
    return left(ApiException(message: e.toString()));
  }
}

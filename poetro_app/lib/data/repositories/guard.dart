import 'dart:async';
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
    return left(_fail(source, e, stackTrace));
  }
}

/// [guard] for streams: each value becomes a `right`, each error a logged
/// `left`, so listeners never see a raw error.
Stream<ApiResponse<T>> guardStream<T>(String source, Stream<T> stream) =>
    stream.transform(
      StreamTransformer.fromHandlers(
        handleData: (data, sink) => sink.add(right(data)),
        handleError: (e, stackTrace, sink) =>
            sink.add(left(_fail(source, e, stackTrace))),
      ),
    );

ApiException _fail(String source, Object e, StackTrace stackTrace) {
  log(e.toString(), name: source, error: e, stackTrace: stackTrace);
  return ApiException(message: e.toString());
}

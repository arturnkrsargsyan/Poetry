import 'package:fpdart/fpdart.dart';
import 'package:poetro_app/domain/core/api_response.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/entities/read_poem_entity.dart';

/// Poems the user opened, stored on the device. Keeps the newest
/// [IReadingHistoryRepository.maxPoems].
abstract interface class IReadingHistoryRepository {
  static const maxPoems = 100;

  /// The history now, then again after every change. Newest first.
  Stream<ApiResponse<List<ReadPoemEntity>>> watchAll();

  /// Puts [poem] at the top, read at [readAt] (default: now). A poem already
  /// in the history moves instead of being added twice.
  Future<ApiResponse<Unit>> record(PoemEntity poem, {DateTime? readAt});

  Future<ApiResponse<Unit>> remove(PoemEntity poem);

  Future<ApiResponse<Unit>> clear();
}

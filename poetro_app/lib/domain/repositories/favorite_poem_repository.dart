import 'package:fpdart/fpdart.dart';
import 'package:poetro_app/domain/core/api_response.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';

/// Poems the user marked as favorite, stored on the device.
abstract interface class IFavoritePoemRepository {
  /// The favorites now, then again after every change. Newest first, each
  /// poem once even if it was stored more than once. Poems are matched by
  /// [PoemEntity.key] (title and author).
  Stream<ApiResponse<List<PoemEntity>>> watchAll();

  /// Does nothing if the poem is already a favorite.
  Future<ApiResponse<Unit>> add(PoemEntity poem);

  Future<ApiResponse<Unit>> update(PoemEntity poem);

  /// Removes every stored copy of the poem.
  Future<ApiResponse<Unit>> remove(PoemEntity poem);
}

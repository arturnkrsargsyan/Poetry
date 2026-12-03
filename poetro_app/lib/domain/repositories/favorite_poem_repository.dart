import 'package:fpdart/fpdart.dart';
import 'package:poetro_app/domain/core/api_response.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';

/// Poems the user marked as favorite, stored on the device.
abstract interface class IFavoritePoemRepository {
  Future<ApiResponse<List<PoemEntity>>> getAll();

  Future<ApiResponse<Unit>> add(PoemEntity poem);

  Future<ApiResponse<Unit>> update(PoemEntity poem);

  Future<ApiResponse<Unit>> remove(String title);
}

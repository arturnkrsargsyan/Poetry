import 'package:drift/drift.dart';
import 'package:fpdart/fpdart.dart' show Unit, unit;
import 'package:injectable/injectable.dart';
import 'package:poetro_app/data/local/app_database.dart';
import 'package:poetro_app/data/repositories/guard.dart';
import 'package:poetro_app/domain/core/api_response.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/repositories/favorite_poem_repository.dart';

/// Favorite poems, stored on the device with Drift (SQLite).
@Singleton(as: IFavoritePoemRepository)
class FavoritePoemRepositoryImpl implements IFavoritePoemRepository {
  final AppDatabase _db;

  const FavoritePoemRepositoryImpl(this._db);

  @override
  Future<ApiResponse<List<PoemEntity>>> getAll() =>
      guard('FavoritePoemRepository.getAll', () async {
        final rows = await _db.select(_db.poetryTable).get();
        return rows.map(_toEntity).toList();
      });

  @override
  Future<ApiResponse<Unit>> add(PoemEntity poem) =>
      guard('FavoritePoemRepository.add', () async {
        await _db.poetryTable.insertOne(_toCompanion(poem));
        return unit;
      });

  @override
  Future<ApiResponse<Unit>> update(PoemEntity poem) =>
      guard('FavoritePoemRepository.update', () async {
        await (_db.update(_db.poetryTable)
              ..where((tbl) => tbl.title.equals(poem.title)))
            .write(_toCompanion(poem));
        return unit;
      });

  @override
  Future<ApiResponse<Unit>> remove(String title) =>
      guard('FavoritePoemRepository.remove', () async {
        await (_db.delete(
          _db.poetryTable,
        )..where((tbl) => tbl.title.equals(title))).go();
        return unit;
      });

  PoemEntity _toEntity(PoetryTableData row) => PoemEntity(
    title: row.title,
    author: row.author,
    lines: row.lines ?? const [],
    linecount: row.linecount,
  );

  PoetryTableCompanion _toCompanion(PoemEntity poem) => PoetryTableCompanion(
    title: Value(poem.title),
    author: Value(poem.author),
    lines: Value(poem.lines),
    linecount: Value(poem.linecount),
  );
}

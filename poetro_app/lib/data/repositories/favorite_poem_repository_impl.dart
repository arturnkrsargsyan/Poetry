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
  Stream<ApiResponse<List<PoemEntity>>> watchAll() {
    final query = _db.select(_db.poetryTable)
      ..orderBy([(tbl) => OrderingTerm.desc(tbl.rowId)]);

    return guardStream(
      'FavoritePoemRepository.watchAll',
      query.watch().map((rows) {
        // Older app versions could store a poem twice; show it once.
        final seen = <String>{};
        return rows.map(_toEntity).where((poem) => seen.add(poem.key)).toList();
      }),
    );
  }

  @override
  Future<ApiResponse<Unit>> add(PoemEntity poem) =>
      guard('FavoritePoemRepository.add', () async {
        if (!await _exists(poem)) {
          await _db.poetryTable.insertOne(_toCompanion(poem));
        }
        return unit;
      });

  @override
  Future<ApiResponse<Unit>> update(PoemEntity poem) =>
      guard('FavoritePoemRepository.update', () async {
        await (_db.update(
          _db.poetryTable,
        )..where((tbl) => _matches(tbl, poem))).write(_toCompanion(poem));
        return unit;
      });

  @override
  Future<ApiResponse<Unit>> remove(PoemEntity poem) =>
      guard('FavoritePoemRepository.remove', () async {
        await (_db.delete(
          _db.poetryTable,
        )..where((tbl) => _matches(tbl, poem))).go();
        return unit;
      });

  Future<bool> _exists(PoemEntity poem) async {
    final row =
        await (_db.select(_db.poetryTable)
              ..where((tbl) => _matches(tbl, poem))
              ..limit(1))
            .getSingleOrNull();
    return row != null;
  }

  /// Same poem: title and author, as in [PoemEntity.key].
  Expression<bool> _matches($PoetryTableTable tbl, PoemEntity poem) =>
      tbl.title.equals(poem.title) & tbl.author.equals(poem.author);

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

import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/data/dto/poetry_dto.dart';
import 'package:poetro_app/data/local/app_database.dart';

/// Saved poems, stored on device with Drift (SQLite).
@singleton
class PoetryLocalDataSource {
  final AppDatabase _db;

  const PoetryLocalDataSource(this._db);

  Future<List<PoetryDTO>> getPoetryList() async {
    final rows = await _db.select(_db.poetryTable).get();
    return rows.map(_fromRow).toList();
  }

  Future<PoetryDTO> getPoetryByTitle(String title) async {
    final row = await (_db.select(
      _db.poetryTable,
    )..where((tbl) => tbl.title.equals(title))).getSingle();
    return _fromRow(row);
  }

  Future<void> savePoetry(PoetryDTO poetry) async {
    await _db.poetryTable.insertOne(_toCompanion(poetry));
  }

  Future<void> updatePoetry(PoetryDTO poetry) async {
    await (_db.update(_db.poetryTable)
          ..where((tbl) => tbl.title.equals(poetry.title)))
        .write(_toCompanion(poetry));
  }

  Future<void> deletePoetry(String title) async {
    await (_db.delete(
      _db.poetryTable,
    )..where((tbl) => tbl.title.equals(title))).go();
  }

  PoetryDTO _fromRow(PoetryTableData row) => PoetryDTO(
    title: row.title,
    author: row.author,
    lines: row.lines ?? const [],
    linecount: row.linecount,
  );

  PoetryTableCompanion _toCompanion(PoetryDTO poetry) => PoetryTableCompanion(
    title: Value(poetry.title),
    author: Value(poetry.author),
    lines: Value(poetry.lines),
    linecount: Value(poetry.linecount),
  );
}

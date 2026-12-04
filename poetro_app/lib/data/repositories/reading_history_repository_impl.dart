import 'package:drift/drift.dart';
import 'package:fpdart/fpdart.dart' show Unit, unit;
import 'package:injectable/injectable.dart';
import 'package:poetro_app/data/local/app_database.dart';
import 'package:poetro_app/data/repositories/guard.dart';
import 'package:poetro_app/domain/core/api_response.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/entities/read_poem_entity.dart';
import 'package:poetro_app/domain/repositories/reading_history_repository.dart';

/// Reading history, stored on the device with Drift (SQLite).
@Singleton(as: IReadingHistoryRepository)
class ReadingHistoryRepositoryImpl implements IReadingHistoryRepository {
  final AppDatabase _db;

  const ReadingHistoryRepositoryImpl(this._db);

  $ReadingHistoryTableTable get _table => _db.readingHistoryTable;

  @override
  Stream<ApiResponse<List<ReadPoemEntity>>> watchAll() {
    final query = _db.select(_table)
      ..orderBy([(tbl) => OrderingTerm.desc(tbl.readAt)]);

    return guardStream(
      'ReadingHistoryRepository.watchAll',
      query.watch().map((rows) => rows.map(_toEntity).toList()),
    );
  }

  @override
  Future<ApiResponse<Unit>> record(PoemEntity poem, {DateTime? readAt}) =>
      guard('ReadingHistoryRepository.record', () async {
        await _db.transaction(() async {
          // Title and author are the key: a poem read again just moves up.
          await _table.insertOnConflictUpdate(
            ReadingHistoryTableCompanion.insert(
              title: poem.title,
              author: poem.author,
              lines: Value(poem.lines),
              linecount: poem.linecount,
              readAt: readAt ?? DateTime.now(),
            ),
          );
          await _trim();
        });
        return unit;
      });

  @override
  Future<ApiResponse<Unit>> remove(PoemEntity poem) =>
      guard('ReadingHistoryRepository.remove', () async {
        await (_db.delete(_table)..where(
              (tbl) =>
                  tbl.title.equals(poem.title) & tbl.author.equals(poem.author),
            ))
            .go();
        return unit;
      });

  @override
  Future<ApiResponse<Unit>> clear() =>
      guard('ReadingHistoryRepository.clear', () async {
        await _db.delete(_table).go();
        return unit;
      });

  /// Drops everything past the newest [IReadingHistoryRepository.maxPoems].
  Future<void> _trim() async {
    final keep = _db.selectOnly(_table)
      ..addColumns([_table.rowId])
      ..orderBy([OrderingTerm.desc(_table.readAt)])
      ..limit(IReadingHistoryRepository.maxPoems);

    await (_db.delete(
      _table,
    )..where((tbl) => tbl.rowId.isNotInQuery(keep))).go();
  }

  ReadPoemEntity _toEntity(ReadingHistoryTableData row) => ReadPoemEntity(
    poem: PoemEntity(
      title: row.title,
      author: row.author,
      lines: row.lines ?? const [],
      linecount: row.linecount,
    ),
    readAt: row.readAt,
  );
}

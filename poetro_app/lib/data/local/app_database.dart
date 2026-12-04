import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/data/local/tables/poetry_table.dart';
import 'package:poetro_app/data/local/tables/reading_history_table.dart';

part 'app_database.g.dart';

@singleton
@DriftDatabase(tables: [PoetryTable, ReadingHistoryTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'poetro_app.db'));

  /// For tests: e.g. an in-memory database.
  AppDatabase.forTesting(super.executor);

  /// 2: added [ReadingHistoryTable].
  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) await m.createTable(readingHistoryTable);
    },
  );
}

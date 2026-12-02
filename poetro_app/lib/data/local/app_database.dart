import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/data/local/tables/poetry_table.dart';

part 'app_database.g.dart';

@singleton
@DriftDatabase(tables: [PoetryTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'poetro_app.db'));

  @override
  int get schemaVersion => 1;
}

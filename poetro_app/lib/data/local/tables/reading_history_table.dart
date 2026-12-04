import 'package:drift/drift.dart';
import 'package:poetro_app/data/local/tables/poetry_table.dart';

/// Poems the user opened, whole, so reopening one is instant and offline.
/// Title and author are the key, so each poem appears once.
class ReadingHistoryTable extends Table {
  TextColumn get title => text()();
  TextColumn get author => text()();
  TextColumn get lines =>
      text().map(const ListToStringConverter()).nullable()();
  IntColumn get linecount => integer()();

  /// When it was last opened.
  DateTimeColumn get readAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {title, author};
}

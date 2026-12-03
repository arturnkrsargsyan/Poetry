import 'dart:convert';

import 'package:drift/drift.dart';

class PoetryTable extends Table {
  TextColumn get title => text()();
  TextColumn get author => text()();
  TextColumn get lines =>
      text().map(const ListToStringConverter()).nullable()();
  IntColumn get linecount => integer()();
}

class ListToStringConverter extends TypeConverter<List<String>, String> {
  const ListToStringConverter();

  @override
  List<String> fromSql(String fromDb) =>
      (jsonDecode(fromDb) as List<dynamic>).cast<String>();

  @override
  String toSql(List<String> value) => jsonEncode(value);
}

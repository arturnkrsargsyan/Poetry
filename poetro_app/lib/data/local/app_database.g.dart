// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PoetryTableTable extends PoetryTable
    with TableInfo<$PoetryTableTable, PoetryTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PoetryTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorMeta = const VerificationMeta('author');
  @override
  late final GeneratedColumn<String> author = GeneratedColumn<String>(
    'author',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>?, String> lines =
      GeneratedColumn<String>(
        'lines',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<List<String>?>($PoetryTableTable.$converterlinesn);
  static const VerificationMeta _linecountMeta = const VerificationMeta(
    'linecount',
  );
  @override
  late final GeneratedColumn<int> linecount = GeneratedColumn<int>(
    'linecount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [title, author, lines, linecount];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'poetry_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PoetryTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('author')) {
      context.handle(
        _authorMeta,
        author.isAcceptableOrUnknown(data['author']!, _authorMeta),
      );
    } else if (isInserting) {
      context.missing(_authorMeta);
    }
    if (data.containsKey('linecount')) {
      context.handle(
        _linecountMeta,
        linecount.isAcceptableOrUnknown(data['linecount']!, _linecountMeta),
      );
    } else if (isInserting) {
      context.missing(_linecountMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  PoetryTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PoetryTableData(
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      author: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author'],
      )!,
      lines: $PoetryTableTable.$converterlinesn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}lines'],
        ),
      ),
      linecount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}linecount'],
      )!,
    );
  }

  @override
  $PoetryTableTable createAlias(String alias) {
    return $PoetryTableTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converterlines =
      const ListToStringConverter();
  static TypeConverter<List<String>?, String?> $converterlinesn =
      NullAwareTypeConverter.wrap($converterlines);
}

class PoetryTableData extends DataClass implements Insertable<PoetryTableData> {
  final String title;
  final String author;
  final List<String>? lines;
  final int linecount;
  const PoetryTableData({
    required this.title,
    required this.author,
    this.lines,
    required this.linecount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['title'] = Variable<String>(title);
    map['author'] = Variable<String>(author);
    if (!nullToAbsent || lines != null) {
      map['lines'] = Variable<String>(
        $PoetryTableTable.$converterlinesn.toSql(lines),
      );
    }
    map['linecount'] = Variable<int>(linecount);
    return map;
  }

  PoetryTableCompanion toCompanion(bool nullToAbsent) {
    return PoetryTableCompanion(
      title: Value(title),
      author: Value(author),
      lines: lines == null && nullToAbsent
          ? const Value.absent()
          : Value(lines),
      linecount: Value(linecount),
    );
  }

  factory PoetryTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PoetryTableData(
      title: serializer.fromJson<String>(json['title']),
      author: serializer.fromJson<String>(json['author']),
      lines: serializer.fromJson<List<String>?>(json['lines']),
      linecount: serializer.fromJson<int>(json['linecount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'title': serializer.toJson<String>(title),
      'author': serializer.toJson<String>(author),
      'lines': serializer.toJson<List<String>?>(lines),
      'linecount': serializer.toJson<int>(linecount),
    };
  }

  PoetryTableData copyWith({
    String? title,
    String? author,
    Value<List<String>?> lines = const Value.absent(),
    int? linecount,
  }) => PoetryTableData(
    title: title ?? this.title,
    author: author ?? this.author,
    lines: lines.present ? lines.value : this.lines,
    linecount: linecount ?? this.linecount,
  );
  PoetryTableData copyWithCompanion(PoetryTableCompanion data) {
    return PoetryTableData(
      title: data.title.present ? data.title.value : this.title,
      author: data.author.present ? data.author.value : this.author,
      lines: data.lines.present ? data.lines.value : this.lines,
      linecount: data.linecount.present ? data.linecount.value : this.linecount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PoetryTableData(')
          ..write('title: $title, ')
          ..write('author: $author, ')
          ..write('lines: $lines, ')
          ..write('linecount: $linecount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(title, author, lines, linecount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PoetryTableData &&
          other.title == this.title &&
          other.author == this.author &&
          other.lines == this.lines &&
          other.linecount == this.linecount);
}

class PoetryTableCompanion extends UpdateCompanion<PoetryTableData> {
  final Value<String> title;
  final Value<String> author;
  final Value<List<String>?> lines;
  final Value<int> linecount;
  final Value<int> rowid;
  const PoetryTableCompanion({
    this.title = const Value.absent(),
    this.author = const Value.absent(),
    this.lines = const Value.absent(),
    this.linecount = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PoetryTableCompanion.insert({
    required String title,
    required String author,
    this.lines = const Value.absent(),
    required int linecount,
    this.rowid = const Value.absent(),
  }) : title = Value(title),
       author = Value(author),
       linecount = Value(linecount);
  static Insertable<PoetryTableData> custom({
    Expression<String>? title,
    Expression<String>? author,
    Expression<String>? lines,
    Expression<int>? linecount,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (title != null) 'title': title,
      if (author != null) 'author': author,
      if (lines != null) 'lines': lines,
      if (linecount != null) 'linecount': linecount,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PoetryTableCompanion copyWith({
    Value<String>? title,
    Value<String>? author,
    Value<List<String>?>? lines,
    Value<int>? linecount,
    Value<int>? rowid,
  }) {
    return PoetryTableCompanion(
      title: title ?? this.title,
      author: author ?? this.author,
      lines: lines ?? this.lines,
      linecount: linecount ?? this.linecount,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (author.present) {
      map['author'] = Variable<String>(author.value);
    }
    if (lines.present) {
      map['lines'] = Variable<String>(
        $PoetryTableTable.$converterlinesn.toSql(lines.value),
      );
    }
    if (linecount.present) {
      map['linecount'] = Variable<int>(linecount.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PoetryTableCompanion(')
          ..write('title: $title, ')
          ..write('author: $author, ')
          ..write('lines: $lines, ')
          ..write('linecount: $linecount, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReadingHistoryTableTable extends ReadingHistoryTable
    with TableInfo<$ReadingHistoryTableTable, ReadingHistoryTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReadingHistoryTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorMeta = const VerificationMeta('author');
  @override
  late final GeneratedColumn<String> author = GeneratedColumn<String>(
    'author',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>?, String> lines =
      GeneratedColumn<String>(
        'lines',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<List<String>?>(
        $ReadingHistoryTableTable.$converterlinesn,
      );
  static const VerificationMeta _linecountMeta = const VerificationMeta(
    'linecount',
  );
  @override
  late final GeneratedColumn<int> linecount = GeneratedColumn<int>(
    'linecount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _readAtMeta = const VerificationMeta('readAt');
  @override
  late final GeneratedColumn<DateTime> readAt = GeneratedColumn<DateTime>(
    'read_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    title,
    author,
    lines,
    linecount,
    readAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reading_history_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReadingHistoryTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('author')) {
      context.handle(
        _authorMeta,
        author.isAcceptableOrUnknown(data['author']!, _authorMeta),
      );
    } else if (isInserting) {
      context.missing(_authorMeta);
    }
    if (data.containsKey('linecount')) {
      context.handle(
        _linecountMeta,
        linecount.isAcceptableOrUnknown(data['linecount']!, _linecountMeta),
      );
    } else if (isInserting) {
      context.missing(_linecountMeta);
    }
    if (data.containsKey('read_at')) {
      context.handle(
        _readAtMeta,
        readAt.isAcceptableOrUnknown(data['read_at']!, _readAtMeta),
      );
    } else if (isInserting) {
      context.missing(_readAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {title, author};
  @override
  ReadingHistoryTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReadingHistoryTableData(
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      author: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author'],
      )!,
      lines: $ReadingHistoryTableTable.$converterlinesn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}lines'],
        ),
      ),
      linecount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}linecount'],
      )!,
      readAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}read_at'],
      )!,
    );
  }

  @override
  $ReadingHistoryTableTable createAlias(String alias) {
    return $ReadingHistoryTableTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converterlines =
      const ListToStringConverter();
  static TypeConverter<List<String>?, String?> $converterlinesn =
      NullAwareTypeConverter.wrap($converterlines);
}

class ReadingHistoryTableData extends DataClass
    implements Insertable<ReadingHistoryTableData> {
  final String title;
  final String author;
  final List<String>? lines;
  final int linecount;

  /// When it was last opened.
  final DateTime readAt;
  const ReadingHistoryTableData({
    required this.title,
    required this.author,
    this.lines,
    required this.linecount,
    required this.readAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['title'] = Variable<String>(title);
    map['author'] = Variable<String>(author);
    if (!nullToAbsent || lines != null) {
      map['lines'] = Variable<String>(
        $ReadingHistoryTableTable.$converterlinesn.toSql(lines),
      );
    }
    map['linecount'] = Variable<int>(linecount);
    map['read_at'] = Variable<DateTime>(readAt);
    return map;
  }

  ReadingHistoryTableCompanion toCompanion(bool nullToAbsent) {
    return ReadingHistoryTableCompanion(
      title: Value(title),
      author: Value(author),
      lines: lines == null && nullToAbsent
          ? const Value.absent()
          : Value(lines),
      linecount: Value(linecount),
      readAt: Value(readAt),
    );
  }

  factory ReadingHistoryTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReadingHistoryTableData(
      title: serializer.fromJson<String>(json['title']),
      author: serializer.fromJson<String>(json['author']),
      lines: serializer.fromJson<List<String>?>(json['lines']),
      linecount: serializer.fromJson<int>(json['linecount']),
      readAt: serializer.fromJson<DateTime>(json['readAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'title': serializer.toJson<String>(title),
      'author': serializer.toJson<String>(author),
      'lines': serializer.toJson<List<String>?>(lines),
      'linecount': serializer.toJson<int>(linecount),
      'readAt': serializer.toJson<DateTime>(readAt),
    };
  }

  ReadingHistoryTableData copyWith({
    String? title,
    String? author,
    Value<List<String>?> lines = const Value.absent(),
    int? linecount,
    DateTime? readAt,
  }) => ReadingHistoryTableData(
    title: title ?? this.title,
    author: author ?? this.author,
    lines: lines.present ? lines.value : this.lines,
    linecount: linecount ?? this.linecount,
    readAt: readAt ?? this.readAt,
  );
  ReadingHistoryTableData copyWithCompanion(ReadingHistoryTableCompanion data) {
    return ReadingHistoryTableData(
      title: data.title.present ? data.title.value : this.title,
      author: data.author.present ? data.author.value : this.author,
      lines: data.lines.present ? data.lines.value : this.lines,
      linecount: data.linecount.present ? data.linecount.value : this.linecount,
      readAt: data.readAt.present ? data.readAt.value : this.readAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReadingHistoryTableData(')
          ..write('title: $title, ')
          ..write('author: $author, ')
          ..write('lines: $lines, ')
          ..write('linecount: $linecount, ')
          ..write('readAt: $readAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(title, author, lines, linecount, readAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReadingHistoryTableData &&
          other.title == this.title &&
          other.author == this.author &&
          other.lines == this.lines &&
          other.linecount == this.linecount &&
          other.readAt == this.readAt);
}

class ReadingHistoryTableCompanion
    extends UpdateCompanion<ReadingHistoryTableData> {
  final Value<String> title;
  final Value<String> author;
  final Value<List<String>?> lines;
  final Value<int> linecount;
  final Value<DateTime> readAt;
  final Value<int> rowid;
  const ReadingHistoryTableCompanion({
    this.title = const Value.absent(),
    this.author = const Value.absent(),
    this.lines = const Value.absent(),
    this.linecount = const Value.absent(),
    this.readAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReadingHistoryTableCompanion.insert({
    required String title,
    required String author,
    this.lines = const Value.absent(),
    required int linecount,
    required DateTime readAt,
    this.rowid = const Value.absent(),
  }) : title = Value(title),
       author = Value(author),
       linecount = Value(linecount),
       readAt = Value(readAt);
  static Insertable<ReadingHistoryTableData> custom({
    Expression<String>? title,
    Expression<String>? author,
    Expression<String>? lines,
    Expression<int>? linecount,
    Expression<DateTime>? readAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (title != null) 'title': title,
      if (author != null) 'author': author,
      if (lines != null) 'lines': lines,
      if (linecount != null) 'linecount': linecount,
      if (readAt != null) 'read_at': readAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReadingHistoryTableCompanion copyWith({
    Value<String>? title,
    Value<String>? author,
    Value<List<String>?>? lines,
    Value<int>? linecount,
    Value<DateTime>? readAt,
    Value<int>? rowid,
  }) {
    return ReadingHistoryTableCompanion(
      title: title ?? this.title,
      author: author ?? this.author,
      lines: lines ?? this.lines,
      linecount: linecount ?? this.linecount,
      readAt: readAt ?? this.readAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (author.present) {
      map['author'] = Variable<String>(author.value);
    }
    if (lines.present) {
      map['lines'] = Variable<String>(
        $ReadingHistoryTableTable.$converterlinesn.toSql(lines.value),
      );
    }
    if (linecount.present) {
      map['linecount'] = Variable<int>(linecount.value);
    }
    if (readAt.present) {
      map['read_at'] = Variable<DateTime>(readAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReadingHistoryTableCompanion(')
          ..write('title: $title, ')
          ..write('author: $author, ')
          ..write('lines: $lines, ')
          ..write('linecount: $linecount, ')
          ..write('readAt: $readAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PoetryTableTable poetryTable = $PoetryTableTable(this);
  late final $ReadingHistoryTableTable readingHistoryTable =
      $ReadingHistoryTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    poetryTable,
    readingHistoryTable,
  ];
}

typedef $$PoetryTableTableCreateCompanionBuilder =
    PoetryTableCompanion Function({
      required String title,
      required String author,
      Value<List<String>?> lines,
      required int linecount,
      Value<int> rowid,
    });
typedef $$PoetryTableTableUpdateCompanionBuilder =
    PoetryTableCompanion Function({
      Value<String> title,
      Value<String> author,
      Value<List<String>?> lines,
      Value<int> linecount,
      Value<int> rowid,
    });

class $$PoetryTableTableFilterComposer
    extends Composer<_$AppDatabase, $PoetryTableTable> {
  $$PoetryTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>?, List<String>, String>
  get lines => $composableBuilder(
    column: $table.lines,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get linecount => $composableBuilder(
    column: $table.linecount,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PoetryTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PoetryTableTable> {
  $$PoetryTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lines => $composableBuilder(
    column: $table.lines,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get linecount => $composableBuilder(
    column: $table.linecount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PoetryTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PoetryTableTable> {
  $$PoetryTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get author =>
      $composableBuilder(column: $table.author, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>?, String> get lines =>
      $composableBuilder(column: $table.lines, builder: (column) => column);

  GeneratedColumn<int> get linecount =>
      $composableBuilder(column: $table.linecount, builder: (column) => column);
}

class $$PoetryTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PoetryTableTable,
          PoetryTableData,
          $$PoetryTableTableFilterComposer,
          $$PoetryTableTableOrderingComposer,
          $$PoetryTableTableAnnotationComposer,
          $$PoetryTableTableCreateCompanionBuilder,
          $$PoetryTableTableUpdateCompanionBuilder,
          (
            PoetryTableData,
            BaseReferences<_$AppDatabase, $PoetryTableTable, PoetryTableData>,
          ),
          PoetryTableData,
          PrefetchHooks Function()
        > {
  $$PoetryTableTableTableManager(_$AppDatabase db, $PoetryTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PoetryTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PoetryTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PoetryTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> title = const Value.absent(),
                Value<String> author = const Value.absent(),
                Value<List<String>?> lines = const Value.absent(),
                Value<int> linecount = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PoetryTableCompanion(
                title: title,
                author: author,
                lines: lines,
                linecount: linecount,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String title,
                required String author,
                Value<List<String>?> lines = const Value.absent(),
                required int linecount,
                Value<int> rowid = const Value.absent(),
              }) => PoetryTableCompanion.insert(
                title: title,
                author: author,
                lines: lines,
                linecount: linecount,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PoetryTableTable, PoetryTableData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PoetryTableTable,
                    PoetryTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PoetryTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PoetryTableTable,
      PoetryTableData,
      $$PoetryTableTableFilterComposer,
      $$PoetryTableTableOrderingComposer,
      $$PoetryTableTableAnnotationComposer,
      $$PoetryTableTableCreateCompanionBuilder,
      $$PoetryTableTableUpdateCompanionBuilder,
      (
        PoetryTableData,
        BaseReferences<_$AppDatabase, $PoetryTableTable, PoetryTableData>,
      ),
      PoetryTableData,
      PrefetchHooks Function()
    >;
typedef $$ReadingHistoryTableTableCreateCompanionBuilder =
    ReadingHistoryTableCompanion Function({
      required String title,
      required String author,
      Value<List<String>?> lines,
      required int linecount,
      required DateTime readAt,
      Value<int> rowid,
    });
typedef $$ReadingHistoryTableTableUpdateCompanionBuilder =
    ReadingHistoryTableCompanion Function({
      Value<String> title,
      Value<String> author,
      Value<List<String>?> lines,
      Value<int> linecount,
      Value<DateTime> readAt,
      Value<int> rowid,
    });

class $$ReadingHistoryTableTableFilterComposer
    extends Composer<_$AppDatabase, $ReadingHistoryTableTable> {
  $$ReadingHistoryTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>?, List<String>, String>
  get lines => $composableBuilder(
    column: $table.lines,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get linecount => $composableBuilder(
    column: $table.linecount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get readAt => $composableBuilder(
    column: $table.readAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReadingHistoryTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ReadingHistoryTableTable> {
  $$ReadingHistoryTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lines => $composableBuilder(
    column: $table.lines,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get linecount => $composableBuilder(
    column: $table.linecount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get readAt => $composableBuilder(
    column: $table.readAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReadingHistoryTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReadingHistoryTableTable> {
  $$ReadingHistoryTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get author =>
      $composableBuilder(column: $table.author, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>?, String> get lines =>
      $composableBuilder(column: $table.lines, builder: (column) => column);

  GeneratedColumn<int> get linecount =>
      $composableBuilder(column: $table.linecount, builder: (column) => column);

  GeneratedColumn<DateTime> get readAt =>
      $composableBuilder(column: $table.readAt, builder: (column) => column);
}

class $$ReadingHistoryTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReadingHistoryTableTable,
          ReadingHistoryTableData,
          $$ReadingHistoryTableTableFilterComposer,
          $$ReadingHistoryTableTableOrderingComposer,
          $$ReadingHistoryTableTableAnnotationComposer,
          $$ReadingHistoryTableTableCreateCompanionBuilder,
          $$ReadingHistoryTableTableUpdateCompanionBuilder,
          (
            ReadingHistoryTableData,
            BaseReferences<
              _$AppDatabase,
              $ReadingHistoryTableTable,
              ReadingHistoryTableData
            >,
          ),
          ReadingHistoryTableData,
          PrefetchHooks Function()
        > {
  $$ReadingHistoryTableTableTableManager(
    _$AppDatabase db,
    $ReadingHistoryTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReadingHistoryTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReadingHistoryTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ReadingHistoryTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> title = const Value.absent(),
                Value<String> author = const Value.absent(),
                Value<List<String>?> lines = const Value.absent(),
                Value<int> linecount = const Value.absent(),
                Value<DateTime> readAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReadingHistoryTableCompanion(
                title: title,
                author: author,
                lines: lines,
                linecount: linecount,
                readAt: readAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String title,
                required String author,
                Value<List<String>?> lines = const Value.absent(),
                required int linecount,
                required DateTime readAt,
                Value<int> rowid = const Value.absent(),
              }) => ReadingHistoryTableCompanion.insert(
                title: title,
                author: author,
                lines: lines,
                linecount: linecount,
                readAt: readAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ReadingHistoryTableTable,
                    ReadingHistoryTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ReadingHistoryTableTable,
                    ReadingHistoryTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReadingHistoryTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReadingHistoryTableTable,
      ReadingHistoryTableData,
      $$ReadingHistoryTableTableFilterComposer,
      $$ReadingHistoryTableTableOrderingComposer,
      $$ReadingHistoryTableTableAnnotationComposer,
      $$ReadingHistoryTableTableCreateCompanionBuilder,
      $$ReadingHistoryTableTableUpdateCompanionBuilder,
      (
        ReadingHistoryTableData,
        BaseReferences<
          _$AppDatabase,
          $ReadingHistoryTableTable,
          ReadingHistoryTableData
        >,
      ),
      ReadingHistoryTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PoetryTableTableTableManager get poetryTable =>
      $$PoetryTableTableTableManager(_db, _db.poetryTable);
  $$ReadingHistoryTableTableTableManager get readingHistoryTable =>
      $$ReadingHistoryTableTableTableManager(_db, _db.readingHistoryTable);
}

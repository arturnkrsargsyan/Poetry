import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poetro_app/data/local/app_database.dart';
import 'package:poetro_app/data/repositories/reading_history_repository_impl.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/entities/read_poem_entity.dart';
import 'package:poetro_app/domain/repositories/reading_history_repository.dart';
import 'package:poetro_app/presentation/reading_history/widgets/history_sections.dart';

PoemEntity _poem(String title, [String author = 'Poet']) =>
    PoemEntity(title: title, author: author, lines: const ['a'], linecount: 1);

void main() {
  group('history rules, on a real in-memory database', () {
    late AppDatabase db;
    late ReadingHistoryRepositoryImpl repo;

    setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);
    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      repo = ReadingHistoryRepositoryImpl(db);
    });
    tearDown(() => db.close());

    Future<List<ReadPoemEntity>> history() async =>
        (await repo.watchAll().first).getOrElse((e) => throw e);

    test('reading a poem again moves it to the top, no duplicate', () async {
      final start = DateTime(2026, 12, 1);
      await repo.record(_poem('A'), readAt: start);
      await repo.record(
        _poem('B'),
        readAt: start.add(const Duration(hours: 1)),
      );
      await repo.record(
        _poem('A'),
        readAt: start.add(const Duration(hours: 2)),
      );

      expect([for (final e in await history()) e.poem.title], ['A', 'B']);
    });

    test('same title by another poet is a different poem', () async {
      await repo.record(_poem('Ozymandias', 'Shelley'));
      await repo.record(_poem('Ozymandias', 'Horace Smith'));
      expect(await history(), hasLength(2));
    });

    test(
      'keeps only the newest ${IReadingHistoryRepository.maxPoems}',
      () async {
        final start = DateTime(2026);
        for (var i = 0; i < IReadingHistoryRepository.maxPoems + 5; i++) {
          await repo.record(
            _poem('$i'),
            readAt: start.add(Duration(minutes: i)),
          );
        }
        final titles = [for (final e in await history()) e.poem.title];

        expect(titles, hasLength(IReadingHistoryRepository.maxPoems));
        expect(titles.first, '${IReadingHistoryRepository.maxPoems + 4}');
        expect(titles, isNot(contains('4')));
      },
    );

    test('remove takes one poem out; clear empties it', () async {
      await repo.record(_poem('A'));
      await repo.record(_poem('B'));

      await repo.remove(_poem('A'));
      expect([for (final e in await history()) e.poem.title], ['B']);

      await repo.clear();
      expect(await history(), isEmpty);
    });

    test('putting a removed poem back keeps its old time (undo)', () async {
      final then = DateTime(2026, 11, 30, 9, 15);
      await repo.record(_poem('A'), readAt: then);
      await repo.remove(_poem('A'));
      await repo.record(_poem('A'), readAt: then);

      expect((await history()).single.readAt, then);
    });
  });

  test(
    'upgrading a version 1 database adds history, keeps favorites',
    () async {
      // What phones have today: favorites only, schema version 1.
      final db = AppDatabase.forTesting(
        NativeDatabase.memory(
          setup: (raw) => raw
            ..execute(
              'CREATE TABLE poetry_table (title TEXT NOT NULL, '
              'author TEXT NOT NULL, lines TEXT NULL, '
              'linecount INTEGER NOT NULL);',
            )
            ..execute(
              "INSERT INTO poetry_table VALUES ('Liked', 'Poet', '[]', 1);",
            )
            ..execute('PRAGMA user_version = 1;'),
        ),
      );
      addTearDown(db.close);

      final repo = ReadingHistoryRepositoryImpl(db);
      await repo.record(_poem('Read'));

      final favorites = await db.select(db.poetryTable).get();
      expect([for (final f in favorites) f.title], ['Liked']);
      final history = (await repo.watchAll().first).getOrElse((e) => throw e);
      expect([for (final e in history) e.poem.title], ['Read']);
    },
  );

  group('headings count calendar days', () {
    final now = DateTime(2026, 12, 4, 0, 30);

    test('earlier today', () {
      expect(
        HistorySection.of(DateTime(2026, 12, 4, 0, 1), now),
        HistorySection.today,
      );
    });
    test('late last night is yesterday, though under an hour ago', () {
      expect(
        HistorySection.of(DateTime(2026, 12, 3, 23, 59), now),
        HistorySection.yesterday,
      );
    });
    test('within the week', () {
      expect(
        HistorySection.of(DateTime(2026, 11, 29), now),
        HistorySection.thisWeek,
      );
    });
    test('older', () {
      expect(
        HistorySection.of(DateTime(2026, 11, 20), now),
        HistorySection.earlier,
      );
    });
  });
}

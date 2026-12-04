import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/reading_settings/reading_settings_fetcher/reading_settings_fetcher_cubit.dart';
import 'package:poetro_app/app/reading_settings/reading_settings_performer/reading_settings_performer_bloc.dart';
import 'package:poetro_app/data/repositories/reading_settings_repository_impl.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/domain/entities/reading_settings_entity.dart';
import 'package:poetro_app/presentation/reading_settings/poem_text_style.dart';
import 'package:poetro_app/presentation/reading_settings/reading_settings_page.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

ReadingSettingsRepositoryImpl _repo([Map<String, Object> stored = const {}]) {
  SharedPreferencesAsyncPlatform.instance =
      InMemorySharedPreferencesAsync.withData({...stored});
  return ReadingSettingsRepositoryImpl(SharedPreferencesAsync());
}

Future<ReadingSettingsEntity> _first(
  ReadingSettingsRepositoryImpl repo,
) async => (await repo.watch().first).getOrElse((e) => throw e);

void main() {
  test('first launch: the defaults', () async {
    expect(await _first(_repo()), ReadingSettingsEntity.defaults);
  });

  test('saved settings come back on the next launch', () async {
    const chosen = ReadingSettingsEntity(
      textScale: 1.2,
      lineSpacing: LineSpacing.relaxed,
      font: PoemFont.sans,
    );
    await _repo().save(chosen);

    // Same stored data, fresh repository: like reopening the app.
    final reopened = ReadingSettingsRepositoryImpl(SharedPreferencesAsync());
    expect(await _first(reopened), chosen);
  });

  test('watchers see each save live', () async {
    final repo = _repo();
    final seen = <ReadingSettingsEntity>[];
    final sub = repo.watch().listen((r) => r.map(seen.add));
    await pumpEventQueue();

    await repo.save(const ReadingSettingsEntity(font: PoemFont.sans));
    await pumpEventQueue();

    expect(seen.map((s) => s.font), [PoemFont.serif, PoemFont.sans]);
    await sub.cancel();
  });

  test('broken stored values fall back to defaults', () async {
    final repo = _repo({
      'reading.textScale': 9.0,
      'reading.lineSpacing': 'huge',
      'reading.font': 'comic',
    });
    final settings = await _first(repo);

    expect(settings.textScale, ReadingSettingsEntity.maxTextScale);
    expect(settings.lineSpacing, LineSpacing.normal);
    expect(settings.font, PoemFont.serif);
  });

  test('settings shape the poem line', () {
    const settings = ReadingSettingsEntity(
      textScale: 1.2,
      lineSpacing: LineSpacing.compact,
      font: PoemFont.sans,
    );
    final style = settings.poemLineStyle;

    expect(style.fontFamily, AppTypography.sans);
    expect(
      style.fontSize,
      closeTo(AppTypography.poemLine.fontSize! * 1.2, 0.001),
    );
    expect(style.height, 1.4);
  });

  group('ReadingSettingsPerformerBloc', () {
    Future<ReadingSettingsEntity> after(
      List<ReadingSettingsPerformerEvent> events,
    ) async {
      final repo = _repo();
      final bloc = ReadingSettingsPerformerBloc(repo);
      events.forEach(bloc.add);
      await bloc.close(); // Waits for every event to finish.
      return _first(repo);
    }

    test('each control changes only its own setting', () async {
      expect(
        await after([
          const ReadingSettingsPerformerEvent.fontChanged(PoemFont.sans),
        ]),
        const ReadingSettingsEntity(font: PoemFont.sans),
      );
    });

    test('quick changes back to back all survive', () async {
      expect(
        await after([
          const ReadingSettingsPerformerEvent.textScaleChanged(1.2),
          const ReadingSettingsPerformerEvent.lineSpacingChanged(
            LineSpacing.relaxed,
          ),
          const ReadingSettingsPerformerEvent.fontChanged(PoemFont.sans),
        ]),
        const ReadingSettingsEntity(
          textScale: 1.2,
          lineSpacing: LineSpacing.relaxed,
          font: PoemFont.sans,
        ),
      );
    });

    test('size snaps to whole percents and stays in range', () async {
      final snapped = await after([
        const ReadingSettingsPerformerEvent.textScaleChanged(1.0499999),
      ]);
      expect(snapped.textScale, 1.05);

      final capped = await after([
        const ReadingSettingsPerformerEvent.textScaleChanged(3),
      ]);
      expect(capped.textScale, ReadingSettingsEntity.maxTextScale);
    });

    test('reset brings back the defaults', () async {
      expect(
        await after([
          const ReadingSettingsPerformerEvent.fontChanged(PoemFont.sans),
          const ReadingSettingsPerformerEvent.reset(),
        ]),
        ReadingSettingsEntity.defaults,
      );
    });
  });

  testWidgets('tapping a choice updates the preview and offers reset', (
    tester,
  ) async {
    final repo = _repo();
    if (getIt.isRegistered<ReadingSettingsPerformerBloc>()) {
      getIt.unregister<ReadingSettingsPerformerBloc>();
    }
    getIt.registerFactory(() => ReadingSettingsPerformerBloc(repo));

    await tester.pumpWidget(
      BlocProvider(
        create: (_) => ReadingSettingsFetcherCubit(repo)..fetch(),
        child: const MaterialApp(home: ReadingSettingsPage()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Reset to default').hitTestable(), findsNothing);

    await tester.tap(find.text('Sans'));
    await tester.pumpAndSettle();

    // The style nearest the sample stanza.
    final preview = tester.widget<AnimatedDefaultTextStyle>(
      find
          .ancestor(
            of: find.text('Hope is the thing with feathers'),
            matching: find.byType(AnimatedDefaultTextStyle),
          )
          .first,
    );
    expect(preview.style.fontFamily, AppTypography.sans);
    expect(find.text('Reset to default').hitTestable(), findsOneWidget);

    await tester.tap(find.text('Reset to default'));
    await tester.pumpAndSettle();
    expect(find.text('Reset to default').hitTestable(), findsNothing);
  });
}

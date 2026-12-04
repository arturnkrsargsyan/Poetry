import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/favorite_poems/favorite_poems_fetcher/favorite_poems_fetcher_cubit.dart';
import 'package:poetro_app/domain/core/api_response.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/repositories/favorite_poem_repository.dart';
import 'package:poetro_app/presentation/widgets/poem_preview_item.dart';

class _FakeRepository implements IFavoritePoemRepository {
  final List<PoemEntity> favorites;

  _FakeRepository(this.favorites);

  @override
  Stream<ApiResponse<List<PoemEntity>>> watchAll() =>
      Stream.value(right(favorites));

  @override
  Future<ApiResponse<Unit>> add(PoemEntity poem) async => right(unit);

  @override
  Future<ApiResponse<Unit>> remove(PoemEntity poem) async => right(unit);

  @override
  Future<ApiResponse<Unit>> update(PoemEntity poem) async => right(unit);
}

void main() {
  const poem = PoemEntity(
    title: 'Ozymandias',
    author: 'Percy Bysshe Shelley',
    lines: ['I met a traveller from an antique land'],
    linecount: 1,
  );

  Future<void> pumpCard(WidgetTester tester, List<PoemEntity> liked) async {
    await tester.pumpWidget(
      BlocProvider(
        create: (_) =>
            FavoritePoemsFetcherCubit(_FakeRepository(liked))..fetch(),
        child: const MaterialApp(
          home: Scaffold(body: PoemPreviewItem(poem: poem)),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('PoemPreviewItem shows title and author', (tester) async {
    await pumpCard(tester, const []);

    expect(find.text('Ozymandias'), findsOneWidget);
    expect(find.text('Percy Bysshe Shelley'), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsNothing);
  });

  testWidgets('a liked poem shows the heart', (tester) async {
    await pumpCard(tester, const [poem]);

    expect(find.byIcon(Icons.favorite), findsOneWidget);
  });
}

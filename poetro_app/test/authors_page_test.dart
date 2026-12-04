import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/authors/authors_fetcher/authors_fetcher_cubit.dart';
import 'package:poetro_app/data/remote/api_endpoints.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/domain/core/api_response.dart';
import 'package:poetro_app/domain/repositories/poem_repository.dart';
import 'package:poetro_app/presentation/authors/authors_page.dart';

class _FakeRepository implements IPoemRepository {
  @override
  Future<ApiResponse<List<String>>> getAuthors() async =>
      right(['William Blake', 'Anne Bronte', 'Alexander Pope']);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('author poems use an exact, encoded name', () {
    expect(
      ApiEndpoints.authorPoems('Emily Dickinson'),
      '/author/Emily%20Dickinson:abs',
    );
  });

  testWidgets('authors are sorted and grouped by first letter', (tester) async {
    if (getIt.isRegistered<AuthorsFetcherCubit>()) {
      getIt.unregister<AuthorsFetcherCubit>();
    }
    getIt.registerFactory(() => AuthorsFetcherCubit(_FakeRepository()));

    await tester.pumpWidget(const MaterialApp(home: AuthorsPage()));
    await tester.pumpAndSettle();

    expect(find.text('A'), findsOneWidget);
    expect(find.text('W'), findsOneWidget);
    final pope = tester.getTopLeft(find.text('Alexander Pope')).dy;
    final bronte = tester.getTopLeft(find.text('Anne Bronte')).dy;
    final blake = tester.getTopLeft(find.text('William Blake')).dy;
    expect(pope < bronte && bronte < blake, isTrue);
  });
}

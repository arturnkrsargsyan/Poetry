import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/presentation/widgets/poem_preview_item.dart';

void main() {
  testWidgets('PoemPreviewItem shows title and author', (tester) async {
    const poem = PoemEntity(
      title: 'Ozymandias',
      author: 'Percy Bysshe Shelley',
      lines: ['I met a traveller from an antique land'],
      linecount: 1,
    );

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: PoemPreviewItem(poem: poem)),
      ),
    );

    expect(find.text('Ozymandias'), findsOneWidget);
    expect(find.text('Percy Bysshe Shelley'), findsOneWidget);
  });
}

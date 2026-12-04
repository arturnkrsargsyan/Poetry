import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/router/app_routes.dart';
import 'package:poetro_app/presentation/widgets/card_sliver_list.dart';

/// Poets A–Z: a letter, then that letter's poets in one card.
///
/// Every letter is its own lazy sliver, so a row is built only when it
/// scrolls into view. Building a whole letter at once is what caused the
/// hitch each time a new letter appeared.
class AuthorsList extends StatelessWidget {
  final List<String> authors;

  const AuthorsList({super.key, required this.authors});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        for (final (letter, names) in _groupByLetter(authors)) ...[
          CardSectionLabel(letter),
          CardSliverList(
            itemCount: names.length,
            itemBuilder: (context, index, corners) => CardListRow(
              title: names[index],
              corners: corners,
              onTap: () => context.push(
                AppRoutes.authorPoems.fullPath,
                extra: names[index],
              ),
            ),
          ),
        ],
        const SliverPadding(padding: EdgeInsets.only(bottom: 32)),
      ],
    );
  }

  /// Sorted names split into (letter, names) runs.
  static List<(String, List<String>)> _groupByLetter(List<String> authors) {
    final sorted = [...authors]
      ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    final groups = <(String, List<String>)>[];
    for (final author in sorted) {
      final letter = author.isEmpty ? '#' : author[0].toUpperCase();
      if (groups.isEmpty || groups.last.$1 != letter) {
        groups.add((letter, []));
      }
      groups.last.$2.add(author);
    }
    return groups;
  }
}

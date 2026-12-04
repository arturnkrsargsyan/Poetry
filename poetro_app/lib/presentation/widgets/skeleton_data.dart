import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/domain/entities/poem_summary_entity.dart';
import 'package:poetro_app/domain/entities/read_poem_entity.dart';

/// Stand-in content shown under [Skeletonizer] while the real data loads.
/// Skeletonizer draws grey shapes in the layout of the real widgets, so the
/// placeholder always matches the real screen. The text itself is never seen.
abstract final class SkeletonData {
  static const poem = PoemEntity(
    title: 'A poem title of fair length',
    author: 'Poet of the library',
    lines: [
      'The opening line of the poem runs along',
      'and a second line follows it',
    ],
    linecount: 14,
  );

  static const poems = [poem, poem, poem, poem];

  /// Read "today" whenever the skeleton shows, so one heading appears.
  static List<ReadPoemEntity> get readPoems => [
    for (final summary in summaries)
      ReadPoemEntity(
        poem: PoemEntity(
          title: summary.title,
          author: summary.author,
          lines: const [],
          linecount: summary.linecount,
        ),
        readAt: DateTime.now(),
      ),
  ];

  static const summaries = [
    PoemSummaryEntity(
      title: 'A title of fair length',
      author: 'Poet',
      linecount: 14,
    ),
    PoemSummaryEntity(
      title: 'Short title',
      author: 'A longer poet name',
      linecount: 8,
    ),
    PoemSummaryEntity(
      title: 'A rather longer poem title here',
      author: 'Poet name',
      linecount: 24,
    ),
    PoemSummaryEntity(title: 'Another title', author: 'Poet', linecount: 16),
    PoemSummaryEntity(
      title: 'A title of fair length',
      author: 'Poet name',
      linecount: 12,
    ),
  ];

  /// Names of mixed lengths across a few letters, so the list looks real.
  static const authors = [
    'Alexander Pope',
    'Anne Bradstreet',
    'Algernon Charles Swinburne',
    'Ben Jonson',
    'Bret Harte',
    'Charles Kingsley',
    'Christina Rossetti',
    'Charlotte Bronte',
    'Christopher Marlowe',
  ];
}

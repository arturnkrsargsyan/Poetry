class PoemEntity {
  final String title;
  final String author;
  final List<String> lines;
  final int linecount;

  const PoemEntity({
    required this.title,
    required this.author,
    required this.lines,
    required this.linecount,
  });

  /// Identifies the poem. The API gives poems no id, and titles repeat
  /// across authors, so title and author together.
  String get key => '$author|$title';
}

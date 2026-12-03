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
}

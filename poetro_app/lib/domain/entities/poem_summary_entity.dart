/// Just enough of a poem to list it: what a search returns. Open it to get
/// the whole [PoemEntity].
class PoemSummaryEntity {
  final String title;
  final String author;
  final int linecount;

  const PoemSummaryEntity({
    required this.title,
    required this.author,
    required this.linecount,
  });

  /// Same identity as [PoemEntity.key].
  String get key => '$author|$title';
}

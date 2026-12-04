/// PoetryDB endpoints, relative to [baseUrl].
class ApiEndpoints {
  const ApiEndpoints._();

  static const String baseUrl = 'https://poetrydb.org';

  static const String allAuthors = '/author';
  static const String allPoems = '/title';

  /// Every poem by exactly [author] (`:abs` turns off partial matching).
  static String authorPoems(String author) =>
      '/author/${Uri.encodeComponent(author)}:abs';

  /// Poems titled exactly [title]; usually one, sometimes one per author.
  static String poemsTitled(String title) =>
      '$allPoems/${Uri.encodeComponent(title)}:abs';

  /// Up to [limit] poems whose title contains [query]: title, author and
  /// line count only.
  static String searchTitles(String query, int limit) =>
      '/title,poemcount/${Uri.encodeComponent(query)};$limit$_summaryFields';

  /// Up to [limit] poems with a line containing [query]: title, author and
  /// line count only.
  static String searchLines(String query, int limit) =>
      '/lines,poemcount/${Uri.encodeComponent(query)};$limit$_summaryFields';

  static const _summaryFields = '/title,author,linecount';
  static String randomSequence(int count) => '$allPoems,random/;$count';
  static String poemByPoemCount(int count) => '$allPoems,poemcount/;$count';
}

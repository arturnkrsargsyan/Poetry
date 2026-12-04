/// PoetryDB endpoints, relative to [baseUrl].
class ApiEndpoints {
  const ApiEndpoints._();

  static const String baseUrl = 'https://poetrydb.org';

  static const String allAuthors = '/author';
  static const String allPoems = '/title';

  /// Every poem by exactly [author] (`:abs` turns off partial matching).
  static String authorPoems(String author) =>
      '/author/${Uri.encodeComponent(author)}:abs';
  static String poem(String title) => '$allPoems/$title';
  static String poemByKeyword(String title) => '$allPoems,title/$title';
  static String randomSequence(int count) => '$allPoems,random/;$count';
  static String poemByPoemCount(int count) => '$allPoems,poemcount/;$count';
}

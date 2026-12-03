/// PoetryDB endpoints, relative to [baseUrl].
class ApiEndpoints {
  const ApiEndpoints._();

  static const String baseUrl = 'https://poetrydb.org';

  static const String allAuthors = '/author';
  static const String allPoems = '/title';

  static String authorPoems(String author) => '/author/$author';
  static String poem(String title) => '$allPoems/$title';
  static String poemByKeyword(String title) => '$allPoems,title/$title';
  static String randomSequence(int count) => '$allPoems,random/;$count';
  static String poemByPoemCount(int count) => '$allPoems,poemcount/;$count';
}

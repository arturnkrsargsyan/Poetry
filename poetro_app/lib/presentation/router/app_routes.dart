enum AppRoutes {
  home('/', '/'),
  poemDetails('poetry', '/poetry'),
  favoritePoems('/favorites', '/favorites'),
  authors('/authors', '/authors'),
  search('/search', '/search'),
  readingHistory('/history', '/history'),
  readingSettings('/reading-settings', '/reading-settings'),
  authorPoems('poems', '/authors/poems');

  final String path;
  final String fullPath;

  const AppRoutes(this.path, this.fullPath);
}

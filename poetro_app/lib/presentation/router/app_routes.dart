enum AppRoutes {
  home('/', '/'),
  poemDetails('poetry', '/poetry'),
  favoritePoems('/favorites', '/favorites'),
  authors('/authors', '/authors'),
  authorPoems('poems', '/authors/poems');

  final String path;
  final String fullPath;

  const AppRoutes(this.path, this.fullPath);
}

enum AppRoutes {
  home('/', '/'),
  poemDetails('poetry', '/poetry'),
  favoritePoems('/favorites', '/favorites');

  final String path;
  final String fullPath;

  const AppRoutes(this.path, this.fullPath);
}

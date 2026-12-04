import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/drawer/widgets/app_version_label.dart';
import 'package:poetro_app/presentation/drawer/widgets/drawer_header.dart';
import 'package:poetro_app/presentation/drawer/widgets/drawer_tile.dart';
import 'package:poetro_app/presentation/router/app_routes.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            const Expanded(child: _Items()),
            // Pinned to the bottom, below the items.
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: AppVersionLabel(),
            ),
          ],
        ),
      ),
    );
  }
}

class _Items extends StatelessWidget {
  const _Items();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      children: [
        const AppDrawerHeader(),
        const Divider(),
        const SizedBox(height: 8),
        DrawerTile(
          icon: Icons.search,
          name: 'Search',
          onTap: () => context..push(AppRoutes.search.fullPath),
        ),
        DrawerTile(
          icon: Icons.people_alt_outlined,
          name: 'Authors',
          onTap: () => context
            ..pop()
            ..push(AppRoutes.authors.fullPath),
        ),
        DrawerTile(
          icon: Icons.history,
          name: 'Recently read',
          onTap: () => context
            ..pop()
            ..push(AppRoutes.readingHistory.fullPath),
        ),
        DrawerTile(
          icon: Icons.text_fields,
          name: 'Reading settings',
          onTap: () => context
            ..pop()
            ..push(AppRoutes.readingSettings.fullPath),
        ),
        DrawerTile(
          icon: Icons.auto_stories_outlined,
          name: 'Read a random poem',
          onTap: () => context
            ..pop()
            ..push(AppRoutes.poemDetails.fullPath),
        ),
      ],
    );
  }
}

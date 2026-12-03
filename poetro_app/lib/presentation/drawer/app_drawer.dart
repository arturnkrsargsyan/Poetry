import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/drawer/widgets/drawer_header.dart';
import 'package:poetro_app/presentation/drawer/widgets/drawer_tile.dart';
import 'package:poetro_app/presentation/router/app_routes.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          children: [
            const AppDrawerHeader(),
            const Divider(),
            const SizedBox(height: 8),
            DrawerTile(
              icon: Icons.favorite_border,
              iconColor: AppColors.plum,
              name: 'Favorite poems',
              onTap: () => context
                ..pop()
                ..push(AppRoutes.favoritePoems.fullPath),
            ),
            DrawerTile(
              icon: Icons.auto_stories_outlined,
              name: 'Read a random poem',
              onTap: () => context
                ..pop()
                ..push(AppRoutes.poemDetails.fullPath),
            ),
          ],
        ),
      ),
    );
  }
}

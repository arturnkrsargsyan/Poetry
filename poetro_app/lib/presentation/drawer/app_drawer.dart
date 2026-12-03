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
      backgroundColor: AppColors.primaryColor,
      child: ListView(
        children: [
          const AppDrawerHeader(),
          const Divider(color: AppColors.highlightColor, height: 1),
          DrawerTile(
            name: 'My Favorite List',
            onTap: () => context.push(AppRoutes.favoritePoems.fullPath),
          ),
          const Divider(color: AppColors.highlightColor, height: 1),
          DrawerTile(
            name: 'Read random poetry',
            onTap: () => context.go(AppRoutes.poemDetails.fullPath),
          ),
          const Divider(color: AppColors.highlightColor, height: 1),
        ],
      ),
    );
  }
}

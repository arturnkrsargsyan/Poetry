import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';

class DrawerTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String name;
  final VoidCallback onTap;

  const DrawerTile({
    super.key,
    required this.icon,
    required this.name,
    required this.onTap,
    this.iconColor = AppColors.bookcloth,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(
        name,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      onTap: onTap,
    );
  }
}

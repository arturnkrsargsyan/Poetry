import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';

class DrawerTile extends StatelessWidget {
  final String name;
  final VoidCallback onTap;

  const DrawerTile({super.key, required this.name, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height / 14,
        child: DecoratedBox(
          decoration: const BoxDecoration(color: AppColors.primaryColor),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(children: [Text(name)]),
          ),
        ),
      ),
    );
  }
}

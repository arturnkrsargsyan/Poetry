import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/domain/entities/poetry_entity.dart';
import 'package:poetro_app/presentation/router/app_routes.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';

/// A card with a poem's title and author that opens the poem on tap.
class PoemPreviewItem extends StatelessWidget {
  final PoetryEntity poem;

  const PoemPreviewItem({super.key, required this.poem});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.primaryColor.withValues(alpha: 0.2),
      child: ListTile(
        title: Text(poem.title),
        subtitle: Text(poem.author),
        onTap: () => context.push(AppRoutes.poemDetails.fullPath, extra: poem),
      ),
    );
  }
}

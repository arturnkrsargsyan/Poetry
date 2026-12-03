import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';

class AppDrawerHeader extends StatelessWidget {
  const AppDrawerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(12, 24, 12, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Poetro', style: AppTypography.wordmark),
          SizedBox(height: 4),
          Text('Classic poems, one at a time.', style: AppTypography.author),
        ],
      ),
    );
  }
}

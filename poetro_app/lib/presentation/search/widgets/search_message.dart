import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';

/// A quiet centered note: what to type, or that nothing matched.
class SearchMessage extends StatelessWidget {
  final String title;
  final String body;

  const SearchMessage({super.key, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    // Full width, whatever the parent's alignment, so the text centers.
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(32, 56, 32, 24),
        child: Column(
          children: [
            Text(
              title,
              style: AppTypography.poemTitle,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              body,
              style: AppTypography.author,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

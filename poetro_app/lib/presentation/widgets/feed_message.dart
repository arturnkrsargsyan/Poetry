import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';

/// Full-width message for an empty or failed list, or a hint, with an
/// optional action button.
class FeedMessage extends StatelessWidget {
  final String title;
  final String body;
  final String? actionLabel;
  final VoidCallback? onAction;

  const FeedMessage({
    super.key,
    required this.title,
    required this.body,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    // Full width, whatever the parent's alignment, so the text centers.
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 64, 24, 24),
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
            if (actionLabel case final label?) ...[
              const SizedBox(height: 24),
              FilledButton(onPressed: onAction, child: Text(label)),
            ],
          ],
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';

/// Full-width message for an empty or failed feed, with one action.
class HomeFeedMessage extends StatelessWidget {
  final String title;
  final String body;
  final String actionLabel;
  final VoidCallback onAction;

  const HomeFeedMessage({
    super.key,
    required this.title,
    required this.body,
    required this.actionLabel,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 64, 24, 24),
      child: Column(
        children: [
          Text(
            title,
            style: AppTypography.poemTitle,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(body, style: AppTypography.author, textAlign: TextAlign.center),
          const SizedBox(height: 24),
          FilledButton(onPressed: onAction, child: Text(actionLabel)),
        ],
      ),
    );
  }
}

import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';

/// Frosted-glass fill for an app bar's `flexibleSpace`: blurs whatever
/// scrolls underneath and lays a translucent paper tint over it, so content
/// stays faintly visible. Give the app bar a transparent background.
class FrostedBarBackground extends StatelessWidget {
  const FrostedBarBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Stack(
        fit: StackFit.expand,
        children: [
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: const SizedBox.expand(),
          ),
          ColoredBox(color: AppColors.paper.withValues(alpha: 0.55)),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';
import 'package:poetro_app/presentation/toast/toast.dart';
import 'package:poetro_app/presentation/toast/toast_manager.dart';

/// The look of one toast: soft tinted card, type icon, message, and an
/// optional action word on the right.
class ToastCard extends StatelessWidget {
  final Toast toast;

  const ToastCard({super.key, required this.toast});

  @override
  Widget build(BuildContext context) {
    final (background, border, accent, icon) = switch (toast.type) {
      ToastType.success => (
        AppColors.successTint,
        AppColors.successBorder,
        AppColors.successAccent,
        Icons.check_circle_outline_rounded,
      ),
      ToastType.error => (
        AppColors.errorTint,
        AppColors.errorBorder,
        AppColors.error,
        Icons.error_outline_rounded,
      ),
      ToastType.info => (
        AppColors.infoTint,
        AppColors.infoBorder,
        AppColors.infoAccent,
        Icons.info_outline_rounded,
      ),
    };

    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 12, 16, 12),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: border),
          boxShadow: [
            BoxShadow(
              color: AppColors.ink.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: accent, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                toast.message,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: AppTypography.sans,
                  fontSize: 14.5,
                  height: 1.35,
                  fontWeight: FontWeight.w500,
                  color: AppColors.ink,
                ),
              ),
            ),
            if (toast.action case final action?)
              _ActionText(
                action: action,
                color: accent,
                onTap: () {
                  action.onPressed();
                  toasts.dismiss(toast.id);
                },
              ),
          ],
        ),
      ),
    );
  }
}

/// Just the word, tappable: no ink, no hover, no button chrome. The padding
/// widens the touch area without moving the text.
class _ActionText extends StatelessWidget {
  final ToastAction action;
  final Color color;
  final VoidCallback onTap;

  const _ActionText({
    required this.action,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 2, 8),
          child: Text(
            action.label,
            style: TextStyle(
              fontFamily: AppTypography.sans,
              fontSize: 14.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}

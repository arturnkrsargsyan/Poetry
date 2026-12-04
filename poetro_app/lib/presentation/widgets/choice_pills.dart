import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';

/// Pick one of a few options: a row of pills, the chosen one tinted.
/// Plain taps, no ripple.
class ChoicePills<T> extends StatelessWidget {
  /// Each option's value and label, in order.
  final List<(T, String)> options;
  final T selected;
  final ValueChanged<T> onChanged;

  /// Lets an option show its label in its own style, e.g. a font choice.
  final String? Function(T value)? fontFamilyOf;

  const ChoicePills({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
    this.fontFamilyOf,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final (value, label) in options)
          _Pill(
            label: label,
            fontFamily: fontFamilyOf?.call(value) ?? AppTypography.sans,
            selected: value == selected,
            onTap: () => onChanged(value),
          ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  final String label;
  final String fontFamily;
  final bool selected;
  final VoidCallback onTap;

  const _Pill({
    required this.label,
    required this.fontFamily,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: selected ? AppColors.bookclothTint : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected ? AppColors.bookclothTint : AppColors.hairline,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontFamily: fontFamily,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: selected ? AppColors.bookcloth : AppColors.slate,
            ),
          ),
        ),
      ),
    );
  }
}

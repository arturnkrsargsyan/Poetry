import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/search/poem_search_fetcher/poem_search_fetcher_cubit.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';

/// "Titles | Lines": what the search looks in.
class SearchModeSwitch extends StatelessWidget {
  final PoemSearchMode mode;
  final ValueChanged<PoemSearchMode> onChanged;

  const SearchModeSwitch({
    super.key,
    required this.mode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _Option(
          label: 'Titles',
          selected: mode == PoemSearchMode.titles,
          onTap: () => onChanged(PoemSearchMode.titles),
        ),
        const SizedBox(width: 8),
        _Option(
          label: 'Lines',
          selected: mode == PoemSearchMode.lines,
          onTap: () => onChanged(PoemSearchMode.lines),
        ),
      ],
    );
  }
}

/// A pill: tinted when selected, plain text otherwise. No ripple.
class _Option extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _Option({
    required this.label,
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
              fontFamily: AppTypography.sans,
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

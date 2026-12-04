import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/reading_settings/reading_settings_fetcher/reading_settings_fetcher_cubit.dart';
import 'package:poetro_app/app/reading_settings/reading_settings_performer/reading_settings_performer_bloc.dart';
import 'package:poetro_app/domain/entities/reading_settings_entity.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';
import 'package:poetro_app/presentation/widgets/choice_pills.dart';

/// Text size, line spacing and poem font. Every change is saved at once
/// and shows on the poem right away. Used by the sheet and the page.
///
/// Needs a [ReadingSettingsPerformerBloc] above it.
class ReadingSettingsControls extends StatelessWidget {
  const ReadingSettingsControls({super.key});

  /// 5% steps between the min and max size.
  static final _sizeSteps =
      ((ReadingSettingsEntity.maxTextScale -
                  ReadingSettingsEntity.minTextScale) /
              0.05)
          .round();

  @override
  Widget build(BuildContext context) {
    final settings = context.select(
      (ReadingSettingsFetcherCubit cubit) => cubit.state.settings,
    );
    void send(ReadingSettingsPerformerEvent event) =>
        context.read<ReadingSettingsPerformerBloc>().add(event);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            const Text('TEXT SIZE', style: AppTypography.sectionLabel),
            const Spacer(),
            Text(
              '${(settings.textScale * 100).round()}%',
              style: AppTypography.meta,
            ),
          ],
        ),
        Row(
          children: [
            const _SizeLetter(size: 14),
            Expanded(
              child: Slider(
                value: settings.textScale,
                min: ReadingSettingsEntity.minTextScale,
                max: ReadingSettingsEntity.maxTextScale,
                divisions: _sizeSteps,
                semanticFormatterCallback: (v) => '${(v * 100).round()}%',
                // Fires only when the value crosses a 5% step.
                onChanged: (v) =>
                    send(ReadingSettingsPerformerEvent.textScaleChanged(v)),
              ),
            ),
            const _SizeLetter(size: 24),
          ],
        ),
        const SizedBox(height: 16),
        const Text('LINE SPACING', style: AppTypography.sectionLabel),
        const SizedBox(height: 10),
        ChoicePills(
          options: const [
            (LineSpacing.compact, 'Compact'),
            (LineSpacing.normal, 'Normal'),
            (LineSpacing.relaxed, 'Relaxed'),
          ],
          selected: settings.lineSpacing,
          onChanged: (v) =>
              send(ReadingSettingsPerformerEvent.lineSpacingChanged(v)),
        ),
        const SizedBox(height: 22),
        const Text('POEM FONT', style: AppTypography.sectionLabel),
        const SizedBox(height: 10),
        ChoicePills(
          options: const [(PoemFont.serif, 'Serif'), (PoemFont.sans, 'Sans')],
          selected: settings.font,
          onChanged: (v) => send(ReadingSettingsPerformerEvent.fontChanged(v)),
          // Each option is written in its own font.
          fontFamilyOf: (v) => switch (v) {
            PoemFont.serif => AppTypography.serif,
            PoemFont.sans => AppTypography.sans,
          },
        ),
        const SizedBox(height: 18),
        // Fades out at the defaults but keeps its space, so nothing jumps;
        // hidden, it can't be tapped or read out.
        IgnorePointer(
          ignoring: settings.isDefault,
          child: ExcludeSemantics(
            excluding: settings.isDefault,
            child: AnimatedOpacity(
              opacity: settings.isDefault ? 0 : 1,
              duration: const Duration(milliseconds: 180),
              child: Semantics(
                button: true,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () =>
                      send(const ReadingSettingsPerformerEvent.reset()),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      'Reset to default',
                      style: TextStyle(
                        fontFamily: AppTypography.sans,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.bookcloth,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// The small and large "A" at the ends of the size slider.
class _SizeLetter extends StatelessWidget {
  final double size;

  const _SizeLetter({required this.size});

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Text(
        'A',
        style: TextStyle(
          fontFamily: AppTypography.serif,
          fontSize: size,
          color: AppColors.ink,
        ),
      ),
    );
  }
}

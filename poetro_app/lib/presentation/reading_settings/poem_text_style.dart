import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/domain/entities/reading_settings_entity.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';

extension PoemTextStyle on ReadingSettingsEntity {
  /// One line of a poem on the reading screen, set as the reader chose.
  TextStyle get poemLineStyle => AppTypography.poemLine.copyWith(
    fontFamily: switch (font) {
      PoemFont.serif => AppTypography.serif,
      PoemFont.sans => AppTypography.sans,
    },
    fontSize: AppTypography.poemLine.fontSize! * textScale,
    height: switch (lineSpacing) {
      LineSpacing.compact => 1.4,
      LineSpacing.normal => 1.65,
      LineSpacing.relaxed => 1.95,
    },
  );
}

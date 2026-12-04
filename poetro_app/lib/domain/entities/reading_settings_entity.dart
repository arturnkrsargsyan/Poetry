/// How poems are set on the reading screen.
class ReadingSettingsEntity {
  /// 100% is the designed size.
  static const minTextScale = 0.85;
  static const maxTextScale = 1.4;

  final double textScale;
  final LineSpacing lineSpacing;
  final PoemFont font;

  const ReadingSettingsEntity({
    this.textScale = 1.0,
    this.lineSpacing = LineSpacing.normal,
    this.font = PoemFont.serif,
  });

  static const defaults = ReadingSettingsEntity();

  bool get isDefault => this == defaults;

  ReadingSettingsEntity copyWith({
    double? textScale,
    LineSpacing? lineSpacing,
    PoemFont? font,
  }) => ReadingSettingsEntity(
    textScale: textScale ?? this.textScale,
    lineSpacing: lineSpacing ?? this.lineSpacing,
    font: font ?? this.font,
  );

  @override
  bool operator ==(Object other) =>
      other is ReadingSettingsEntity &&
      other.textScale == textScale &&
      other.lineSpacing == lineSpacing &&
      other.font == font;

  @override
  int get hashCode => Object.hash(textScale, lineSpacing, font);
}

enum LineSpacing { compact, normal, relaxed }

enum PoemFont { serif, sans }

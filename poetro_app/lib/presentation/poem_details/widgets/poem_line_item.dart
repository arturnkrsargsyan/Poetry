import 'package:flutter/widgets.dart';

/// One line of a poem, in the reader's chosen style (see
/// `ReadingSettingsEntity.poemLineStyle`).
class PoemLineItem extends StatelessWidget {
  final String line;
  final TextStyle style;

  const PoemLineItem({super.key, required this.line, required this.style});

  @override
  Widget build(BuildContext context) {
    return Text(line, style: style);
  }
}

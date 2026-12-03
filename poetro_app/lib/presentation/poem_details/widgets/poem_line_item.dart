import 'package:flutter/widgets.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';

class PoemLineItem extends StatelessWidget {
  final String line;

  const PoemLineItem({super.key, required this.line});

  @override
  Widget build(BuildContext context) {
    return Text(line, style: AppTypography.s16h24w500);
  }
}

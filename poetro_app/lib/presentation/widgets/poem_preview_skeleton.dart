import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/widgets/shimmer.dart';

/// Loading placeholder shaped like [PoemPreviewItem]: title, author and
/// line count, and the quoted opening behind its rule.
class PoemPreviewSkeleton extends StatelessWidget {
  const PoemPreviewSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
        child: Shimmer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _Bar(widthFactor: 0.7, height: 20),
              const SizedBox(height: 10),
              const Row(
                children: [
                  Expanded(child: _Bar(widthFactor: 0.45, height: 13)),
                  SizedBox(width: 12),
                  _Bar(width: 48, height: 13),
                ],
              ),
              const SizedBox(height: 20),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(width: 2, color: Shimmer.base),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _Bar(widthFactor: 0.9, height: 14),
                          SizedBox(height: 11),
                          _Bar(widthFactor: 0.7, height: 14),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  final double? width;
  final double? widthFactor;
  final double height;

  const _Bar({this.width, this.widthFactor, required this.height});

  @override
  Widget build(BuildContext context) {
    final bar = Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Shimmer.base,
        borderRadius: BorderRadius.circular(6),
      ),
    );

    return widthFactor == null
        ? bar
        : FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: widthFactor,
            child: bar,
          );
  }
}

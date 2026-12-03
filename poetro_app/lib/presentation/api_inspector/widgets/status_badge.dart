import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call.dart';
import 'package:poetro_app/presentation/api_inspector/widgets/api_call_style.dart';

/// Rounded pill with the status code, tinted by the status color.
class StatusBadge extends StatelessWidget {
  final ApiCall call;

  const StatusBadge({super.key, required this.call});

  @override
  Widget build(BuildContext context) {
    final color = ApiCallStyle.statusColor(call);

    return Container(
      constraints: const BoxConstraints(minWidth: 48),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        ApiCallStyle.statusLabel(call),
        textAlign: TextAlign.center,
        style: ApiCallStyle.monospace.copyWith(
          color: color,
          fontSize: 13,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

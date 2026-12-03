import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call.dart';
import 'package:poetro_app/data/remote/body_size.dart';
import 'package:poetro_app/presentation/api_inspector/widgets/api_call_style.dart';
import 'package:poetro_app/presentation/api_inspector/widgets/status_badge.dart';

/// One row in the API call list: status, method + path, time, duration, size.
class ApiCallTile extends StatelessWidget {
  final ApiCall call;
  final VoidCallback onTap;

  const ApiCallTile({super.key, required this.call, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = ApiCallStyle.statusColor(call);
    final muted = theme.colorScheme.onSurfaceVariant;

    return Material(
      color: theme.colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            border: Border(left: BorderSide(color: color, width: 4)),
          ),
          padding: const EdgeInsets.fromLTRB(12, 12, 14, 12),
          child: Row(
            children: [
              StatusBadge(call: call),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '${call.method}  ',
                            style: TextStyle(
                              color: color,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          TextSpan(text: Uri.decodeFull(call.uri.path)),
                        ],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: ApiCallStyle.monospace.copyWith(
                        fontSize: 13.5,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${call.uri.host}  ·  ${ApiCallStyle.time(call.startedAt)}',
                      style: theme.textTheme.bodySmall?.copyWith(color: muted),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    ApiCallStyle.duration(call.duration),
                    style: theme.textTheme.labelLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    call.isPending ? '' : formatBytes(call.responseSize),
                    style: theme.textTheme.bodySmall?.copyWith(color: muted),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call_store.dart';
import 'package:poetro_app/data/remote/body_size.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/api_inspector/widgets/api_call_style.dart';
import 'package:poetro_app/presentation/api_inspector/widgets/inspector_section.dart';
import 'package:poetro_app/presentation/api_inspector/widgets/json_body_view.dart';
import 'package:poetro_app/presentation/api_inspector/widgets/status_badge.dart';

/// One API call with two tabs: what was sent and what came back.
/// Updates live while the call is still in flight.
class ApiCallDetailsPage extends StatelessWidget {
  final int callId;

  const ApiCallDetailsPage({super.key, required this.callId});

  @override
  Widget build(BuildContext context) {
    final store = getIt<ApiCallStore>();

    return ValueListenableBuilder<List<ApiCall>>(
      valueListenable: store,
      builder: (context, _, _) {
        final call = store.byId(callId);
        if (call == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('This call was cleared')),
          );
        }

        return DefaultTabController(
          length: 2,
          child: Scaffold(
            appBar: AppBar(
              titleSpacing: 0,
              title: _Title(call: call),
              bottom: const TabBar(
                tabs: [
                  Tab(text: 'Request'),
                  Tab(text: 'Response'),
                ],
              ),
            ),
            body: TabBarView(
              children: [
                _RequestTab(call: call),
                _ResponseTab(call: call),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Title extends StatelessWidget {
  final ApiCall call;

  const _Title({required this.call});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        StatusBadge(call: call),
        const SizedBox(width: 12),
        Expanded(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '${call.method}  ',
                  style: TextStyle(
                    color: ApiCallStyle.statusColor(call),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextSpan(text: Uri.decodeFull(call.uri.path)),
              ],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: ApiCallStyle.monospace.copyWith(fontSize: 15),
          ),
        ),
      ],
    );
  }
}

class _RequestTab extends StatelessWidget {
  final ApiCall call;

  const _RequestTab({required this.call});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        InspectorSection(
          title: 'Overview',
          child: KeyValueList(
            values: {
              'URL': Uri.decodeFull(call.uri.toString()),
              'Method': call.method,
              'Sent at': ApiCallStyle.time(call.startedAt),
            },
          ),
        ),
        if (call.queryParameters.isNotEmpty)
          InspectorSection(
            title: 'Query parameters',
            child: KeyValueList(values: call.queryParameters),
          ),
        InspectorSection(
          title: 'Headers',
          child: KeyValueList(values: call.requestHeaders),
        ),
        JsonBodySection(body: call.requestBody),
      ],
    );
  }
}

class _ResponseTab extends StatelessWidget {
  final ApiCall call;

  const _ResponseTab({required this.call});

  @override
  Widget build(BuildContext context) {
    if (call.isPending) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Waiting for response…'),
          ],
        ),
      );
    }

    final status = call.statusCode == null
        ? 'No response'
        : '${call.statusCode} ${call.statusMessage ?? ''}'.trim();

    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        if (call.error != null) _ErrorBanner(message: call.error!),
        InspectorSection(
          title: 'Overview',
          child: KeyValueList(
            values: {
              'Status': status,
              'Duration': ApiCallStyle.duration(call.duration),
              'Size': formatBytes(call.responseSize),
            },
          ),
        ),
        InspectorSection(
          title: 'Headers',
          child: KeyValueList(values: call.responseHeaders),
        ),
        JsonBodySection(body: call.responseBody),
      ],
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  final String message;

  const _ErrorBanner({required this.message});

  @override
  Widget build(BuildContext context) {
    const color = ApiCallStyle.serverError;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.error_outline, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: SelectableText(
              message,
              style: const TextStyle(color: color, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

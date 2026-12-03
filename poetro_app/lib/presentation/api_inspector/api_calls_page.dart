import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call_store.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/api_inspector/api_call_details_page.dart';
import 'package:poetro_app/presentation/api_inspector/widgets/api_call_tile.dart';

/// Debug-only list of every API call, newest first.
class ApiCallsPage extends StatefulWidget {
  const ApiCallsPage({super.key});

  /// True while the page is on screen, so the overlay doesn't open it twice.
  static bool isOpen = false;

  @override
  State<ApiCallsPage> createState() => _ApiCallsPageState();
}

class _ApiCallsPageState extends State<ApiCallsPage> {
  final _store = getIt<ApiCallStore>();

  @override
  void initState() {
    super.initState();
    ApiCallsPage.isOpen = true;
  }

  @override
  void dispose() {
    ApiCallsPage.isOpen = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<ApiCall>>(
      valueListenable: _store,
      builder: (context, calls, _) => Scaffold(
        appBar: AppBar(
          title: const Text('API Inspector'),
          actions: [
            if (calls.isNotEmpty)
              Center(
                child: Text(
                  '${calls.length} calls',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
            IconButton(
              tooltip: 'Clear',
              icon: const Icon(Icons.delete_sweep_outlined),
              onPressed: calls.isEmpty ? null : _store.clear,
            ),
          ],
        ),
        body: calls.isEmpty
            ? const _EmptyState()
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
                itemCount: calls.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final call = calls[index];
                  return ApiCallTile(
                    call: call,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ApiCallDetailsPage(callId: call.id),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.wifi_tethering, size: 48, color: muted),
          const SizedBox(height: 12),
          Text('No API calls yet', style: TextStyle(color: muted)),
        ],
      ),
    );
  }
}

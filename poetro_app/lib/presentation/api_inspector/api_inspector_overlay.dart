import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call_store.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/api_inspector/api_calls_page.dart';
import 'package:poetro_app/presentation/api_inspector/widgets/api_call_style.dart';
import 'package:poetro_app/presentation/router/app_router.dart';

/// Debug builds only: a small draggable cube above the whole app that opens
/// the API inspector. Its color follows the status of the latest call.
class ApiInspectorOverlay extends StatefulWidget {
  final Widget child;

  const ApiInspectorOverlay({super.key, required this.child});

  @override
  State<ApiInspectorOverlay> createState() => _ApiInspectorOverlayState();
}

class _ApiInspectorOverlayState extends State<ApiInspectorOverlay> {
  static const _cubeSize = 36.0;

  /// A bit bigger than the box so it's easy to tap.
  static const _hitSize = 48.0;

  Offset? _position;

  @override
  Widget build(BuildContext context) {
    if (!kDebugMode) return widget.child;

    return LayoutBuilder(
      builder: (context, constraints) {
        final bounds = Size(
          constraints.maxWidth - _hitSize,
          constraints.maxHeight - _hitSize,
        );
        final position = _clamp(
          _position ?? Offset(bounds.width - 4, bounds.height * 0.6),
          bounds,
        );

        return Stack(
          children: [
            widget.child,
            Positioned(
              left: position.dx,
              top: position.dy,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _openInspector,
                onPanUpdate: (details) => setState(
                  () => _position = _clamp(position + details.delta, bounds),
                ),
                child: const SizedBox.square(
                  dimension: _hitSize,
                  child: Center(child: _Cube(size: _cubeSize)),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Offset _clamp(Offset offset, Size bounds) => Offset(
    offset.dx.clamp(0, bounds.width),
    offset.dy.clamp(0, bounds.height),
  );

  void _openInspector() {
    if (ApiCallsPage.isOpen) return;
    rootNavigatorKey.currentState?.push(
      MaterialPageRoute<void>(builder: (_) => const ApiCallsPage()),
    );
  }
}

/// Box showing how many API calls were made, colored by the latest one.
class _Cube extends StatelessWidget {
  /// Lighter than [ApiCallStyle.success] so the box stays soft on screen.
  static const _lightGreen = Color(0xFF66BB6A);

  final double size;

  const _Cube({required this.size});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<ApiCall>>(
      valueListenable: getIt<ApiCallStore>(),
      builder: (context, calls, _) {
        final color = calls.isEmpty
            ? ApiCallStyle.pending
            : ApiCallStyle.statusColor(calls.first);

        return Opacity(
          opacity: 0.6,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: size,
            height: size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color == ApiCallStyle.success ? _lightGreen : color,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.white, width: 1.5),
            ),
            child: Text(
              calls.length > 99 ? '99+' : '${calls.length}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w800,
                height: 1,
              ),
            ),
          ),
        );
      },
    );
  }
}

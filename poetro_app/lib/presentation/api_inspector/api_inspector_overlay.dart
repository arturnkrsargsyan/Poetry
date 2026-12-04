import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call.dart';
import 'package:poetro_app/data/remote/api_inspector/api_call_store.dart';
import 'package:poetro_app/data/remote/api_inspector/api_inspector_switch.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/api_inspector/api_calls_page.dart';
import 'package:poetro_app/presentation/api_inspector/widgets/api_call_style.dart';
import 'package:poetro_app/presentation/router/app_router.dart';

/// A small draggable cube above the whole app that opens the API inspector,
/// shown while the [ApiInspectorSwitch] is on (tap the app version 7 times).
/// Its color follows the status of the latest call.
/// Let go of it anywhere and it glides to the nearest side edge.
class ApiInspectorOverlay extends StatefulWidget {
  final Widget child;

  const ApiInspectorOverlay({super.key, required this.child});

  @override
  State<ApiInspectorOverlay> createState() => _ApiInspectorOverlayState();
}

class _ApiInspectorOverlayState extends State<ApiInspectorOverlay>
    with SingleTickerProviderStateMixin {
  static const _cubeSize = 36.0;

  /// A bit bigger than the box so it's easy to tap.
  static const _hitSize = 48.0;

  /// A sideways fling faster than this picks the edge it was thrown at.
  static const _flingVelocity = 600.0;

  late final AnimationController _snap = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 350),
  )..addListener(() => setState(() => _position = _snapAnimation.value));

  Animation<Offset> _snapAnimation = const AlwaysStoppedAnimation(Offset.zero);

  /// Top-left of the hit area; null until first laid out (starts at the
  /// right edge, a bit below the middle).
  Offset? _position;

  /// Where the finger took hold of the box, from its top-left corner.
  Offset _grab = Offset.zero;

  /// While the inspector is open the box is hidden, so it can't cover the
  /// inspector or open it twice.
  bool _inspectorOpen = false;

  final _switch = getIt<ApiInspectorSwitch>();
  bool get _enabled => _switch.value;

  @override
  void initState() {
    super.initState();
    _switch.addListener(_onSwitch);
  }

  void _onSwitch() => setState(() {});

  @override
  void dispose() {
    _switch.removeListener(_onSwitch);
    _snap.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.paddingOf(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final area = Rect.fromLTRB(
          0,
          padding.top,
          constraints.maxWidth - _hitSize,
          constraints.maxHeight - _hitSize - padding.bottom,
        );
        final position = _clamp(
          _position ?? Offset(area.right, area.top + area.height * 0.6),
          area,
        );

        return Stack(
          children: [
            widget.child,
            // Only the box comes and goes: the app above stays the same
            // widget either way, so switching never resets its screens.
            if (_enabled && !_inspectorOpen)
              Positioned(
                left: position.dx,
                top: position.dy,
                // Above the Navigator there's no Material: without one the
                // count renders with the red/yellow "missing" text style.
                child: Material(
                  type: MaterialType.transparency,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _openInspector,
                    onPanStart: (details) {
                      _snap.stop();
                      _grab = details.localPosition;
                    },
                    // Pinned under the finger: placed from where the finger
                    // is, not by adding up deltas, so nothing gets lost when
                    // several touch events arrive within one frame.
                    onPanUpdate: (details) => setState(
                      () => _position = _clamp(
                        details.globalPosition - _grab,
                        area,
                      ),
                    ),
                    onPanEnd: (details) => _snapToEdge(
                      _position ?? position,
                      area,
                      details.velocity,
                    ),
                    child: const SizedBox.square(
                      dimension: _hitSize,
                      child: Center(child: _Cube(size: _cubeSize)),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  /// Glides to the left or right edge: the one it was flung toward, else
  /// the nearer one. Keeps its height.
  void _snapToEdge(Offset from, Rect area, Velocity velocity) {
    final vx = velocity.pixelsPerSecond.dx;
    final toRight = vx.abs() > _flingVelocity
        ? vx > 0
        : from.dx + _hitSize / 2 > (area.left + area.right + _hitSize) / 2;
    final to = Offset(toRight ? area.right : area.left, from.dy);

    _snapAnimation = Tween(
      begin: from,
      end: to,
    ).chain(CurveTween(curve: Curves.easeOutCubic)).animate(_snap);

    if (MediaQuery.disableAnimationsOf(context)) {
      setState(() => _position = to);
    } else {
      _snap.forward(from: 0);
    }
  }

  Offset _clamp(Offset offset, Rect area) => Offset(
    offset.dx.clamp(area.left, area.right),
    offset.dy.clamp(area.top, area.bottom),
  );

  Future<void> _openInspector() async {
    final navigator = rootNavigatorKey.currentState;
    if (navigator == null || _inspectorOpen) return;

    setState(() => _inspectorOpen = true);
    // Completes when the inspector is closed, back to the app.
    await navigator.push(
      MaterialPageRoute<void>(builder: (_) => const ApiCallsPage()),
    );
    if (mounted) setState(() => _inspectorOpen = false);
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

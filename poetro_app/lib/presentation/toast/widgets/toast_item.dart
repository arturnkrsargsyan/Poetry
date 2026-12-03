import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/toast/toast.dart';
import 'package:poetro_app/presentation/toast/toast_manager.dart';
import 'package:poetro_app/presentation/toast/widgets/toast_card.dart';

/// One toast in the stack: slides down from the top on enter, reverses on
/// exit, and can be swiped away left, right or up.
///
/// Nothing here clips, so a toast being swiped (and its shadow) can move
/// anywhere over the app.
class ToastItem extends StatefulWidget {
  final Toast toast;
  final bool isClosing;

  const ToastItem({super.key, required this.toast, required this.isClosing});

  @override
  State<ToastItem> createState() => _ToastItemState();
}

class _ToastItemState extends State<ToastItem> with TickerProviderStateMixin {
  /// Enter/exit: 0 = hidden above, 1 = in place.
  late final AnimationController _presence = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 300),
    reverseDuration: ToastManager.exitDuration,
  );

  late final Animation<double> _curve = CurvedAnimation(
    parent: _presence,
    curve: Curves.easeOutCubic,
    reverseCurve: Curves.easeInCubic,
  );

  /// Drives the card back to rest or off screen after a drag ends.
  late final AnimationController _settle = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
  );

  Offset _drag = Offset.zero;
  Animation<Offset>? _settleAnimation;

  /// Locked to the first clear direction of a drag: horizontal or up.
  Axis? _dragAxis;

  @override
  void initState() {
    super.initState();
    _settle.addListener(() {
      final animation = _settleAnimation;
      if (animation != null) setState(() => _drag = animation.value);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_presence.isDismissed && !widget.isClosing) _animatePresence(1);
  }

  @override
  void didUpdateWidget(ToastItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isClosing != oldWidget.isClosing) {
      _animatePresence(widget.isClosing ? 0 : 1);
    }
  }

  bool get _reduceMotion => MediaQuery.disableAnimationsOf(context);

  void _animatePresence(double target) {
    if (_reduceMotion) {
      _presence.value = target;
    } else if (target == 1) {
      _presence.forward();
    } else {
      _presence.reverse();
    }
  }

  void _onDragStart(DragStartDetails _) {
    _settle.stop();
    _dragAxis = null;
  }

  void _onDragUpdate(DragUpdateDetails details) {
    final delta = details.delta;
    // Lock the axis on the first update that actually moves.
    if (delta == Offset.zero) return;
    _dragAxis ??= delta.dx.abs() >= delta.dy.abs()
        ? Axis.horizontal
        : Axis.vertical;

    setState(() {
      _drag = _dragAxis == Axis.horizontal
          ? Offset(_drag.dx + delta.dx, 0)
          // Up only: dragging down does nothing.
          : Offset(0, math.min(_drag.dy + delta.dy, 0));
    });
  }

  void _onDragEnd(DragEndDetails details) {
    final size = context.size ?? const Size(300, 60);
    final velocity = details.velocity.pixelsPerSecond;

    final Offset? flyTo = switch (_dragAxis) {
      Axis.horizontal
          when _drag.dx.abs() > size.width * 0.3 || velocity.dx.abs() > 700 =>
        Offset((_drag.dx + velocity.dx * 0.1).sign * size.width * 1.2, 0),
      Axis.vertical when _drag.dy < -size.height * 0.4 || velocity.dy < -500 =>
        Offset(0, -size.height * 2),
      _ => null,
    };

    _animateDragTo(flyTo ?? Offset.zero, dismiss: flyTo != null);
  }

  void _animateDragTo(Offset target, {required bool dismiss}) {
    final id = widget.toast.id;
    if (_reduceMotion) {
      if (dismiss) {
        toasts.remove(id);
      } else {
        setState(() => _drag = Offset.zero);
      }
      return;
    }

    _settleAnimation = Tween(
      begin: _drag,
      end: target,
    ).animate(CurvedAnimation(parent: _settle, curve: Curves.easeOutCubic));
    _settle.forward(from: 0).whenComplete(() {
      if (dismiss) toasts.remove(id);
    });
  }

  @override
  void dispose() {
    _presence.dispose();
    _settle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Fade as the card travels away.
    final width = MediaQuery.sizeOf(context).width;
    final dragFade = (1 - _drag.distance / width).clamp(0.0, 1.0);

    return AnimatedBuilder(
      animation: _curve,
      builder: (context, child) => Align(
        // Grows the slot from 0 so the toasts below slide smoothly.
        // Unlike SizeTransition, Align does not clip.
        alignment: Alignment.topCenter,
        heightFactor: _curve.value,
        child: Opacity(
          opacity: _curve.value * dragFade,
          child: Transform.translate(
            offset: Offset(0, -24 * (1 - _curve.value)) + _drag,
            child: child,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onPanStart: _onDragStart,
          onPanUpdate: _onDragUpdate,
          onPanEnd: _onDragEnd,
          child: ToastCard(toast: widget.toast),
        ),
      ),
    );
  }
}

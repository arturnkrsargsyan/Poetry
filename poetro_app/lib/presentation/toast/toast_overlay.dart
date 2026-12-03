import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/toast/toast_manager.dart';
import 'package:poetro_app/presentation/toast/widgets/toast_item.dart';

/// Draws the toasts from [toasts] at the top of the screen, above every
/// route. Only takes the space the toasts need, so touches elsewhere pass
/// through to the app.
class ToastOverlay extends StatelessWidget {
  final Widget child;

  const ToastOverlay({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
              child: Material(
                type: MaterialType.transparency,
                child: ListenableBuilder(
                  listenable: toasts,
                  builder: (context, _) => Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final toast in toasts.visible)
                        ToastItem(
                          key: ValueKey(toast.id),
                          toast: toast,
                          isClosing: toasts.isClosing(toast.id),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

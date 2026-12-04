import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:poetro_app/data/remote/api_inspector/api_inspector_switch.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';
import 'package:poetro_app/presentation/toast/toast_manager.dart';

/// "Version 1.0.0 (1)", read from the installed app, so it follows the
/// `version:` in pubspec.yaml without being typed anywhere.
///
/// Tapping it 7 times in a row turns the API inspector on or off. From the
/// 4th tap a toast counts down the taps left.
class AppVersionLabel extends StatefulWidget {
  const AppVersionLabel({super.key});

  static const tapsToToggle = 7;

  @override
  State<AppVersionLabel> createState() => _AppVersionLabelState();
}

class _AppVersionLabelState extends State<AppVersionLabel> {
  static const _toastId = 'api_inspector_switch';

  /// The plugin caches it, so reopening the drawer doesn't read it again.
  final _info = PackageInfo.fromPlatform();

  /// [count] comes from Flutter's [SerialTapGestureRecognizer]: taps in a
  /// row, starting over after a pause of [kDoubleTapTimeout] (300ms).
  void _onSerialTap(int count) {
    final inspector = getIt<ApiInspectorSwitch>();
    final left = AppVersionLabel.tapsToToggle - count;
    final action = inspector.value ? 'hide' : 'show';

    if (left == 0) {
      HapticFeedback.mediumImpact();
      inspector.toggle();
      toasts.success(
        inspector.value ? 'API inspector shown' : 'API inspector hidden',
        id: _toastId,
      );
    } else if (left > 0 && left <= 3) {
      // One toast, updated in place as the count drops.
      toasts.info(
        left == 1
            ? '1 more tap to $action the API inspector'
            : '$left more taps to $action the API inspector',
        id: _toastId,
      );
    }
    // Past 7 in the same run: nothing, until a pause starts a new count.
  }

  @override
  Widget build(BuildContext context) {
    return RawGestureDetector(
      behavior: HitTestBehavior.opaque,
      gestures: {
        SerialTapGestureRecognizer:
            GestureRecognizerFactoryWithHandlers<SerialTapGestureRecognizer>(
              SerialTapGestureRecognizer.new,
              (recognizer) =>
                  recognizer.onSerialTapUp = (details) =>
                      _onSerialTap(details.count),
            ),
      },
      child: Padding(
        // A comfortable target for repeated taps.
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: FutureBuilder<PackageInfo>(
          future: _info,
          builder: (context, snapshot) {
            final info = snapshot.data;
            return Text(
              info == null
                  ? ''
                  : 'Version ${info.version} (${info.buildNumber})',
              style: AppTypography.meta,
              textAlign: TextAlign.center,
            );
          },
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';

/// "Version 1.0.0 (1)", read from the installed app, so it follows the
/// `version:` in pubspec.yaml without being typed anywhere.
class AppVersionLabel extends StatelessWidget {
  const AppVersionLabel({super.key});

  /// Read once per app run; it can't change while the app is open.
  static final _info = PackageInfo.fromPlatform();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<PackageInfo>(
      future: _info,
      builder: (context, snapshot) {
        final info = snapshot.data;
        return Text(
          info == null ? '' : 'Version ${info.version} (${info.buildNumber})',
          style: AppTypography.meta,
          textAlign: TextAlign.center,
        );
      },
    );
  }
}

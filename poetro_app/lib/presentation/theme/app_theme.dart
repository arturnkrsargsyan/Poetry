import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';
import 'package:poetro_app/presentation/theme/app_typography.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// The app-wide theme. Screens get colors and text styles from here instead
/// of hard-coding them.
class AppTheme {
  const AppTheme._();

  static const _colorScheme = ColorScheme.light(
    primary: AppColors.bookcloth,
    onPrimary: Colors.white,
    primaryContainer: AppColors.bookclothTint,
    onPrimaryContainer: Color(0xFF133A30),
    secondary: AppColors.plum,
    onSecondary: Colors.white,
    secondaryContainer: AppColors.plumTint,
    onSecondaryContainer: Color(0xFF4A2238),
    error: AppColors.error,
    onError: Colors.white,
    surface: AppColors.card,
    onSurface: AppColors.ink,
    onSurfaceVariant: AppColors.slate,
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: Color(0xFFF5F7F2),
    surfaceContainer: AppColors.paper,
    surfaceContainerHigh: Color(0xFFE6EAE2),
    surfaceContainerHighest: Color(0xFFDFE4DA),
    outline: Color(0xFFB9C2B4),
    outlineVariant: AppColors.hairline,
  );

  /// Loading skeletons: soft sage bones with a card-colored sweep.
  static const skeleton = SkeletonizerConfigData(
    effectResolver: _skeletonEffect,
  );

  static PaintingEffect _skeletonEffect(Brightness _) => const ShimmerEffect(
    baseColor: Color(0xFFE2E7DE),
    highlightColor: AppColors.card,
  );

  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: _colorScheme,
      fontFamily: AppTypography.sans,
    );

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.paper,
      textTheme: base.textTheme
          .apply(bodyColor: AppColors.ink, displayColor: AppColors.ink)
          .copyWith(
            headlineMedium: AppTypography.wordmark.copyWith(fontSize: 28),
            headlineSmall: AppTypography.poemTitle.copyWith(fontSize: 24),
            titleLarge: const TextStyle(
              fontFamily: AppTypography.serif,
              fontSize: 21,
              fontWeight: FontWeight.w600,
              color: AppColors.ink,
            ),
          ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      // Bookcloth track and a plain round thumb, without the default's
      // dark outline.
      sliderTheme: SliderThemeData(
        trackHeight: 4,
        activeTrackColor: AppColors.bookcloth,
        inactiveTrackColor: AppColors.hairline,
        thumbColor: AppColors.bookcloth,
        overlayColor: AppColors.bookcloth.withValues(alpha: 0.12),
        activeTickMarkColor: Colors.white.withValues(alpha: 0.6),
        inactiveTickMarkColor: AppColors.slate.withValues(alpha: 0.35),
        thumbShape: const RoundSliderThumbShape(
          enabledThumbRadius: 10,
          elevation: 0,
          pressedElevation: 0,
        ),
        trackShape: const RoundedRectSliderTrackShape(),
        tickMarkShape: const RoundSliderTickMarkShape(tickMarkRadius: 1.5),
      ),
      cardTheme: const CardThemeData(
        color: AppColors.card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
          side: BorderSide(color: AppColors.hairline),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.hairline,
        thickness: 1,
        space: 1,
      ),
      drawerTheme: const DrawerThemeData(
        backgroundColor: AppColors.card,
        surfaceTintColor: Colors.transparent,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          textStyle: const TextStyle(
            fontFamily: AppTypography.sans,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: AppColors.ink,
        behavior: SnackBarBehavior.floating,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.bookcloth,
      ),
    );
  }
}

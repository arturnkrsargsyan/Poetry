import 'package:flutter/painting.dart';

/// "Library bookcloth" palette: sage paper, dark ink, bookcloth green and a
/// muted plum for favorites. Widgets should prefer `Theme.of(context)`; these
/// are the raw values the theme is built from.
class AppColors {
  const AppColors._();

  /// Page background: pale sage paper.
  static const Color paper = Color(0xFFEEF1EA);

  /// Card and sheet surface: lighter paper.
  static const Color card = Color(0xFFFAFBF7);

  /// Main text: dark blue-grey ink, softer than black.
  static const Color ink = Color(0xFF1E2A3A);

  /// Secondary text: authors, counts, hints.
  static const Color slate = Color(0xFF5D6773);

  /// Primary: bookcloth green for actions and accents.
  static const Color bookcloth = Color(0xFF2F5D50);

  /// Light green tint behind selected or highlighted elements.
  static const Color bookclothTint = Color(0xFFD6E4DC);

  /// Favorites: muted plum.
  static const Color plum = Color(0xFF8A4F6E);

  /// Light plum tint.
  static const Color plumTint = Color(0xFFF1DFE8);

  /// Borders and dividers.
  static const Color hairline = Color(0xFFD9DFD4);

  /// Errors: brick red that sits well on sage.
  static const Color error = Color(0xFFB3412F);

  // Toasts: soft tints with a calm accent for the icon.
  static const Color successAccent = Color(0xFF2E7D4F);
  static const Color successTint = Color(0xFFE6F2EA);
  static const Color successBorder = Color(0xFFBBDCC6);

  static const Color errorTint = Color(0xFFF9E7E4);
  static const Color errorBorder = Color(0xFFEDC3BB);

  static const Color infoAccent = Color(0xFF3D5A80);
  static const Color infoTint = Color(0xFFE8EEF6);
  static const Color infoBorder = Color(0xFFC7D5E7);
}

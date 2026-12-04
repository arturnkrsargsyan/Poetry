import 'package:flutter/painting.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';

/// Literata (serif, built for long reading) carries the poems.
/// Figtree (quiet sans) carries the interface.
class AppTypography {
  const AppTypography._();

  static const String serif = 'Literata';
  static const String sans = 'Figtree';

  /// App name in the home header.
  static const wordmark = TextStyle(
    fontFamily: serif,
    fontSize: 34,
    height: 1.1,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.5,
    color: AppColors.ink,
  );

  /// Poem title on a card.
  static const poemTitle = TextStyle(
    fontFamily: serif,
    fontSize: 20,
    height: 1.25,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  /// Author under a poem title.
  static const author = TextStyle(
    fontFamily: sans,
    fontSize: 14,
    height: 1.4,
    fontWeight: FontWeight.w500,
    color: AppColors.slate,
  );

  /// Opening lines quoted on a card.
  static const poemExcerpt = TextStyle(
    fontFamily: serif,
    fontSize: 15.5,
    height: 1.6,
    fontStyle: FontStyle.italic,
    color: AppColors.ink,
  );

  /// One line of a poem on the reading screen.
  static const poemLine = TextStyle(
    fontFamily: serif,
    fontSize: 17,
    height: 1.65,
    color: AppColors.ink,
  );

  /// Small heading over a group, e.g. a letter, "Today", "Text size".
  static const sectionLabel = TextStyle(
    fontFamily: sans,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.2,
    color: AppColors.bookcloth,
  );

  /// Small secondary info, e.g. "14 lines".
  static const meta = TextStyle(
    fontFamily: sans,
    fontSize: 13,
    height: 1.4,
    color: AppColors.slate,
  );
}

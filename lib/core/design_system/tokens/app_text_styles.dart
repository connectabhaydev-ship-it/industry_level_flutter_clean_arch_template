import 'package:flutter/painting.dart';
import 'package:meta/meta.dart';

import 'app_fonts.dart';

/// Typography from the stylesheet (Poppins).
///
/// Styles carry **no colour** — colour comes from the theme, so they work
/// in light and dark mode. In widgets prefer the theme roles they are mapped to:
///
/// | Stylesheet  | Size / weight | Theme role (`context.text.…`)          |
/// |-------------|---------------|----------------------------------------|
/// | Heading 1   | 32 / 500      | `headlineLarge`                        |
/// | Heading 2   | 24 / 600      | `headlineSmall`                        |
/// | Large Text  | 18 / 500      | `titleLarge`, `titleMedium`            |
/// | Body        | 14 / 400      | `bodyLarge`, `bodyMedium`              |
/// | Small Text  | 14 / 500      | `labelLarge` (buttons, labels, tabs)   |
///
/// Letter spacing is 0 (the stylesheet specifies none; Material's defaults
/// would add tracking). Line height uses Poppins' own metrics.
@immutable
abstract final class AppTextStyles {
  const AppTextStyles._();

  static const TextStyle heading1 = TextStyle(
    fontFamily: AppFonts.primary,
    fontSize: 32,
    fontWeight: AppFonts.medium,
    letterSpacing: 0,
  );

  static const TextStyle heading2 = TextStyle(
    fontFamily: AppFonts.primary,
    fontSize: 24,
    fontWeight: AppFonts.semiBold,
    letterSpacing: 0,
  );

  static const TextStyle largeText = TextStyle(
    fontFamily: AppFonts.primary,
    fontSize: 18,
    fontWeight: AppFonts.medium,
    letterSpacing: 0,
  );

  static const TextStyle body = TextStyle(
    fontFamily: AppFonts.primary,
    fontSize: 14,
    fontWeight: AppFonts.regular,
    letterSpacing: 0,
  );

  static const TextStyle smallText = TextStyle(
    fontFamily: AppFonts.primary,
    fontSize: 14,
    fontWeight: AppFonts.medium,
    letterSpacing: 0,
  );
}

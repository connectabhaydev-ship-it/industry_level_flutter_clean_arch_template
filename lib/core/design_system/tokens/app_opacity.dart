import 'package:meta/meta.dart';

/// Opacity values — Material 3 state-layer and disabled-state opacities.
/// Use with a theme colour: `context.colors.onSurface.withValues(alpha: AppOpacity.disabledContent)`.
@immutable
abstract final class AppOpacity {
  const AppOpacity._();

  // ── State layers (overlay on top of a component) ──
  static const double hover = 0.08;
  static const double focus = 0.10;
  static const double pressed = 0.10;
  static const double dragged = 0.16;

  // ── Disabled ──
  static const double disabledContent = 0.38;
  static const double disabledContainer = 0.12;

  // ── Other ──

  /// Modal barrier / scrim behind dialogs and sheets.
  static const double scrim = 0.32;

  /// Secondary / hint text emphasis.
  static const double mediumEmphasis = 0.60;
}

import 'package:flutter/widgets.dart';

/// Corner radius scale — Material 3 shape scale.
///
/// Three layers: `double` (custom shapes), [Radius], [BorderRadius] (most used).
/// Semantic tokens map components to the scale; change the mapping there,
/// not at call sites.
@immutable
abstract final class AppRadius {
  const AppRadius._();

  // ── Scale (M3 shape: none / extra-small / small / medium / large / extra-large / full) ──
  static const double none = 0;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 28;

  /// Stadium / circle. Larger than any widget so the ends are fully round.
  static const double full = 1000;

  // ── Radius ──
  static const Radius radiusXs = Radius.circular(xs);
  static const Radius radiusSm = Radius.circular(sm);
  static const Radius radiusMd = Radius.circular(md);
  static const Radius radiusLg = Radius.circular(lg);
  static const Radius radiusXl = Radius.circular(xl);
  static const Radius radiusFull = Radius.circular(full);

  // ── BorderRadius ──
  static const BorderRadius rNone = BorderRadius.zero;
  static const BorderRadius rXs = BorderRadius.all(radiusXs);
  static const BorderRadius rSm = BorderRadius.all(radiusSm);
  static const BorderRadius rMd = BorderRadius.all(radiusMd);
  static const BorderRadius rLg = BorderRadius.all(radiusLg);
  static const BorderRadius rXl = BorderRadius.all(radiusXl);
  static const BorderRadius rFull = BorderRadius.all(radiusFull);

  // ── Semantic (M3 component defaults) ──
  static const BorderRadius button = rFull;
  static const BorderRadius input = rXs;
  static const BorderRadius chip = rSm;
  static const BorderRadius card = rMd;
  static const BorderRadius fab = rLg;
  static const BorderRadius dialog = rXl;
  static const BorderRadius snackBar = rXs;

  /// Bottom sheets round only the top corners.
  static const BorderRadius bottomSheet = BorderRadius.vertical(top: radiusXl);
}

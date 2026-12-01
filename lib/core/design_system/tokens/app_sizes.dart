import 'package:flutter/widgets.dart';

/// Component sizes, icon sizes and border widths.
/// Defaults follow Material 3 and platform accessibility guidelines.
@immutable
abstract final class AppSizes {
  const AppSizes._();

  // ── Touch targets ──

  /// Minimum tappable size (M3 / Android accessibility: 48 dp; iOS HIG: 44 pt).
  static const double minTouchTarget = 48;
  static const Size minTouchTargetSize = Size.square(minTouchTarget);

  // ── Icons ──
  static const double iconXs = 16;
  static const double iconSm = 20;
  static const double iconMd = 24;
  static const double iconLg = 32;
  static const double iconXl = 48;

  // ── Avatars ──
  static const double avatarSm = 32;
  static const double avatarMd = 40;
  static const double avatarLg = 56;
  static const double avatarXl = 96;

  // ── Components (M3 defaults) ──
  static const double buttonHeight = 40;
  static const double buttonHeightLg = 56;
  static const double inputHeight = 56;
  static const double appBarHeight = 64;
  static const double navigationBarHeight = 80;
  static const double listTileHeight = 56;
  static const double listTileHeightLg = 72;
  static const double chipHeight = 32;
  static const double fabSize = 56;
  static const double bottomSheetDragHandleWidth = 32;
  static const double bottomSheetDragHandleHeight = 4;
  static const double progressIndicatorSm = 16;
  static const double progressIndicatorMd = 24;
  static const double progressIndicatorLg = 48;

  // ── Borders ──
  static const double borderHairline = 0.5;
  static const double borderThin = 1;
  static const double borderThick = 2;
  static const double dividerThickness = 1;

  /// Focus ring / selected outline.
  static const double focusOutline = 2;

  // ── Content widths ──

  /// Max width of readable content (forms, text) on tablets / large screens.
  static const double maxContentWidth = 600;
  static const double maxDialogWidth = 560;
}

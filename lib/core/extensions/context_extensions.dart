import 'package:flutter/material.dart';

import '../design_system/tokens/app_breakpoints.dart';
import '../localization/l10n/app_localizations.dart';

extension ThemeContextX on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
}

extension LocalizationContextX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

extension MediaQueryContextX on BuildContext {
  Size get screenSize => MediaQuery.sizeOf(this);
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;
  EdgeInsets get viewPadding => MediaQuery.viewPaddingOf(this);
  bool get isKeyboardOpen => MediaQuery.viewInsetsOf(this).bottom > 0;

  /// Material 3 window size class for responsive layouts.
  WindowSizeClass get windowSizeClass => AppBreakpoints.of(this);
}

extension FocusContextX on BuildContext {
  void unfocus() => FocusScope.of(this).unfocus();
}

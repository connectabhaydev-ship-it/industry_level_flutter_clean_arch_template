import 'package:flutter/material.dart';

import '../../tokens/app_opacity.dart';
import '../../tokens/app_radius.dart';
import '../../tokens/app_sizes.dart';
import '../../tokens/app_spacing.dart';
import '../../tokens/app_text_styles.dart';

/// Filled fields on the muted surface; outline only on focus and error.
@immutable
abstract final class CustomInputDecorationTheme {
  const CustomInputDecorationTheme._();

  static InputDecorationThemeData light(ColorScheme colors) {
    OutlineInputBorder border([
      Color? color,
      double width = AppSizes.borderThin,
    ]) => OutlineInputBorder(
      borderRadius: AppRadius.input,
      borderSide: color == null
          ? BorderSide.none
          : BorderSide(color: color, width: width),
    );

    final hint = colors.onSurface.withValues(alpha: AppOpacity.mediumEmphasis);
    return InputDecorationThemeData(
      filled: true,
      fillColor: colors.surfaceContainerHighest,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.smd,
      ),
      border: border(),
      enabledBorder: border(),
      disabledBorder: border(),
      focusedBorder: border(colors.primary, AppSizes.focusOutline),
      errorBorder: border(colors.error),
      focusedErrorBorder: border(colors.error, AppSizes.focusOutline),
      hintStyle: AppTextStyles.body.copyWith(color: hint),
      labelStyle: AppTextStyles.body.copyWith(color: hint),
      floatingLabelStyle: AppTextStyles.smallText.copyWith(
        color: colors.onSurface,
      ),
      errorStyle: AppTextStyles.body.copyWith(color: colors.error),
      prefixIconColor: hint,
      suffixIconColor: hint,
    );
  }
}

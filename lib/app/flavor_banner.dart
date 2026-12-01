import 'package:flutter/material.dart';

import '../config/env/app_environment.dart';
import '../core/widget_keys/widget_keys.dart';

/// Corner ribbon showing the flavor (DEV / STAGING) over every screen.
/// Production shows nothing. Colours come from the theme (stylesheet palette):
/// development = green (`secondary`), staging = yellow (`tertiary`).
class FlavorBanner extends StatelessWidget {
  const FlavorBanner({
    required this.environment,
    required this.child,
    super.key,
  });

  final AppEnvironment environment;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final label = environment.bannerLabel;
    if (label == null) return child;

    final colors = Theme.of(context).colorScheme;
    final (background, foreground) = environment.isDevelopment
        ? (colors.secondary, colors.onSecondary)
        : (colors.tertiary, colors.onTertiary);

    return Banner(
      key: CommonWidgetKeys.flavorBanner,
      message: label,
      location: BannerLocation.topEnd,
      color: background,
      textStyle: Theme.of(context).textTheme.labelSmall!
          .copyWith(color: foreground, fontWeight: FontWeight.w700),
      child: child,
    );
  }
}

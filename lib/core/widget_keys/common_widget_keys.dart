import 'package:flutter/foundation.dart';

/// Appium / `find.byKey` keys for **shared** widgets used across features
/// (`core/widgets`, app-wide dialogs, toasts). Every value starts with `common_`.
/// Shared widgets set their key here as their constructor default.
///
/// Format (read by `tool/generate_key_mapping.py`): `// ══ Feature:` and
/// `// ── Screen: <name> | <path>` headers, and a `/// Element | Widget | Action`
/// line above each key (`| added YYYY-MM-DD` for keys after the 2026-12-01
/// rollout). Rules: CLAUDE.md → "Appium widget keys"; guide: docs/project/widget-keys.md.
@immutable
abstract final class CommonWidgetKeys {
  const CommonWidgetKeys._();

  // ══ Feature: Common

  // ── Screen: Flavor banner (DEV / STAGING, every screen) | lib/app/flavor_banner.dart
  /// Flavor ribbon, top-right | Banner | read
  static const flavorBanner = ValueKey<String>('common_shared_flavorBanner');
}

import 'package:meta/meta.dart';

/// Storage keys, storage folders, hero tags and other fixed identifiers.
@immutable
abstract final class KeyConstants {
  const KeyConstants._();

  // ── Local storage folders (under the app-support directory) ──

  /// Hive files backing `HiveStorageService` (local box).
  static const String hiveFolder = 'hive';

  /// HydratedBloc **cache**: feature blocs' screen data (offline-first).
  /// User data — cleared on logout.
  static const String hydratedCacheFolder = 'hydrated_cache';

  /// HydratedBloc **preferences**: theme, locale. Survives logout.
  static const String hydratedPreferencesFolder = 'hydrated_preferences';
}

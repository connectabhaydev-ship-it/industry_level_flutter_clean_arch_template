# Dependencies

Policy: use the **latest** versions. Add packages with `flutter pub add <pkg>` (it picks the newest compatible version), then check `flutter pub outdated --no-transitive`. Record anything held back below.

## Runtime

| Concern | Package | Version |
|---|---|---|
| State | `bloc`, `flutter_bloc`, `hydrated_bloc`, `equatable` | 9.2.2, 9.1.2, 11.0.1, 3.0.0 |
| DI | `get_it` | 9.3.0 |
| Networking | `dio` | 5.11.1 |
| Functional errors | `dartz` | 0.10.1 |
| Routing | `go_router` | 18.1.5 |
| Env | `envied` | 1.3.10 |
| Localization | `flutter_localizations` (sdk), `intl` | —, 0.20.3 |
| Storage | `hive_ce` (local box; also used by `hydrated_bloc`), `flutter_secure_storage` (tokens), `path_provider` | 2.24.0, 11.2.0, 2.1.6 |
| Connectivity | `connectivity_plus` | 7.3.2 |
| Permissions | `permission_handler` | 13.0.2 (needs compileSdk ≥ 37) |
| Alerts | `toastification` | 3.2.2 |
| Loading UI | `skeletonizer`, `loading_overlay`, `lottie` | 3.0.0, 0.7.0, 3.8.2 |
| SVG | `flutter_svg` | 2.5.1 |
| Logging | `logger` | 2.8.0 |
| Annotations | `meta` | 1.19.0 (`@immutable` in pure-Dart files and the domain layer, which must not import Flutter) |

## Dev

| Package | Version | Note |
|---|---|---|
| `envied_generator` | 1.3.10 | |
| `build_runner` | 2.16.2 | Latest is 2.17.x; held back by the generators' constraints |
| `flutter_gen_runner` | 5.15.0 | Output `lib/generated/assets.gen.dart` |
| `flutter_launcher_icons` | 0.14.4 | Config pending |
| `flutter_native_splash` | 2.4.8 | Config pending |
| `flutter_lints` | 6.0.0 | |

## Pending (add when needed)

`firebase_core`, `firebase_messaging`, `flutter_local_notifications` (after `flutterfire configure`), `file_picker`, `url_launcher`.

## Not used, by decision

| Package | Why not |
|---|---|
| `shared_preferences` | Replaced by Hive (`hive_ce`), which is faster, synchronous after open, and already in the app via `hydrated_bloc` |
| `hive_ce_flutter` | `Hive.init(path)` with the existing `path_provider` is enough |
| `animations`, `flutter_animate` | Flutter's built-in animation APIs + `core/motion` cover our needs; keeps the app light |
| `cached_network_image`, `flutter_cache_manager` | Extra weight (pulls in `sqflite`); network images use Flutter's in-memory cache |
| Any local database (`sqflite`, `drift`, `isar` …) | Offline-first uses the HydratedBloc cache instead |


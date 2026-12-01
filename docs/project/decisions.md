# Decision log

Newest first. One entry per decision: what, why, date.

## 2026-12-01 — Build scripts, flavor banner, startup report, focus-node rule

- **`tool/run.sh` and `tool/build_flavor.sh`** (+ `flavor_common.sh`) are ported from the Zippiee driver app. They accept short flavor names (`dev`/`prod`), check the env file (it exists, `FLAVOR` matches, `API_BASE_URL` isn't the placeholder) without printing values, and run `build_runner` first, because `envied` bakes values in at codegen time and a stale build would ship old env values. Extra args pass through to Flutter. Zippiee's iOS env scripts weren't needed: our scheme pre-action already writes `DartDefines.xcconfig`.
- **Flavor banner:** Flutter's `Banner` with DEV (green, `secondary`) or STAGING (yellow, `tertiary`), from the palette via the theme. Production shows nothing. Flutter's DEBUG ribbon is off, since it occupied the same corner. Widget key `common_shared_flavorBanner`.
- **Startup report:** `ServiceLocator.logStatus()` (see clean-architecture → Logging). The lazy-instance check is wrapped, because GetIt throws for services registered eagerly.
- **Focus nodes and controllers:** owned by the screen's `State`, passed down, always disposed. `disposables_test.dart` enforces this.
- **Orientation:** nothing is added (no lock, no rule), at the developer's request.
- **pcs reference location:** `~/Documents/Personal/pcs`, used only when asked (CLAUDE.md → Reference projects).

## 2026-12-01 — Storage behind a contract: `BaseStorageService` + `HiveStorageService`

- Same structure as the alert service: `core/services/storage_service/` holds the `BaseStorageService` contract (`abstract interface class`), the `HiveStorageService` implementation and the barrel.
- DI registers `BaseStorageService` → `HiveStorageService().init()`, and the `storageService` shortcut is typed as the contract. Callers never depend on Hive, so the backend can change in one place, and tests or features can use a fake.
- The API is unchanged. Tests moved to `test/core/services/hive_storage_service_test.dart`.

## 2026-12-01 — Offline-first with HydratedBloc, Hive storage, built-in animations

- **Offline-first through HydratedBloc, with no local database and no response-cache layer.** Each feature bloc persists its data and restores it synchronously when created, so screens show the last data on the first frame, then refresh. This is faster and simpler than a network-level cache: no extra layer, and it's already a dependency. A file/Hive response-cache interceptor was designed but dropped in favour of this.
- **Two HydratedBloc storages.** The cache (default, feature blocs) is cleared on logout via `StorageService.clearUserData()`. Preferences (theme, locale) are kept. Without the split, a logout would also reset the user's theme and language.
- **Hive replaces `shared_preferences`** (`hive_ce`, the maintained community edition; it's already used by `hydrated_bloc`). Plain `Hive.init(path)`, so no `hive_ce_flutter`. Tokens stay in `flutter_secure_storage`.
- **Storage location moved to the app-support directory** (Hive in `hive/`, caches in `hydrated_cache/` and `hydrated_preferences/`). On iOS, Documents can show in the Files app.
- **Animations: Flutter built-ins only**, at the developer's request. Page transitions come from `ThemeData.pageTransitionsTheme` (fade-forwards on Android, Cupertino on iOS). `core/motion/` adds `EntranceAnimation` and `AppAnimatedSwitcher`. New `AppMotion` tokens: `toastDuration`, `entranceSlide`, `staggerInterval`, `maxStaggeredItems`, `stagger(i)`.
- **Removed again:** `animations`, `flutter_animate`, `cached_network_image` and `flutter_cache_manager` (which pulled in `sqflite`). Network images rely on Flutter's in-memory cache.
- **New rule: no new packages without the developer's approval.**
- **Enforced:**
  - `offline_first_test.dart`: feature blocs are `Hydrated*` or carry `// cache: off — reason`;
  - `no_raw_values_test.dart` (formerly `no_raw_spacing_test`): also bans raw `Duration(...)`. The toast's raw 3 s became `AppMotion.toastDuration`.
- **Follow-up (driver app):** same storage, caching and animation setup.

## 2026-12-01 — All widget keys in one folder: `lib/core/widget_keys/`

- Keys had been spread over `core/constants/`, each feature's `presentation/`, and an `app/` barrel, which was hard to find and looked inconsistent. Now **one folder** holds them all:
  - one file per feature (`<feature>_widget_keys.dart` → `<Feature>WidgetKeys`);
  - `common_widget_keys.dart`;
  - the barrel `widget_keys.dart`.
- Keys are plain constants and never import features, so they can live in `core/` without breaking the core→features rule. The `app/` barrel was removed.
- The generator scans only this folder. The rules test also checks that each file name matches a `lib/features/` folder (or `common`) and is exported from the barrel.
- Key values unchanged.

## 2026-12-01 — Widget key classes renamed to `…WidgetKeys`

- `CommonKeys` → `CommonWidgetKeys` (`common_widget_keys.dart`), `<Feature>Keys` → `<Feature>WidgetKeys` (`<f>_widget_keys.dart`), and `app/app_keys.dart` → `app/app_widget_keys.dart`. A bare "keys" name didn't say these are widget/`ValueKey`s, as opposed to storage keys (`KeyConstants`) or navigator `GlobalKey`s.
- **Key values are unchanged** (`common_…`, `splash_splash_page`), so QA's Appium tests and the mapping are unaffected.
- The generator now discovers `*_widget_keys.dart` / `\w+WidgetKeys`. The rules test is `test/architecture/widget_keys_rules_test.dart`.

## 2026-12-01 — Widget keys split per feature, collected in one place

- **`AppTestKeys` (single file) became `CommonKeys` + one `<Feature>Keys` per feature** (`features/<f>/presentation/<f>_keys.dart`). The `…Keys` suffix is the common naming and can't be confused with navigator `GlobalKey`s. Each feature owns its keys, there are no merge conflicts in one 1,000+ line file, and the keys stay `const`-usable. A nested facade like `AppKeys.auth.x` was rejected: Dart has no nested static classes, so it would need instance getters, which aren't `const`.
- **Still one place.**
  - Developers: `lib/app/app_keys.dart` re-exports every keys class (it's in `app/` because `core/` must not import features).
  - QA: the generator discovers every keys class and writes one md/xlsx, so nothing is merged by hand.
- **New checks in `test/architecture/widget_keys_test.dart`:**
  - each class uses only its own prefix;
  - every keys class is exported from `app_keys.dart`;
  - there are no inline `Key('…')` keys;
  - the QA mapping lists exactly the declared keys, so a missed regeneration fails the tests.
- The naming, file format, dating and approval rules are unchanged from the Zippiee driver app.

## 2026-12-01 — Appium widget keys, same system as the Zippiee driver app

- **Copied the driver app's approach as-is:**
  - a central `AppTestKeys` file with `<feature>_<screen>_<element><Type>` names;
  - `// ══ Feature` / `// ── Screen` headers and an `Element | Widget | Action` doc line per key;
  - dated additions after the first rollout, and approval needed for removals or renames;
  - a uniqueness and naming test;
  - `tool/generate_key_mapping.py`, which builds the QA mapping (`docs/appium_keys_mapping.md` + `.xlsx`).

  Reasons: QA already knows this system, and the Appium tooling (Flutter integration driver, key lookups) carries over.
- **Changes from the driver app:**
  - first rollout date 2026-12-01;
  - no chat-kit key file;
  - removed the "How to use" bullets for back-button and OTP keys that don't exist here yet;
  - `AppTestKeys` follows our class-shape rule (`@immutable`, `const AppTestKeys._()`);
  - added a `keys are wired` widget test per screen, so a key can't be declared but left unused.
- **Seeded** with the splash screen (page root + app-name text).
- **Follow-up (App Template driver app):** same keys file, test and generator.

## 2026-12-01 — All custom taps go through PressableContainer

- **Rule:** custom tappable items are wrapped in `PressableContainer`. `InkWell` / `InkResponse` and tap `GestureDetector`s are banned outside it. This gives one consistent press effect across the app, and accessibility and feedback are handled in one place.
- **`PressableContainer` extended** (not replaced): `onLongPress`, `Semantics(button: true)` + `semanticLabel`, `Feedback.forTap/forLongPress` (matching Material buttons), and `AppMotion.instant` instead of a raw 100 ms.
- `UniversalImage.onTap` now uses it.
- Material buttons are exempt; they already have themed press feedback.
- **Enforced by `test/architecture/pressable_taps_test.dart`** (paren-matched, so multi-line constructors are caught; drag/pan `GestureDetector`s are allowed). Widget tests cover tap, long-press, press scale, semantics and the disabled state.
- **Follow-up (driver app):** same rule and test.

## 2026-12-01 — Class shape: abstract final, DI singletons, @immutable

- **Static-only classes are `@immutable abstract final` with a private `const ClassName._();`.** The private constructor is technically redundant with `abstract final`, but it states the intent explicitly and suppresses the implicit default constructor (pcs convention). It was added to all 35 classes. They can't be instantiated or subclassed, and access is uniform (`AppSpacing.md`). The audit found everything already compliant except the `UrlLauncherUtils` stub.
- **Singletons via GetIt, not hand-rolled.** Services, interceptors, data sources, repositories and use cases are lazy singletons registered in DI. Reasons: one shared instance, lazy creation, and they can still be swapped for fakes in tests (a `static instance` can't). `AppLogger` and `EnvironmentConfig` are the static exceptions, because they're needed before DI.
- **Blocs stay factories.** A singleton bloc would leak state between screens.
- **On performance:** static or singleton access is not measurably faster than an instance call. The gains are no duplicate instances, less allocation, and one obvious place each object comes from.
- **`@immutable`** on every value class and static holder, so the analyzer's `must_be_immutable` check guarantees `final` fields. `package:meta` was added as a direct dependency, because the domain layer must stay pure Dart.
- **Enforced by `test/architecture/class_shape_test.dart`.**
- **Follow-up (driver app):** same rules and test.

## 2026-12-01 — Spacing tokens only, and "reuse first"

- **Removed the `num` space extension** (`16.height` / `16.width`). Its whole purpose was raw numbers. Gaps are `AppSpacing.vGapMd` / `hGapMd`.
- **`PaddingX`:** `paddingAll(double)`, `paddingSymmetric` and `paddingOnly` were replaced by `withPadding(EdgeInsetsGeometry)`, so callers pass token insets (`AppSpacing.allMd`).
- **`test/architecture/no_raw_spacing_test.dart`** fails on numeric literals in `SizedBox(height/width)` and `EdgeInsets.*(…)` outside the token files. It matches across lines, because `dart format` splits these constructors. Added `findForbiddenUsagesMultiline` to `test/support/source_rules.dart`.
- **"Reuse first" rule (CLAUDE.md):** before creating anything or using a raw value, search for an existing implementation. Use it, or extend it, before creating something new in the shared place. This prevents duplicate helpers and raw values creeping in.
- **Follow-up (driver app):** same rules and tests.

## 2026-12-01 — Icons only from the developer

- **Rule:** never add icons (built-in `Icons` / `CupertinoIcons`, icon packages, downloaded or generated icon files, launcher icon). Every icon is provided by the developer as an asset and used through `Assets`. Missing icons get a `// TODO(icon)` placeholder and a request.
- **Enforced by `test/architecture/no_builtin_icons_test.dart`.**
- `UniversalImage`'s error fallback was a built-in broken-image icon. It is now a plain muted box, and callers can pass a provided icon through `errorWidget`.
- **`cupertino_icons` removed.** Nothing used it, and the rule bans it. `uses-material-design: true` stays because Flutter's own widgets (back button, etc.) need the Material icon font internally. That is framework UI, not icons we add.
- **Follow-up (driver app):** same rule and test.

## 2026-12-01 — Design stylesheet applied (colours, Poppins, typography, light theme)

- **Colour roles.** The stylesheet lists six colours with no roles, so the roles were assigned as follows:
  - black = primary (buttons, text), which suits a luxury brand;
  - green = success / "on";
  - yellow = warning / rating;
  - red = error;
  - white = background and surface;
  - light gray = muted surface.

  This mapping lives in one place (`AppLightTheme.colorScheme` and the semantic `AppColors`). If design wants green as the brand colour, change `primary` there.
- **No invented colours.** Outlines and dividers are black at the M3 opacities (38 % / 12 %). `surfaceTint` is transparent, so white surfaces stay white (M3 would otherwise tint them).
- **Typography → M3 roles.** Heading 1 → `headlineLarge`, Heading 2 → `headlineSmall`, Large Text → `titleLarge`/`titleMedium`, Body → `bodyMedium`/`bodyLarge`, Small Text → `labelLarge`. Letter spacing is 0, since the stylesheet sets no tracking and M3's defaults would add some. Line height uses Poppins' own metrics.
- **"Small Text" is 14 px / 500, the same size as Body.** Kept as specified, because it matches M3 `labelLarge` (the button/label style) exactly. If design meant a smaller caption (e.g. 12 px), change `AppTextStyles.smallText` and map it to `bodySmall`/`labelMedium`.
- **Fonts are bundled, not loaded with `google_fonts`.** That avoids a runtime download, works offline, and needs no extra package. Weights 400/500/600 come from the stylesheet. 700 is added so bold text isn't synthesized. Source: the google/fonts repository (OFL; licence in `assets/fonts/poppins/OFL.txt`).
- **Light-only.** No dark palette exists, so `AppDarkTheme.theme` is null and MaterialApp uses the light theme in dark mode. `ThemeCubit` stays, ready for when dark mode is designed.
- **Component themes:**
  - app bar: flat white, Large Text title;
  - buttons: black pill, 48 dp minimum, Small Text;
  - inputs: filled light gray, black focus ring, red error;
  - card, dialog and bottom sheet: white, with token radii;
  - switch: green when on;
  - tabs;
  - divider.
- **Follow-up (driver app):** same stylesheet, if the driver app shares the brand.

## 2026-12-01 — Layout design tokens (Material 3)

Requested by the developer: every common token except colours, fonts and text styles.

- **Values come from Material 3, not pcs.** pcs's tokens belonged to its own design ("Sovereign Heritage", green-tinted shadows). M3 is the industry standard, and it is what Flutter's widgets already use, so tokens and default component styling agree.
- **Tokens:**
  - `AppSpacing`: 4 dp grid. `smd` (12) and `mlg` (20) fill pcs's gaps without renaming its familiar `sm 8 / md 16 / lg 24`.
  - `AppRadius`: M3 shape scale, with xl = 28.
  - `AppElevation`: M3 levels 0–5 plus a theme-coloured `shadows()` helper. No colour is hard-coded.
  - New: `AppSizes` (48 dp touch target, icon / avatar / component sizes, borders), `AppMotion` (aliases of Flutter's `Durations` / `Easing`), `AppOpacity` (M3 state layers) and `AppBreakpoints` (M3 window size classes, with `context.windowSizeClass`).
- **Semantic tokens** (`AppRadius.button`, `AppElevation.card` …) use the M3 component defaults. When the design arrives, change the mapping in the token file, not at call sites.
- The CLAUDE.md rule changed from "don't invent spacing" to "use a token, never a raw value". Colours, fonts and text styles stay manual.
- **Follow-up (driver app):** same token files.

## 2026-12-01 — `AppUrls` → `ApiEndpoints`

- Renamed to `ApiEndpoints` and moved to `core/network/constants/api_endpoints.dart`, next to `network_constants`. Only the network layer and remote data sources use it, the common name for a class of API paths. `AppEndpoints` would be ambiguous, since it could mean deep links or app routes.
- **The base URL was moved out.** It's environment config, so `DioApiService` now reads it straight from `EnvironmentConfig.instance.apiBaseUrl`. `ApiEndpoints` holds only relative paths.
- **Follow-up (driver app):** same rename.

## 2026-12-01 — No `setState`

- **Rule:** `setState` is never used. Shared or loaded state goes in a Cubit/Bloc. Purely visual widget-local state uses `ValueNotifier` + `ValueListenableBuilder`. This keeps all logic in testable blocs, keeps rebuilds scoped, and gives one obvious place for every piece of state.
- `StatefulWidget` stays allowed for controller and animation lifecycles. Banning it would force workarounds for things like disposing a `TextEditingController`.
- **Enforced by `test/architecture/no_set_state_test.dart`.** Architecture tests share `test/support/source_rules.dart`.
- **Follow-up (driver app):** same rule and test.

## 2026-12-01 — Interceptor chain and a single logging service

- **Interceptors split by concern.** Connectivity, auth token, unauthorized (refresh + retry), logging. `DioApiService` takes them as a list, and DI composes the chain. Each one can be added, reordered or tested on its own, without touching the transport.
- **401 → refresh once, then retry.** `UnauthorizedInterceptor` is a plain `Interceptor` with a shared in-flight `Future`, not a `QueuedInterceptor`. With a queued interceptor, a retry that 401s again would wait behind its own handler and deadlock. Retried requests are marked in `extra`, so a second 401 signs out instead of looping.
- **`BaseAuthService.refreshToken()`** was added to the contract. If the backend has no refresh endpoint, it returns false.
- **`AppLogger` static facade + pluggable `BaseLoggerService` backends.** It's static so it works before DI and in error zones. Backends let a crash reporter be added later without changing any call sites. Console output is silent in release.
- **Rule enforced by a test**, not just documented. `no_raw_logging_test.dart` scans `lib/` for `print`, `debugPrint`, `dart:developer` and `package:logger`.
- **Follow-up (driver app):** same interceptors, logger service, rule and architecture test.

## 2026-12-01 — Generic `core/` code ported from `pcs`

Requested by the developer: copy everything in `pcs/lib/core` that isn't project-specific. This overrides the "stubs are filled manually" default for these files only.

- **Ported:** network layer, storage / internet / permission / toast-alert services, the auth and dialog **contracts**, theme and locale cubits, pagination model, extensions, infinite-scroll mixin, date/enum/svg/ui utils, validators, `CommonDivider`, `PressableContainer`, `UniversalImage`. The cubits are now provided in `app.dart`, and the services are registered in DI.
- **Not ported:**
  - Design tokens, themes and every token-styled widget (button, fields, app bars, dialogs …). Design values are set manually.
  - pcs domain code: enums, `AuthService`, router, nav bar, notifications.
  - `url_launcher` / `file_picker` / `download` utils. The packages aren't installed, and pcs had them commented out.
- **Fixed while porting:**
  - pcs's custom `FormatException` shadowed `dart:core`. It is now `DataFormatException`.
  - The 401 interceptor never called `handler.next`, so the caller's future never completed. Now it does.
  - The toast service had the error and success colours swapped. It now uses toastification's type styles.
  - Bearer tokens were logged. They are now redacted.
  - pcs had hard-coded English error strings. They are now in the ARB (`kError*`).
  - `PressableContainer` never reset its pressed flag.
  - `ThemeCubit` persisted the enum index. It now persists the name.
  - `InternetService` didn't check connectivity at startup. It now does.
- **`BaseAuthService` is a minimal contract** (`init`, `isAuthenticated`, `token`, `clearSession`). pcs's version imported the login entity from a feature, which breaks the core→features rule.
- **`appL10n`** gives validators and the network layer localized strings without a `BuildContext`, so they can be unit-tested.
- **Follow-up (driver app):** port the same files to `companion_app`.

## 2026-12-01 — Structure review against the `pcs` reference

- **Layout unchanged.** `lib/core/` and the feature layout already match the `pcs` template. Env is intentionally different (flavors + `envied`, see below).
- **Stricter analysis.** `strict-casts`, `strict-inference` and `strict-raw-types` are on, plus extra lints (relative imports, single quotes, const/final, `unawaited_futures`, `close_sinks` …). Generated code is excluded so it never blocks `flutter analyze`. Catching these at the stub stage costs nothing; adding them later means mass rewrites.
- **Barrels completed.** Added `core/global/global.dart`, `core/localization/localization.dart` and `navigation_args/navigation_args.dart`, and added navigation_service to `services.dart`. `router.dart` stays out of the barrel because it imports feature screens, and `core/` must not depend on `features/`.
- **pubspec tidied.** Removed the `flutter create` boilerplate comments and grouped the dependencies by concern. Versions and the lockfile are unchanged.
- **Follow-up (driver app):** apply the same `analysis_options.yaml`, barrels and pubspec grouping to `companion_app` once it is created.

## 2026-12-01 — Project setup (`feature/2026-12-01-project-setup`)

- **Three flavors** (`development`, `staging`, `production`) with IDs `com.example.template{.dev,.staging,}`. Customer prefix because the driver app shares the org (`com.example.template_driver…`).
- **env via `envied`**, not `flutter_dotenv`. Follows the flavor guide, which supersedes the env section of the structure template. Values are obfuscated at build time and secrets are git-ignored.
- **Structure only, stub files.** Design tokens, themes, services, network and widgets are empty stubs, filled in manually. Only the wiring needed to run (bootstrap, DI, router, navigation service, bloc observer, splash) is implemented.
- **compileSdk / targetSdk 37** (highest installed). `permission_handler` 13.x requires compileSdk ≥ 37.
- **AGP 9.2.1 + Gradle 9.8.1** (template had 9.1.0 / 9.3.1). AGP 9.1 doesn't officially support SDK 37; 9.2.1 needs Gradle ≥ 9.4.1.
- **iOS uses Swift Package Manager** (Flutter 3.47 default), so there is no Podfile. The xcconfigs still `#include?` the Pods files so CocoaPods would work if it comes back.
- **iOS env pre-action is merged into the scheme's existing `<PreActions>`**. A second `<PreActions>` block is silently ignored by Xcode, so `DartDefines.xcconfig` was never written.
- **`flutter_gen` output** is `lib/generated/assets.gen.dart` (current flutter_gen naming; the template said `assets.dart`).
- **Firebase deferred** until a Firebase project exists per flavor.

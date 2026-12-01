# App Template customer app: working rules

Industry-level Flutter template: Clean Architecture + BLoC, three flavors, offline-first, enforced rules. Rename the package, app IDs and app name for each new project (see README). The knowledge base is in `docs/` (start at `docs/README.md`).

## Working efficiently (save tokens)
- Read only what the task needs: `grep`/`sed -n` for the relevant lines, never whole large files. Don't re-read a file you just edited.
- Batch related edits into one step. Run `flutter analyze` / `flutter test` once at the end of a change, not after every edit. Pipe output through `tail` / `grep` to keep it short.
- Skip exploratory checks whose answer is already in the KB or this file.
- Planted-violation checks are for **new** rule tests only.
- Replies: short. Say what changed, what was verified, and what's open. No restating the request, and no long tables unless asked.

## Reference projects
- **pcs** (the template this app's structure came from): `~/Documents/Personal/pcs`. Use it as a reference **only when the developer asks**, and never copy project-specific code from it.
- **Zippiee driver app** (source of the widget-key system and `tool/` scripts): `~/AndroidStudioProjects/zippiee/zippiee_mobile_driver`.

## Reuse first: check before you create
Before writing anything new or using a raw value, search the code for something that already does it:
- tokens (`core/design_system/tokens/`), extensions, utils, validators, mixins, widgets, services, l10n strings, `ApiEndpoints`;
- an existing feature that solved the same problem.

Then, in order:
1. **It exists:** use it.
2. **Something close exists:** extend it. Add a token, a parameter, a method, a variant or an ARB key to the existing file instead of creating a parallel one.
3. **Nothing fits:** create it in the right shared place (`core/` if more than one feature can use it), add it to the barrel, then use it.

Never duplicate a helper, widget or value. Never fall back to a raw value (number, colour, string, URL) because looking was skipped. Mention in your reply what you reused or extended.

## Knowledge base (KB) — always maintain it
- Read the relevant KB docs before changing structure, flavors, env, dependencies or conventions.
- Every change that affects any of these updates the matching doc **in the same commit**:
  - folders / new feature → `docs/project/folder-structure.md`
  - flavors, IDs, env keys → `docs/project/environments.md`
  - packages / toolchain versions → `docs/project/dependencies.md`, `docs/project/setup.md`
  - architecture / naming conventions → `docs/architecture/clean-architecture.md`
  - any non-obvious choice → a dated entry in `docs/project/decisions.md`
- Update the `Last updated` date and the Status table in `docs/README.md` when they change.
- New feature: write `docs/plans/<feature>_plan.md` from `docs/templates/plan-template.md` first; implement only after it's approved.
- Never leave the KB describing something the code no longer does.

## Shared structure with the driver app
- Customer and driver use the same `lib/` layout, flavors, toolchain and rules (`docs/project/shared-structure.md`).
- A change to shared structure or conventions here is mirrored in the driver app (and its KB), or listed as a follow-up in `docs/project/decisions.md`.

## Structure
- Follow `docs/project/folder-structure.md` exactly. Feature code lives in `lib/features/<feature>/{data,domain,presentation}` plus `inject_<feature>.dart`.
- Layering: Screen → Bloc → UseCase → Repository → DataSource → ApiService (`docs/architecture/clean-architecture.md`).
- Every `core/` subfolder has a barrel (`<folder>.dart`); add new files to it.
- Colours, font and text styles come from the design stylesheet (`AppColors`, `AppFonts`, `AppTextStyles`, mapped into `AppLightTheme`). Never add a colour or text style that isn't in the stylesheet; derive from the palette with `AppOpacity` if needed. In widgets, read them from the theme (`context.colors`, `context.text`), never `Color(0x…)` or a raw `TextStyle`.
- Dark mode is not designed yet. Don't invent a dark palette.
- **Never add icons yourself.** No `Icons.*`, no `CupertinoIcons.*`, no icon packages, no downloaded or generated icon files (app launcher icon included). The developer provides every icon as an asset (`assets/svgs/`, `assets/images/`), used through the generated `Assets` class. If a screen needs an icon that hasn't been provided, leave a clearly marked `// TODO(icon): <name>` placeholder and ask for it. `test/architecture/no_builtin_icons_test.dart` enforces this.
- Remaining stub files in `core/` (styled widgets, notification service …) are filled in manually. Do not implement a stub unless asked.
- Layout tokens are defined (Material 3): `AppSpacing`, `AppRadius`, `AppElevation`, `AppSizes`, `AppMotion`, `AppOpacity`, `AppBreakpoints`. Never hard-code a spacing, radius, size, duration or opacity in UI; use a token. If none fits, add one to the token file rather than using a raw number.
- Durations and curves use `AppMotion` only (no raw `Duration(...)`).
- Spacing uses tokens only: gaps `AppSpacing.vGapMd` / `hGapMd`, padding `AppSpacing.allMd` / `hMd` / `screen` or `child.withPadding(AppSpacing.card)`. There is no `16.height`-style extension, on purpose. `test/architecture/no_raw_values_test.dart` fails on raw numbers in `SizedBox` / `EdgeInsets` and raw `Duration(...)`.

## Class shape
- **Static-only classes** (tokens, constants, utils, validators, theme builders): `@immutable abstract final class` with a private `const ClassName._();` as the first member. Never instantiated or subclassed; access as `ClassName.member`.
- **Services, interceptors and data sources are singletons owned by GetIt** (`registerLazySingleton` / `registerSingletonAsync`). Construct them only in `injection_container.dart` or `inject_<feature>.dart`; resolve them everywhere else (`getIt<X>()` or a shortcut). No hand-rolled `static instance` singletons. The only exceptions are `AppLogger` and `EnvironmentConfig`, which must exist before DI.
- **Blocs are registered as factories, not singletons.** One instance per screen, so state never leaks between screens.
- **`@immutable` with all fields `final`** on every value class: models, entities, params, request models, bloc states and events, navigation args, responses, exceptions. Use a `const` constructor where possible. Import `immutable` from `package:meta/meta.dart` in pure-Dart files and the domain layer (Flutter files get it from `foundation`/`widgets`). Widget `State<T>` classes are exempt.
- `test/architecture/class_shape_test.dart` enforces all of the above.

## Flavors and env
- Three flavors: `development`, `staging`, `production`. IDs: `com.example.template.dev`, `.staging`, and `com.example.template`.
- Always run and build with all three flags for the same flavor: `--flavor <f> -t lib/main_<f>.dart --dart-define-from-file=env/.env.<f>`. Prefer the scripts, which do this for you, check the env file and regenerate env classes first:
  - `tool/run.sh <dev|staging|prod> [debug|profile|release] [args]`
  - `tool/build_flavor.sh <dev|staging|prod> <apk|appbundle|ipa> [args]`
- Development and staging show a corner banner (DEV / STAGING, `lib/app/flavor_banner.dart`). Production shows none. Flutter's DEBUG banner is off.
- Every URL, key or secret lives in `env/.env.<flavor>` only and is read through `EnvironmentConfig.instance`. Never hard-code one in Dart, Gradle, xcconfig, `Info.plist` or `AndroidManifest`.
- New key: follow the checklist in `docs/project/environments.md`; add it to `env/.env.example` with a placeholder value only.
- Never commit `env/.env.<flavor>` files and never print key values.
- Startup code goes in `lib/app/bootstrap.dart`, never in the `main_<flavor>.dart` entry points.

## Appium widget keys (standing rule)
Same system as the Zippiee driver app. It applies to every task that adds or changes UI: new screens, sheets, dialogs and widgets, or edits to existing ones.

1. **Every new or changed widget gets keys.** Add an entry for everything a test would find, tap, type into or read, then wire it in with a `key:` argument only, with no UI or behaviour change. Where it goes:
   - all keys live in **one folder**, `lib/core/widget_keys/`, one file per feature: `<feature>_widget_keys.dart` → `<Feature>WidgetKeys` (values prefixed with the feature name in lowerCamelCase);
   - shared widgets: `common_widget_keys.dart` → `CommonWidgetKeys` (values prefixed `common_`);
   - a new file is exported from the barrel `lib/core/widget_keys/widget_keys.dart`, the single import for all keys;
   - no inline `Key('…')` / `ValueKey('…')` anywhere else.
   - Naming: `<feature>_<screen>_<element><Type>`, with lowerCamelCase parts (e.g. `auth_signIn_phoneField`).
   - Every page root (`Scaffold`) gets `<feature>_<screen>_page`.
   - Shared widgets use the `common_` prefix and set their key as a default (e.g. a back button defaults to `common_shared_backButton` unless one is passed).
   - List items use a stable id from the data (booking id, vehicle id) through a key builder, never an index.
   - Keep the file format: `// ══ Feature:` / `// ── Screen: <name> | <path>` headers and a `/// Element | Widget | Action` line above each key.
   - Guide: `docs/project/widget-keys.md`.
2. **Mark new keys with a date.** A key added after the first rollout (2026-12-01) ends its doc line with `| added YYYY-MM-DD`. For a rename, use `| added YYYY-MM-DD, renamed from <old key>`.
3. **Regenerate the mapping in the same change:** `python3 tool/generate_key_mapping.py`. It updates `docs/appium_keys_mapping.md` and `.xlsx`.
4. **Removing or renaming a key needs approval first,** because Appium tests may depend on it. If approved, leave `// removed YYYY-MM-DD: <key value> (<reason>)` in that screen's section.
5. **Done check:**
   - the keys exist and are wired;
   - a `<Feature>WidgetKeys are wired` widget test finds them (`test/features/<f>/presentation/<f>_widget_keys_test.dart`);
   - `test/architecture/widget_keys_rules_test.dart` passes (unique values, naming, feature prefix, barrel export, no inline keys, mapping up to date);
   - the md and xlsx are regenerated.

   The final message lists the keys added.

## Tappable items
- Every custom tappable item (card, tile, list row, image, container, icon) is wrapped in `PressableContainer(onTap: …)`. It gives the press-scale effect, platform tap feedback, button semantics and `onLongPress`.
- Never `InkWell` / `InkResponse`, and never `GestureDetector` with `onTap`/`onLongPress`/`onDoubleTap`. A `GestureDetector` for drags and pans is fine.
- Material buttons (`FilledButton`, `OutlinedButton`, `TextButton`, `IconButton`) already have themed feedback. Don't wrap them.
- Pass `semanticLabel` when the child has no readable text. `test/architecture/pressable_taps_test.dart` enforces this rule.

## State management
- Never use `setState`. Screen and feature state lives in a Cubit/Bloc. Purely visual, widget-local state (password visibility, a tab index nothing else reads) uses `ValueNotifier` + `ValueListenableBuilder`.
- `StatefulWidget` is still allowed for owning and disposing controllers, focus nodes and animations.
- `test/architecture/no_set_state_test.dart` fails the build if `setState` appears in `lib/`.

## Storage
- Storage goes through the `BaseStorageService` contract (`getIt<BaseStorageService>()` / the `storageService` shortcut), like `BaseAlertService`. The implementation is `HiveStorageService`: local key-value storage is a **Hive** (`hive_ce`) box. There is no `shared_preferences`. Never depend on `HiveStorageService` directly.
- **Tokens and anything sensitive** go in `flutter_secure_storage` (`storageService.setSecureString`), never in Hive.
- Keys and folder names live in `KeyConstants`. `Hive.init` and the HydratedBloc storages are set up in `bootstrap.dart` (app-support directory).

## Offline-first (HydratedBloc cache)
- The app is offline-first, with **no local database**. Screen data is cached by **HydratedBloc**: every feature bloc/cubit extends `HydratedBloc`/`HydratedCubit`, so it restores its last state instantly on open, then refreshes from the network. The app never looks empty, even offline.
- `toJson` stores **data only** (never `apiStatus` or error messages). `fromJson` returns the data with `ApiStatus.initial`. Return `null` on bad data; the bloc then starts fresh and doesn't crash.
- Blocs for a single item (booking details …) override `id` (e.g. the booking id), so each item caches separately.
- Keep cached state small: the first page of a list, not every page loaded.
- UI: show the cached data whenever it exists. A full-screen loader appears only when there is no data. If a refresh fails while data is shown, keep the data and show an alert (offline / error).
- Forms, login/OTP, payment and anything sensitive are **not** cached: plain `Bloc`/`Cubit` with `// cache: off — <reason>` directly above the class.
- Logout: `AuthService.clearSession()` calls `storageService.clearUserData()` (tokens + all cached screen data). Theme/locale use a separate preferences storage and survive logout.
- `test/architecture/offline_first_test.dart` enforces the HydratedBloc / `cache: off` rule.

## Animations
- **Flutter's built-in animation APIs only.** No animation packages; Lottie is already a dependency and is used only for designer-provided files.
- Page transitions come from the theme (`pageTransitionsTheme`: Material fade-forwards on Android, native slide on iOS). Never add per-route transitions without a reason.
- Entrances: `EntranceAnimation` (fade + slight rise; `delay: AppMotion.stagger(i)` for lists). State changes: `AppAnimatedSwitcher`. Both live in `core/motion/`. Otherwise use implicit widgets (`AnimatedOpacity`, `AnimatedContainer`, `AnimatedAlign`, `AnimatedSize`, `TweenAnimationBuilder`) before writing an `AnimationController`.
- Durations and curves come from `AppMotion` only. `test/architecture/no_raw_values_test.dart` fails on raw `Duration(...)`.
- Keep animations cheap: animate opacity and transforms (no relayout), keep them short, play them once (no endless loops except loaders), and respect "reduce motion" (`MediaQuery.disableAnimationsOf`). The `core/motion` widgets already do.

## Focus nodes and controllers
- Create `FocusNode`s, `TextEditingController`s, `ScrollController`s and `PageController`s as **fields of the screen's `State`** (the screen owns them). Dispose every one in `dispose()`, then pass them down to child widgets as parameters.
- Never create one inline as an argument (`focusNode: FocusNode()`), in `build`, in a `StatelessWidget` or in a bloc.
- Shared widgets (`core/widgets`) accept `focusNode` / `controller` parameters and never create their own.
- Move focus with the passed nodes (`onFieldSubmitted: (_) => _passwordFocus.requestFocus()`). Unfocus with `context.unfocus()`.
- `test/architecture/disposables_test.dart` fails on an inline creation or a missing `.dispose()`.

## Logging
- All logging goes through `AppLogger` (`core/services/logger_service/`): `AppLogger.debug/info/warning/error(msg, tag:, error:, stackTrace:)`.
- Never use `print`, `debugPrint`, `dart:developer` `log` or `package:logger` directly. `test/architecture/no_raw_logging_test.dart` fails the build if you do.
- Never log secrets (tokens, passwords, OTPs). `LoggingInterceptor` masks them in HTTP logs.
- At startup, `ServiceLocator.logStatus()` logs one line per service (✓ ready · implementation · init time, ○ lazy, – not registered) and the total startup time (tag `Startup`). Add new core services to that report.

## Dependencies and toolchain
- **Don't add packages unless the developer asks or approves.** Prefer Flutter's built-in APIs and the packages already in `pubspec.yaml`. If a package seems necessary, propose it (why, size, alternatives) and wait.
- Use the latest package versions: `flutter pub add <pkg>`, then `flutter pub outdated --no-transitive`. Record anything held back in `docs/project/dependencies.md`.
- Android compiles and targets the highest installed SDK (currently 37). Keep AGP/Gradle versions that officially support it; don't suppress SDK warnings.
- Before using a package, read its pub.dev README (native setup) and check the API in `~/.pub-cache/hosted/pub.dev/<package>-<version>/`.

## Git
- Branches: `feature/YYYY-MM-DD-<name>`, `fix/YYYY-MM-DD-<name>`, branched from `main`.

## Done check
- `flutter analyze` has no issues and `flutter test` passes.
- After env or asset changes: `dart run build_runner build --delete-conflicting-outputs`.
- KB updated (see above).
- UI changed: Appium keys added and wired, `python3 tool/generate_key_mapping.py` run (see "Appium widget keys").

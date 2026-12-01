# Environments and flavors

## Flavors and IDs

| Flavor | Android applicationId / iOS bundle ID | App name (from env) | Entry point | Env file |
|---|---|---|---|---|
| development | `com.example.template.dev` | `App Template Dev` | `lib/main_development.dart` | `env/.env.development` |
| staging | `com.example.template.staging` | `App Template Stg` | `lib/main_staging.dart` | `env/.env.staging` |
| production | `com.example.template` | `App Template` | `lib/main_production.dart` | `env/.env.production` |

Development and staging show a corner **banner** (`DEV` green / `STAGING` yellow; `AppEnvironment.bannerLabel`, `lib/app/flavor_banner.dart`). Production shows none, and Flutter's DEBUG banner is disabled.

Run and build with `tool/run.sh` / `tool/build_flavor.sh` (they check the env file and regenerate env classes first). See README §4–5.

All IDs start with the `com.example.template` prefix. The driver app uses `com.example.template_driver` with the same suffixes. All three flavors can be installed side by side.

## How values flow

```
env/.env.<flavor>
 ├─ envied (build_runner) ──▶ lib/config/env/env_<flavor>.g.dart ──▶ EnvironmentConfig.instance (Dart)
 ├─ android/app/build.gradle.kts reads the file ──▶ resValue / manifestPlaceholders (Android)
 └─ ios/scripts/write_dart_defines_xcconfig.sh (scheme pre-action) ──▶ ios/Flutter/DartDefines.xcconfig ──▶ Info.plist $(KEY)
```

- Only `env/.env.example` is committed. `env/.env.*`, `*.g.dart` under `lib/config/env/` and `ios/Flutter/DartDefines.xcconfig` are git-ignored.
- Dart reads values only through `EnvironmentConfig.instance` (`lib/config/env/environment_config.dart`).
- `bootstrap()` throws at startup if the native flavor and the Dart entry point don't match.

## Current keys

| Key | Dart | Android | iOS |
|---|---|---|---|
| `FLAVOR` | — (checks) | dart-define match | dart-define match |
| `APP_NAME` | `EnvironmentConfig.appName` | `@string/app_name` (resValue) | `CFBundleDisplayName = $(APP_NAME)` |
| `API_BASE_URL` | `EnvironmentConfig.apiBaseUrl` → Dio `baseUrl` (set in `DioApiService`) | — | — |

## Android

`android/app/build.gradle.kts`:
- `appFlavors` maps flavor → `applicationIdSuffix` (`.dev`, `.staging`, none).
- `readEnvFile(flavor)` parses `../env/.env.<flavor>`; dart-defines override it when their `FLAVOR` matches.
- `resValue("string", "app_name", …)`. `AndroidManifest.xml` uses `android:label="@string/app_name"`.
- Namespace and `MainActivity` package: `com.example.template`.
- Firebase (later): one `google-services.json` per flavor in `android/app/src/<flavor>/`.

## iOS

- Build configurations: `Debug|Release|Profile-<flavor>` (9), plus the original `Debug/Release/Profile`. Created with the `xcodeproj` gem.
- One xcconfig per configuration in `ios/Flutter/` (e.g. `Debug-staging.xcconfig`):
  ```
  #include? "Pods/Target Support Files/Pods-Runner/Pods-Runner.debug-staging.xcconfig"
  #include "Generated.xcconfig"
  APP_NAME = App Template          // fallback
  #include? "DartDefines.xcconfig"
  ```
  The `Pods` include is optional (`#include?`). It is inert while plugins use Swift Package Manager and becomes active if CocoaPods returns.
- `PRODUCT_BUNDLE_IDENTIFIER` is set per configuration (Runner + `RunnerTests`).
- Shared schemes `development`, `staging`, `production` (`ios/Runner.xcodeproj/xcshareddata/xcschemes/`). Each has a Build pre-action that runs `ios/scripts/write_dart_defines_xcconfig.sh` (Provide build settings from: Runner).
- No Podfile: Flutter 3.47 uses Swift Package Manager. If a plugin later forces CocoaPods and Flutter generates a Podfile, add the nine `'<Mode>-<flavor>' => :debug/:release` entries to its `project 'Runner', {…}` block.
- Firebase (later): one `GoogleService-Info.plist` per flavor, copied into `Runner/` by a build phase based on `${CONFIGURATION#*-}`.

## Adding a new env key (checklist)

1. Add it to `env/.env.example` (placeholder) and every `env/.env.<flavor>`.
2. `EnvKeys` + a getter on `EnvValues`.
3. `@EnviedField` + override in `EnvDevelopment`, `EnvStaging`, `EnvProduction`.
4. A getter on `EnvironmentConfig`.
5. Native only: read it in `build.gradle.kts` (`resValue` / `manifestPlaceholders`) and add it to `NATIVE_KEYS` in the iOS script (and a fallback in the xcconfigs if needed).
6. `dart run build_runner build --delete-conflicting-outputs`.
7. Update the **Current keys** table above.

## Adding a new flavor

Add it to `AppEnvironment`, add a `main_<flavor>.dart`, `env_<flavor>.dart` and `env/.env.<flavor>`, add it to `appFlavors` in Gradle, then create the three iOS configs, xcconfigs and scheme. Update this doc.

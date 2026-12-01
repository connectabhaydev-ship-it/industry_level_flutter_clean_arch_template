# Folder structure

Source templates: `PROJECT_STRUCTURE.md` (Clean Architecture + BLoC) and `env_flavor_setup_guide.md` (flavors). Where they conflict, the **flavor guide wins** on env/config: `envied` + `env/` + `main_<flavor>.dart` replaces `flutter_dotenv` + root `.env.*` + `main.dart`.

`core/` is partly implemented — see the ✅ markers in [`lib/core/`](#libcore). The rest are stubs filled in manually.

## Root

```
industry_level_bloc_flutter_template/
├── android/                 # Flavors in app/build.gradle.kts (see environments.md)
├── ios/
│   ├── Flutter/             # {Debug,Release,Profile}-{flavor}.xcconfig
│   └── scripts/             # write_dart_defines_xcconfig.sh (scheme pre-action)
├── assets/
│   ├── fonts/               # one subfolder per family: poppins/ (400/500/600/700 + OFL.txt)
│   ├── ic_launcher/
│   ├── images/
│   ├── lottie/
│   └── svgs/
├── docs/                    # Knowledge base (this folder); appium_keys_mapping.md/.xlsx are generated
├── tool/                    # run.sh, build_flavor.sh (+ flavor_common.sh), generate_key_mapping.py — scripts ported from the Zippiee driver app
├── env/
│   ├── .env.example         # committed
│   └── .env.{development,staging,production}   # git-ignored
├── lib/
├── test/                    # mirrors lib/ (test/core/network/…, test/config/…)
│   ├── architecture/        # rule checks over lib/: disposables (focus nodes/controllers), no raw logging, no setState, no built-in icons, no raw spacing/durations, offline-first blocs, class shape (abstract final / DI singletons / @immutable), taps via PressableContainer (helper: support/source_rules.dart)
│   └── support/             # FakeEnvValues, FakeAuthService, FakeHttpAdapter, RecordingLogger, InMemoryHydratedStorage
├── .idea/runConfigurations/ # Android Studio run configs per flavor (committed)
├── .vscode/launch.json      # VS Code run configs per flavor
├── CLAUDE.md                # Working rules
├── analysis_options.yaml    # flutter_lints + strict typing + extra lints (clean-architecture.md)
├── l10n.yaml
└── pubspec.yaml             # flutter_gen config lives here
```

## `lib/`

```
lib/
├── main_development.dart     # bootstrap(AppEnvironment.development, EnvDevelopment())
├── main_staging.dart
├── main_production.dart
├── app/
│   ├── app_keys.dart         # single import for all Appium widget keys (CommonWidgetKeys + every <Feature>WidgetKeys)
│   ├── bootstrap.dart        # flavor check, EnvironmentConfig, BlocObserver, storage, DI + startup status log, runApp
│   ├── flavor_banner.dart    # DEV / STAGING corner banner (none in production)
│   └── app.dart              # MaterialApp.router (themes, l10n, router)
├── config/env/               # AppEnvironment, EnvKeys, EnvValues, Env<Flavor>, EnvironmentConfig, env.dart barrel
├── injection_container.dart  # getIt + ServiceLocator.setup() + service shortcuts
├── generated/
│   └── assets.gen.dart       # flutter_gen output — DO NOT EDIT
├── core/
└── features/
```

## `lib/core/`

✅ = implemented (generic code ported from the `pcs` reference, 2026-12-01). Everything else is a **stub** (empty class + one-line purpose comment), filled in manually — keep the file and class names.

```
core/
├── constants/          constants.dart (barrel)
│   ├── app_constants     ✅ pagination defaults, scroll offset, OTP length
│   ├── common_keys       ✅ Appium keys for shared widgets (`common_…`; see widget-keys.md)
│   └── app_strings, key_constants          stubs
├── design_system/      design_system.dart (barrel)
│   ├── tokens/         ✅ app_spacing, app_radius, app_elevation, app_sizes, app_motion, app_opacity,
│   │                      app_breakpoints (Material 3 values — see clean-architecture.md § Design tokens)
│   │                   ✅ app_colors, app_fonts, app_text_styles (from the design stylesheet)
│   └── theme/          ✅ app_light_theme; app_dark_theme = null until a dark palette is designed
│       └── component_themes/   ✅ one class per component, `light(ColorScheme)`: custom_app_bar_theme,
│                               custom_button_theme (filled/elevated/outlined/text), custom_card_theme,
│                               custom_bottom_sheet_theme, custom_input_decoration_theme, custom_dialog_theme,
│                               custom_switch_theme, custom_tab_bar_theme
├── enums/              one enum per file + enums.dart barrel
├── extensions/         ✅ context_ (theme, l10n, media query), map_ (removeNullOrEmpty),
│                          widget_ (skeletonize, pull-to-refresh, withPadding(EdgeInsets)) + extensions.dart barrel
├── global/             global.dart barrel
│   ├── cubits/         ✅ theme_cubit, locale_cubit (HydratedCubit, provided in app.dart)
│   ├── states/         ✅ locale_state
│   ├── models/         ✅ pagination_model
│   └── observer/       ✅ bloc_observer (AppBlocObserver)
├── localization/       localization.dart barrel
│   ├── app_locale.dart ✅ SupportedLanguage enum + AppLocale.supportedLocales
│   ├── app_l10n.dart   ✅ `appL10n` — strings without a BuildContext (validators, network, services)
│   └── l10n/           app_en.arb (+ generated app_localizations*.dart)
├── mixins/             ✅ infinite_scroll_mixin + mixins.dart barrel
├── motion/             ✅ EntranceAnimation, AppAnimatedSwitcher + motion.dart barrel (Flutter built-ins only)
├── network/            ✅ network.dart barrel
│   ├── api_response/   ApiStatus (+ isLoading/isSuccess…) + ApiResponse<T>
│   ├── app_exception/  AppExceptions + one subclass per failure (BadRequest, UnAuthorized, NotFound …)
│   ├── constants/      api_endpoints (endpoint paths, relative to env base URL), network_constants (timeouts, content types, auth header)
│   ├── dio/            ApiService (abstract) + DioApiService (HTTP calls + error mapping; takes interceptors)
│   ├── interceptors/   one class per concern + interceptors.dart barrel:
│   │                     connectivity_, auth_token_, unauthorized_ (refresh + retry / sign-out), logging_
│   └── utils/          api_error_parser (server error body → message)
├── services/           services.dart barrel (everything except router.dart — see clean-architecture.md)
│   ├── alert_service/  ✅ BaseAlertService + ToastAlertService (+ alert_service.dart barrel)
│   ├── logger_service/ ✅ AppLogger (static facade — the only way to log), BaseLoggerService,
│   │                      ConsoleLoggerService (package:logger, silent in release) + logger_service.dart barrel
│   ├── auth_service/   ✅ BaseAuthService contract only — AuthService comes with the auth feature
│   ├── dialog_service/ ✅ BaseDialogService contract only — implementation comes with the design system
│   ├── navigation_service/
│   │   ├── navigation_service.dart   ✅ BaseNavigationService + global navigatorKey
│   │   ├── router.dart               ✅ GoRouter + appRoute() helper
│   │   ├── bottom_nav_bar_wrapper.dart   stub
│   │   └── navigation_args/          typed `extra` args + navigation_args.dart barrel
│   ├── notification_service/  model/, navigator/, service/ — stubs (after Firebase)
│   ├── storage_service/ ✅ BaseStorageService + HiveStorageService (Hive local, secure storage, screen-cache clearing) + storage_service.dart barrel
│   ├── internet_service ✅, permission_service ✅
│   └── file_picker_service, download_service   stubs (need file_picker / file saver packages)
├── utils/              utils.dart barrel
│   ├── date_time_utils, enum_utils, svg_utils, ui_utils   ✅
│   └── url_launcher_utils                                 stub (needs url_launcher)
├── validators/         ✅ app_validators (localized) + validators.dart barrel
├── widget_keys/        ✅ ALL Appium widget keys, one file per feature (see widget-keys.md)
│   ├── widget_keys.dart          barrel — the one import
│   ├── common_widget_keys.dart   CommonWidgetKeys (shared widgets, `common_…`)
│   └── <feature>_widget_keys.dart   <Feature>WidgetKeys (`<feature>_…`), e.g. splash_widget_keys.dart
└── widgets/            widgets.dart barrel
    ├── common_divider, universal_image   ✅ (theme-driven)
    ├── pressable_container   ✅ the only tap wrapper for custom items (press scale, feedback, semantics)
    ├── app_loading_indicator, buttons/app_button, text_fields/custom_form_field   stubs
    └── app_bars/ bottom_nav_bar/ bottom_sheets/ checkboxes/ dialogs/ dropdowns/
        otp_fields/ pull_to_refresh/ radio_buttons/   empty — styled widgets come with the design system
```

**Barrels:** every `core/` subfolder exposes one `<folder>.dart` exporting its files. When you add a file, add it to the barrel.

## `lib/features/<feature>/`

```
features/<feature>/
├── inject_<feature>.dart
├── data/
│   ├── data_sources/{local,remote}/<feature>_{local,remote}_data_source.dart
│   ├── models/<thing>_model.dart, models/request/<thing>_request_model.dart
│   └── repositories/<feature>_repository_impl.dart
├── domain/
│   ├── entities/<thing>_entity.dart, <thing>_param.dart
│   ├── repositories/<feature>_repository.dart
│   └── use_cases/<feature>_use_case.dart
└── presentation/
    ├── bloc/<flow>/<flow>_{bloc,event,state}.dart
    ├── screens/
    └── widgets/
```

Current features: `splash` (placeholder screen that shows the app name and flavor).

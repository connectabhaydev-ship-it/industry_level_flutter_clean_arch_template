# Shared structure: customer and driver apps

App Template has two Flutter apps in `~/AndroidStudioProjects/AppTemplate/`:

| App | Folder / package | ID prefix |
|---|---|---|
| Customer | `industry_level_bloc_flutter_template` | `com.example.template` |
| Driver | `companion_app` | `com.example.template_driver` |

Both use the **same** structure, flavors and KB:
- Same `lib/` layout ([folder-structure.md](folder-structure.md)) and architecture rules.
- Same three flavors with the same ID suffixes: `.dev`, `.staging`, none for production.
- Same env mechanism, toolchain (AGP / Gradle / SDK 37) and `CLAUDE.md` rules.
- Same `docs/` layout.

## Creating the driver app from this one

1. `flutter create --org com.example --project-name companion_app --platforms android,ios companion_app`
2. Copy `lib/`, `test/`, `env/.env.example`, `l10n.yaml`, `docs/`, `CLAUDE.md`, `.vscode/`, `.idea/runConfigurations/`, `ios/scripts/` and the `pubspec.yaml` deps / `flutter:` / `flutter_gen:` sections.
3. Replace `package:industry_level_bloc_flutter_template/` with `package:companion_app/`, and `com.example.template` with `com.example.template_driver` (Gradle namespace + applicationId, `MainActivity` package, iOS bundle IDs).
4. Apply the Android Gradle changes (flavors, compileSdk/targetSdk 37, AGP 9.2.1, Gradle 9.8.1) and the iOS configs/xcconfigs/schemes ([environments.md](environments.md)). Merge the env pre-action into the scheme's **existing** `<PreActions>` block.
5. Update the docs' app names and IDs.

## Keeping them in sync

A change to shared structure or conventions in one app (new `core/` folder, flavor change, new rule) gets mirrored in the other app, and both KBs are updated. Note it in [decisions.md](decisions.md).

# App Template Customer App — Knowledge Base

Last updated: 2026-12-01

The KB for `industry_level_bloc_flutter_template`, the industry-level Flutter template. Apps created from it share the same structure, flavors and KB layout; see [project/shared-structure.md](project/shared-structure.md).

Keep this KB current: every change that touches structure, flavors, env keys, dependencies or conventions updates the matching doc **in the same commit** (rule in `CLAUDE.md`).

## Index

| Doc | What it covers |
|---|---|
| [project/setup.md](project/setup.md) | Toolchain, first run, everyday commands |
| [project/folder-structure.md](project/folder-structure.md) | Root, `lib/`, `core/` and feature layout |
| [project/environments.md](project/environments.md) | Flavors, bundle IDs, env files, Android/iOS wiring, adding a key |
| [architecture/clean-architecture.md](architecture/clean-architecture.md) | Layers, data flow, code patterns, naming, new-feature checklist |
| [project/dependencies.md](project/dependencies.md) | Packages and versions, toolchain versions |
| [project/shared-structure.md](project/shared-structure.md) | How the driver app mirrors this project |
| [project/widget-keys.md](project/widget-keys.md) | Appium widget keys: naming, file format, mapping generator |
| [project/decisions.md](project/decisions.md) | Decision log (why things are the way they are) |
| [plans/](plans/) | Feature plans (`<feature>_plan.md`), written before implementation |
| [templates/plan-template.md](templates/plan-template.md) | Template for a feature plan |

## Status

| Area | State |
|---|---|
| Project + 3 flavors (Android + iOS) | Done |
| Folder structure (`core/`, `features/`) | Done |
| Layout tokens (spacing, radius, elevation, sizes, motion, opacity, breakpoints) | Done — Material 3 values |
| Colours, fonts (Poppins), text styles, light theme + component themes | Done — from the design stylesheet |
| Dark theme | Pending — needs a dark palette from design |
| Network, services, extensions, validators, global cubits | Done — generic code ported from `pcs` (see decisions.md) |
| Appium widget keys (`CommonWidgetKeys` + `<Feature>WidgetKeys`, all in `core/widget_keys/` with one barrel, mapping generator) | Done — splash keyed; every new UI adds keys |
| Offline-first (HydratedBloc cache, Hive storage, secure tokens) | Done — rule enforced by test; feature blocs adopt it as they're built |
| Animations (Flutter built-ins, `core/motion`, themed page transitions) | Done |
| Interceptor chain + `AppLogger` logging service | Done — raw logging is blocked by an architecture test |
| Styled widgets (buttons, fields, app bars, dialogs) | Stubs — come with the design system |
| Auth service implementation | Pending — comes with the authentication feature |
| Firebase / push notifications | Pending (`flutterfire configure` per flavor) |
| Launcher icons / splash | Pending (`flutter_launcher_icons.yaml`, `flutter_native_splash.yaml`) |
| Release signing (Android) | Pending — release still uses the debug key |

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:hive_ce/hive.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';

import '../config/env/env.dart';
import '../core/constants/constants.dart';
import '../core/global/global.dart';
import '../core/services/logger_service/logger_service.dart';
import '../injection_container.dart';
import 'app.dart';

/// Shared startup for every flavor. Entry points (`main_<flavor>.dart`) only
/// call this; put Firebase, DI and other init here, never in an entry point.
Future<void> bootstrap(AppEnvironment environment, EnvValues values) async {
  final startup = Stopwatch()..start();
  WidgetsFlutterBinding.ensureInitialized();
  _ensureNativeFlavorMatches(environment);
  EnvironmentConfig.initialize(environment: environment, values: values);
  _registerGlobalErrorHandlers();
  AppLogger.info('App flavor: ${environment.name}', tag: 'Bootstrap');

  Bloc.observer = AppBlocObserver();

  final preferencesStorage = await _initLocalStorage();

  // TODO(firebase): Firebase.initializeApp + NotificationService().init()
  // once `flutterfire configure` has been run per flavor.

  final serviceLocator = ServiceLocator();
  await serviceLocator.setup(preferencesStorage: preferencesStorage);
  serviceLocator.logStatus(startupTime: startup.elapsed);

  runApp(const App());
}

/// Local storage, all under app support (not Documents, which iOS can expose
/// in the Files app):
/// - Hive: `HiveStorageService`'s local box.
/// - HydratedBloc **cache** (default `HydratedBloc.storage`): feature blocs'
///   screen data — instant offline-first restore; cleared on logout.
/// - HydratedBloc **preferences**: theme / locale cubits; survives logout.
///   Returned so DI can register it.
Future<Storage> _initLocalStorage() async {
  if (kIsWeb) {
    final storage = await HydratedStorage.build(
      storageDirectory: HydratedStorageDirectory.web,
    );
    HydratedBloc.storage = storage;
    return storage;
  }
  final root = (await getApplicationSupportDirectory()).path;
  Hive.init('$root/${KeyConstants.hiveFolder}');
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory(
      '$root/${KeyConstants.hydratedCacheFolder}',
    ),
  );
  return HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory(
      '$root/${KeyConstants.hydratedPreferencesFolder}',
    ),
  );
}

/// Routes uncaught framework and async errors to [AppLogger].
/// Add a crash-reporting backend via `AppLogger.init([...])` before this.
void _registerGlobalErrorHandlers() {
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    AppLogger.error(
      'Flutter error: ${details.exceptionAsString()}',
      tag: 'Bootstrap',
      error: details.exception,
      stackTrace: details.stack,
    );
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    AppLogger.error(
      'Uncaught error',
      tag: 'Bootstrap',
      error: error,
      stackTrace: stack,
    );
    return true;
  };
}

void _ensureNativeFlavorMatches(AppEnvironment environment) {
  const nativeFlavor = appFlavor;
  if (nativeFlavor == null || nativeFlavor == environment.name) return;
  throw StateError(
    'Native flavor "$nativeFlavor" was built with the ${environment.name} '
    'entry point. Run with --flavor ${environment.name} '
    '-t lib/main_${environment.name}.dart or switch both together.',
  );
}

import 'app_environment.dart';
import 'env_values.dart';

/// Single source of runtime configuration. Read values only through
/// `EnvironmentConfig.instance` — never hard-code URLs or keys.
final class EnvironmentConfig {
  EnvironmentConfig._(this.environment, this.values);

  static EnvironmentConfig? _instance;

  static EnvironmentConfig get instance =>
      _instance ??
      (throw StateError(
        'EnvironmentConfig.initialize must run before the config is read.',
      ));

  static void initialize({
    required AppEnvironment environment,
    required EnvValues values,
  }) {
    _instance = EnvironmentConfig._(environment, values);
  }

  final AppEnvironment environment;
  final EnvValues values;

  bool get isProduction => environment.isProduction;

  String get appName => values.appName;
  String get apiBaseUrl => values.apiBaseUrl;
}

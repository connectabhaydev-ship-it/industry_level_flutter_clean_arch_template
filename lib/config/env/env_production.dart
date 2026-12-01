import 'package:envied/envied.dart';

import 'env_keys.dart';
import 'env_values.dart';

part 'env_production.g.dart';

@Envied(path: 'env/.env.production', obfuscate: true)
final class EnvProduction implements EnvValues {
  const EnvProduction();

  @EnviedField(varName: EnvKeys.appName)
  static final String _appName = _EnvProduction._appName;

  @EnviedField(varName: EnvKeys.apiBaseUrl)
  static final String _apiBaseUrl = _EnvProduction._apiBaseUrl;

  @override
  String get appName => _appName;

  @override
  String get apiBaseUrl => _apiBaseUrl;
}

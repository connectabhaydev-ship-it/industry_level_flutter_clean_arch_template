import 'package:envied/envied.dart';

import 'env_keys.dart';
import 'env_values.dart';

part 'env_development.g.dart';

@Envied(path: 'env/.env.development', obfuscate: true)
final class EnvDevelopment implements EnvValues {
  const EnvDevelopment();

  @EnviedField(varName: EnvKeys.appName)
  static final String _appName = _EnvDevelopment._appName;

  @EnviedField(varName: EnvKeys.apiBaseUrl)
  static final String _apiBaseUrl = _EnvDevelopment._apiBaseUrl;

  @override
  String get appName => _appName;

  @override
  String get apiBaseUrl => _apiBaseUrl;
}

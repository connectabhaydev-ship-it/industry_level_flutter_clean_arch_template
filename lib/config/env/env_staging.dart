import 'package:envied/envied.dart';

import 'env_keys.dart';
import 'env_values.dart';

part 'env_staging.g.dart';

@Envied(path: 'env/.env.staging', obfuscate: true)
final class EnvStaging implements EnvValues {
  const EnvStaging();

  @EnviedField(varName: EnvKeys.appName)
  static final String _appName = _EnvStaging._appName;

  @EnviedField(varName: EnvKeys.apiBaseUrl)
  static final String _apiBaseUrl = _EnvStaging._apiBaseUrl;

  @override
  String get appName => _appName;

  @override
  String get apiBaseUrl => _apiBaseUrl;
}

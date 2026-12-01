import 'package:industry_level_bloc_flutter_template/config/env/env_values.dart';

/// Test double for [EnvValues]; use with `EnvironmentConfig.initialize`.
class FakeEnvValues implements EnvValues {
  const FakeEnvValues({
    this.appName = 'App Template Test',
    this.apiBaseUrl = 'https://test.invalid',
  });

  @override
  final String appName;

  @override
  final String apiBaseUrl;
}

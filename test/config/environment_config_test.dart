import 'package:flutter_test/flutter_test.dart';
import 'package:industry_level_bloc_flutter_template/config/env/env.dart';

import '../support/fake_env_values.dart';

void main() {
  test('EnvironmentConfig exposes the values it was initialized with', () {
    EnvironmentConfig.initialize(
      environment: AppEnvironment.staging,
      values: const FakeEnvValues(),
    );

    final config = EnvironmentConfig.instance;
    expect(config.environment, AppEnvironment.staging);
    expect(config.isProduction, isFalse);
    expect(config.appName, 'App Template Test');
    expect(config.apiBaseUrl, 'https://test.invalid');
  });
}

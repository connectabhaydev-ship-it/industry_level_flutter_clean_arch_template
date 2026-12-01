import 'package:meta/meta.dart';

/// Variable names used in `env/.env.<flavor>`.
@immutable
abstract final class EnvKeys {
  const EnvKeys._();

  static const appName = 'APP_NAME';
  static const apiBaseUrl = 'API_BASE_URL';
}

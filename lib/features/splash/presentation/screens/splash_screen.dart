import 'package:flutter/material.dart';

import '../../../../config/env/environment_config.dart';
import '../../../../core/widget_keys/widget_keys.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  static const String routeName = '/splash';

  @override
  Widget build(BuildContext context) {
    final config = EnvironmentConfig.instance;
    return Scaffold(
      key: SplashWidgetKeys.page,
      body: Center(
        child: Text(
          '${config.appName} (${config.environment.name})',
          key: SplashWidgetKeys.appNameText,
        ),
      ),
    );
  }
}

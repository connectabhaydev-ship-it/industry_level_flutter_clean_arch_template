import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:industry_level_bloc_flutter_template/config/env/env.dart';
import 'package:industry_level_bloc_flutter_template/core/widget_keys/widget_keys.dart';
import 'package:industry_level_bloc_flutter_template/features/splash/presentation/screens/splash_screen.dart';

import '../../../support/fake_env_values.dart';

void main() {
  setUpAll(() {
    EnvironmentConfig.initialize(
      environment: AppEnvironment.development,
      values: const FakeEnvValues(),
    );
  });

  testWidgets('SplashWidgetKeys are wired', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SplashScreen()));
    expect(find.byKey(SplashWidgetKeys.page), findsOneWidget);
    expect(find.byKey(SplashWidgetKeys.appNameText), findsOneWidget);
  });
}

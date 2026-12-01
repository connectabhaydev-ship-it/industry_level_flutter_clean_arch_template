import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:industry_level_bloc_flutter_template/app/flavor_banner.dart';
import 'package:industry_level_bloc_flutter_template/config/env/app_environment.dart';
import 'package:industry_level_bloc_flutter_template/core/design_system/design_system.dart';
import 'package:industry_level_bloc_flutter_template/core/widget_keys/widget_keys.dart';

Future<void> _pump(WidgetTester tester, AppEnvironment environment) =>
    tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false, // as in App
        theme: AppLightTheme.theme,
        home: FlavorBanner(environment: environment, child: const Text('Home')),
      ),
    );

void main() {
  testWidgets('development shows a green DEV banner', (tester) async {
    await _pump(tester, AppEnvironment.development);
    final banner = tester.widget<Banner>(
      find.byKey(CommonWidgetKeys.flavorBanner),
    );
    expect(banner.message, 'DEV');
    expect(banner.color, AppColors.success);
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('staging shows a yellow STAGING banner', (tester) async {
    await _pump(tester, AppEnvironment.staging);
    final banner = tester.widget<Banner>(
      find.byKey(CommonWidgetKeys.flavorBanner),
    );
    expect(banner.message, 'STAGING');
    expect(banner.color, AppColors.warning);
  });

  testWidgets('production shows no banner', (tester) async {
    await _pump(tester, AppEnvironment.production);
    expect(find.byKey(CommonWidgetKeys.flavorBanner), findsNothing);
    expect(find.byType(Banner), findsNothing);
    expect(find.text('Home'), findsOneWidget);
  });
}

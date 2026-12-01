import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:industry_level_bloc_flutter_template/core/widgets/pressable_container.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('calls onTap and onLongPress', (tester) async {
    var taps = 0;
    var longPresses = 0;
    await tester.pumpWidget(
      _wrap(
        PressableContainer(
          onTap: () => taps++,
          onLongPress: () => longPresses++,
          child: const SizedBox.square(dimension: 100, child: Text('Card')),
        ),
      ),
    );

    await tester.tap(find.text('Card'));
    await tester.pumpAndSettle();
    expect(taps, 1);

    await tester.longPress(find.text('Card'));
    await tester.pumpAndSettle();
    expect(longPresses, 1);
  });

  testWidgets('shrinks while pressed and springs back', (tester) async {
    await tester.pumpWidget(
      _wrap(
        PressableContainer(
          onTap: () {},
          child: const SizedBox.square(dimension: 100, child: Text('Card')),
        ),
      ),
    );
    ScaleTransition scale() => tester.widget<ScaleTransition>(
      find.descendant(
        of: find.byType(PressableContainer),
        matching: find.byType(ScaleTransition),
      ),
    );

    final gesture = await tester.startGesture(
      tester.getCenter(find.text('Card')),
    );
    await tester.pumpAndSettle();
    expect(scale().scale.value, closeTo(0.95, 0.001));

    await gesture.up();
    await tester.pumpAndSettle();
    expect(scale().scale.value, 1);
  });

  testWidgets('is a button for screen readers and inert when disabled', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      _wrap(
        const PressableContainer(
          onTap: null,
          semanticLabel: 'Open booking',
          child: SizedBox.square(dimension: 100),
        ),
      ),
    );

    expect(
      tester.getSemantics(find.byType(PressableContainer)),
      matchesSemantics(
        label: 'Open booking',
        isButton: true,
        hasEnabledState: true,
      ),
    );

    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(PressableContainer)),
    );
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<ScaleTransition>(
            find.descendant(
              of: find.byType(PressableContainer),
              matching: find.byType(ScaleTransition),
            ),
          )
          .scale
          .value,
      1,
    );
    await gesture.up();
    semantics.dispose();
  });
}

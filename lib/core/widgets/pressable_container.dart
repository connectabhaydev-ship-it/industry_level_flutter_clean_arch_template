import 'dart:async';

import 'package:flutter/material.dart';

import '../design_system/tokens/app_motion.dart';

/// The one way to make a custom item tappable (cards, tiles, list rows,
/// images, containers): scales [child] down while pressed, then calls [onTap].
///
/// - Announced as a button to screen readers ([semanticLabel] optional).
/// - Plays the platform tap feedback (Android click / haptic), like Material buttons.
/// - `onTap: null` and no [onLongPress] = disabled: no animation, no semantics action.
///
/// Material buttons (`FilledButton`, `TextButton` …) already have press
/// feedback from the theme — don't wrap them.
class PressableContainer extends StatefulWidget {
  const PressableContainer({
    required this.child,
    required this.onTap,
    this.onLongPress,
    this.pressedScale = 0.95,
    this.semanticLabel,
    super.key,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  /// Scale while pressed (1 = no shrink).
  final double pressedScale;

  /// Screen-reader label when [child] has no readable text (e.g. an icon or image).
  final String? semanticLabel;

  @override
  State<PressableContainer> createState() => _PressableContainerState();
}

class _PressableContainerState extends State<PressableContainer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppMotion.instant,
  );
  late final Animation<double> _scale =
      Tween<double>(begin: 1, end: widget.pressedScale).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Curves.easeOut,
          reverseCurve: Curves.easeOutBack,
        ),
      );

  bool get _enabled => widget.onTap != null || widget.onLongPress != null;

  Future<void> _onTapUp(TapUpDetails _) async {
    if (widget.onTap == null) {
      await _controller.reverse();
      return;
    }
    unawaited(Feedback.forTap(context));
    widget.onTap!();
    // Keep the pressed state visible briefly even on a quick tap.
    await _controller.forward();
    if (mounted) await _controller.reverse();
  }

  void _onLongPress() {
    unawaited(Feedback.forLongPress(context));
    widget.onLongPress!();
    unawaited(_controller.reverse());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: _enabled,
      label: widget.semanticLabel,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: _enabled ? (_) => _controller.forward() : null,
        onTapUp: _enabled ? _onTapUp : null,
        onTapCancel: _enabled ? _controller.reverse : null,
        onLongPress: widget.onLongPress == null ? null : _onLongPress,
        child: ScaleTransition(scale: _scale, child: widget.child),
      ),
    );
  }
}

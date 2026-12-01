import 'dart:async';

import 'package:flutter/widgets.dart';

import '../design_system/tokens/app_motion.dart';

/// Fades [child] in while it rises slightly into place — the app's standard
/// entrance for screen content, cards and list items.
///
/// ```dart
/// EntranceAnimation(child: BookingSummary(...));
/// // Staggered list:
/// EntranceAnimation(delay: AppMotion.stagger(index), child: BookingCard(...));
/// ```
///
/// Uses only opacity and translation (GPU-cheap, no relayout) and plays once.
/// With the system "reduce motion" setting on, [child] appears immediately.
class EntranceAnimation extends StatefulWidget {
  const EntranceAnimation({
    required this.child,
    this.delay = Duration.zero,
    this.duration = AppMotion.normal,
    this.slide = AppMotion.entranceSlide,
    super.key,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;

  /// Start offset as a fraction of the child's size ([Offset.zero] = fade only).
  final Offset slide;

  @override
  State<EntranceAnimation> createState() => _EntranceAnimationState();
}

class _EntranceAnimationState extends State<EntranceAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );
  late final Animation<double> _curve = CurvedAnimation(
    parent: _controller,
    curve: AppMotion.enter,
  );
  late final Animation<Offset> _offset = Tween<Offset>(
    begin: widget.slide,
    end: Offset.zero,
  ).animate(_curve);
  Timer? _delay;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else if (widget.delay == Duration.zero) {
      unawaited(_controller.forward());
    } else {
      _delay = Timer(widget.delay, () {
        if (mounted) unawaited(_controller.forward());
      });
    }
  }

  @override
  void dispose() {
    _delay?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: _curve,
    child: SlideTransition(position: _offset, child: widget.child),
  );
}

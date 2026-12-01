import 'package:flutter/material.dart';

/// Gently scales [child] up and down forever.
///
/// Honors the platform "reduce motion" setting
/// ([MediaQuery.disableAnimations]); when it is on, the child is shown still.
class PulseAnimator extends StatefulWidget {
  const PulseAnimator({super.key, required this.child});
  final Widget child;

  @override
  State<PulseAnimator> createState() => _PulseAnimatorState();
}

class _PulseAnimatorState extends State<PulseAnimator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    duration: const Duration(seconds: 2),
    vsync: this,
  );

  late final Animation<double> _animation =
      Tween<double>(begin: 0.98, end: 1.05).animate(
    CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
  );

  bool _reduceMotion = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (_reduceMotion) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_reduceMotion) return widget.child;
    return ScaleTransition(
      scale: _animation,
      child: widget.child,
    );
  }
}

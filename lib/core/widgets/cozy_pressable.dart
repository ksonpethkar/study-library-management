import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:study_library/core/theme/app_motion.dart';

/// Leading-Brand Tactile Press Physics Wrapper.
///
/// Uses compositor-friendly [ScaleTransition] + [FadeTransition] (no per-frame
/// GPU `saveLayer` from [Opacity]) and respects reduced-motion preferences.
class CozyPressable extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double pressScale;
  final double pressOpacity;
  final Duration pressDuration;
  final Duration releaseDuration;
  final Curve curve;
  final bool enableHaptic;
  final HitTestBehavior behavior;

  const CozyPressable({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.pressScale = 0.97,
    this.pressOpacity = 0.94,
    this.pressDuration = AppMotion.pressDown,
    this.releaseDuration = AppMotion.pressRelease,
    this.curve = AppMotion.standard,
    this.enableHaptic = true,
    this.behavior = HitTestBehavior.opaque,
  });

  @override
  State<CozyPressable> createState() => _CozyPressableState();
}

class _CozyPressableState extends State<CozyPressable>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.pressDuration,
      reverseDuration: widget.releaseDuration,
    );
    _rebuildAnimations();
  }

  void _rebuildAnimations() {
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: widget.pressScale,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
      reverseCurve: AppMotion.springRelease,
    ));

    _opacityAnimation = Tween<double>(
      begin: 1.0,
      end: widget.pressOpacity,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
      reverseCurve: AppMotion.gentle,
    ));
  }

  @override
  void didUpdateWidget(covariant CozyPressable oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.pressDuration != widget.pressDuration) {
      _controller.duration = widget.pressDuration;
    }
    if (oldWidget.releaseDuration != widget.releaseDuration) {
      _controller.reverseDuration = widget.releaseDuration;
    }
    if (oldWidget.pressScale != widget.pressScale ||
        oldWidget.pressOpacity != widget.pressOpacity ||
        oldWidget.curve != widget.curve) {
      _rebuildAnimations();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails _) {
    if (widget.onTap == null && widget.onLongPress == null) return;
    if (widget.enableHaptic) {
      HapticFeedback.selectionClick();
    }
    if (!AppMotion.reduceMotion(context)) {
      _controller.forward();
    }
  }

  void _handleTapUp(TapUpDetails _) {
    if (widget.onTap == null && widget.onLongPress == null) return;
    _controller.reverse();
  }

  void _handleTapCancel() {
    if (widget.onTap == null && widget.onLongPress == null) return;
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.onTap == null && widget.onLongPress == null) {
      return widget.child;
    }

    return GestureDetector(
      behavior: widget.behavior,
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      child: FadeTransition(
        opacity: _opacityAnimation,
        child: ScaleTransition(
          scale: _scaleAnimation,
          alignment: Alignment.center,
          child: widget.child,
        ),
      ),
    );
  }
}

import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Clean 3D Flip Card (Front <-> Back on single tap, flat at rest with no tilt/skew).
class HolographicCard3D extends StatefulWidget {
  final Widget front;
  final Widget? back;
  final bool isFlipped;
  final VoidCallback? onFlipTap;
  final double maxTiltAngle;
  final BorderRadius? borderRadius;

  const HolographicCard3D({
    super.key,
    required this.front,
    this.back,
    this.isFlipped = false,
    this.onFlipTap,
    this.maxTiltAngle = 0.0,
    this.borderRadius,
  });

  @override
  State<HolographicCard3D> createState() => _HolographicCard3DState();
}

class _HolographicCard3DState extends State<HolographicCard3D>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flipController;
  late final Animation<double> _flipAnimation;

  @override
  void initState() {
    super.initState();
    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 550),
    );
    _flipAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _flipController, curve: Curves.easeInOutCubic),
    );

    if (widget.isFlipped) {
      _flipController.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(covariant HolographicCard3D oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isFlipped != oldWidget.isFlipped) {
      if (widget.isFlipped) {
        _flipController.forward();
      } else {
        _flipController.reverse();
      }
    }
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: GestureDetector(
        onTap: widget.onFlipTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedBuilder(
          animation: _flipAnimation,
          builder: (context, _) {
            final flipProgress = _flipAnimation.value;
            final isBackVisible = flipProgress >= 0.5;
            final flipAngle = flipProgress * math.pi;

            final transform = Matrix4.identity()
              ..setEntry(3, 2, 0.0012)
              ..rotateY(flipAngle);

            return Transform(
              transform: transform,
              alignment: Alignment.center,
              child: !isBackVisible
                  ? widget.front
                  : (widget.back != null
                      ? Transform(
                          transform: Matrix4.identity()..rotateY(math.pi),
                          alignment: Alignment.center,
                          child: widget.back!,
                        )
                      : widget.front),
            );
          },
        ),
      ),
    );
  }
}

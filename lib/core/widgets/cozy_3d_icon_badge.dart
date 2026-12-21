import 'dart:math' as math;
import 'package:flutter/material.dart';

enum CozyIconTapStyle { auto, bounce, wiggle, spin, pulse }

CozyIconTapStyle _resolveTapStyle(IconData icon, CozyIconTapStyle requested) {
  if (requested != CozyIconTapStyle.auto) return requested;
  final cp = icon.codePoint;
  if (cp == Icons.notifications_rounded.codePoint ||
      cp == Icons.notifications_outlined.codePoint ||
      cp == Icons.notifications_active_rounded.codePoint ||
      cp == Icons.warning_amber_rounded.codePoint ||
      cp == Icons.error_outline_rounded.codePoint) {
    return CozyIconTapStyle.wiggle;
  }
  if (cp == Icons.tune_rounded.codePoint ||
      cp == Icons.settings_rounded.codePoint ||
      cp == Icons.sync_rounded.codePoint ||
      cp == Icons.refresh_rounded.codePoint ||
      cp == Icons.autorenew_rounded.codePoint ||
      cp == Icons.radar_rounded.codePoint) {
    return CozyIconTapStyle.spin;
  }
  if (cp == Icons.add_rounded.codePoint ||
      cp == Icons.search_rounded.codePoint ||
      cp == Icons.bolt_rounded.codePoint ||
      cp == Icons.verified_rounded.codePoint) {
    return CozyIconTapStyle.pulse;
  }
  return CozyIconTapStyle.bounce;
}

/// Lightweight, 60fps 3D-styled tactile icon badge with perspective tilt on
/// hover/press, specular rim highlight, tinted ground shadow, per-icon tap
/// micro-animations, and optional gentle idle floating motion.
class Cozy3DIconBadge extends StatefulWidget {
  final IconData icon;
  final Color color;
  final double size;
  final double iconSize;
  final bool floatIdle;
  final BorderRadius? borderRadius;
  final CozyIconTapStyle tapStyle;

  const Cozy3DIconBadge({
    super.key,
    required this.icon,
    required this.color,
    this.size = 44,
    this.iconSize = 22,
    this.floatIdle = false,
    this.borderRadius,
    this.tapStyle = CozyIconTapStyle.auto,
  });

  @override
  State<Cozy3DIconBadge> createState() => _Cozy3DIconBadgeState();
}

class _Cozy3DIconBadgeState extends State<Cozy3DIconBadge>
    with TickerProviderStateMixin {
  AnimationController? _floatCtrl;
  late final AnimationController _tapCtrl;
  bool _hovered = false;
  bool _pressed = false;
  Offset _pointer = Offset.zero;

  @override
  void initState() {
    super.initState();
    _tapCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
    if (widget.floatIdle) {
      _floatCtrl = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 3000),
      )..repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant Cozy3DIconBadge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.floatIdle && _floatCtrl == null) {
      _floatCtrl = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 3000),
      )..repeat(reverse: true);
    } else if (!widget.floatIdle && _floatCtrl != null) {
      _floatCtrl?.dispose();
      _floatCtrl = null;
    }
  }

  @override
  void dispose() {
    _floatCtrl?.dispose();
    _tapCtrl.dispose();
    super.dispose();
  }

  void _triggerTapAnimation() {
    if (!mounted) return;
    _tapCtrl.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final radius = widget.borderRadius ?? BorderRadius.circular(widget.size * 0.28);
    final darker = Color.lerp(widget.color, Colors.black, 0.22) ?? widget.color;
    final lighter = Color.lerp(widget.color, Colors.white, 0.26) ?? widget.color;
    final resolvedTap = _resolveTapStyle(widget.icon, widget.tapStyle);

    Widget buildBadge(double floatY) {
      final t = reduceMotion ? 0.0 : _tapCtrl.value;
      double tapScale = 1.0;
      double tapRotate = 0.0;
      double tapDy = 0.0;

      if (t > 0 && t < 1) {
        switch (resolvedTap) {
          case CozyIconTapStyle.wiggle:
            tapRotate = math.sin(t * math.pi * 4) * (1 - t) * 0.28;
            tapScale = 1.0 + math.sin(t * math.pi) * 0.14;
            break;
          case CozyIconTapStyle.spin:
            tapRotate = Curves.easeOutBack.transform(t) * math.pi * 2;
            tapScale = 1.0 + math.sin(t * math.pi) * 0.10;
            break;
          case CozyIconTapStyle.pulse:
            tapScale = 1.0 + math.sin(t * math.pi) * 0.22;
            break;
          case CozyIconTapStyle.bounce:
          case CozyIconTapStyle.auto:
            tapDy = -math.sin(t * math.pi) * 5.0;
            tapScale = 1.0 + math.sin(t * math.pi) * 0.16;
            break;
        }
      }

      final double rotX = reduceMotion
          ? 0
          : (_pressed ? 0.10 : (_hovered ? -_pointer.dy * 0.14 : 0.03));
      final double rotY = reduceMotion
          ? 0
          : (_pressed ? -0.06 : (_hovered ? _pointer.dx * 0.14 : -0.04));
      final double scale = (_pressed ? 0.91 : (_hovered ? 1.06 : 1.0)) * tapScale;

      final matrix = Matrix4.identity()
        ..setEntry(3, 2, 0.0022)
        ..rotateX(rotX)
        ..rotateY(rotY);

      return AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeOutCubic,
        child: Transform.translate(
          offset: Offset(0, (reduceMotion ? 0 : floatY) + tapDy),
          child: Transform(
            alignment: Alignment.center,
            transform: matrix,
            child: Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                borderRadius: radius,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [lighter, widget.color, darker],
                  stops: const [0.0, 0.55, 1.0],
                ),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.42),
                  width: 1.0,
                ),
                boxShadow: [
                  BoxShadow(
                    color: widget.color.withValues(alpha: _hovered ? 0.38 : 0.24),
                    blurRadius: _hovered ? 14 : 9,
                    offset: Offset(0, _pressed ? 2 : 5),
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Top-left specular sheen
                  Positioned(
                    top: 2,
                    left: 4,
                    right: 4,
                    child: Container(
                      height: widget.size * 0.32,
                      decoration: BoxDecoration(
                        borderRadius: radius,
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.white.withValues(alpha: 0.34),
                            Colors.white.withValues(alpha: 0.0),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Transform.rotate(
                    angle: tapRotate,
                    child: Icon(
                      widget.icon,
                      size: widget.iconSize,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          color: Colors.black.withValues(alpha: 0.25),
                          offset: const Offset(0, 1.5),
                          blurRadius: 3,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return RepaintBoundary(
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() {
          _hovered = false;
          _pointer = Offset.zero;
        }),
        onHover: (event) {
          final dx = ((event.localPosition.dx / widget.size) - 0.5) * 2;
          final dy = ((event.localPosition.dy / widget.size) - 0.5) * 2;
          setState(() => _pointer = Offset(dx.clamp(-1, 1), dy.clamp(-1, 1)));
        },
        child: Listener(
          onPointerDown: (_) => setState(() => _pressed = true),
          onPointerUp: (_) {
            setState(() => _pressed = false);
            _triggerTapAnimation();
          },
          onPointerCancel: (_) => setState(() => _pressed = false),
          child: RepaintBoundary(
            child: AnimatedBuilder(
              animation: _floatCtrl != null
                  ? Listenable.merge([_floatCtrl!, _tapCtrl])
                  : _tapCtrl,
              builder: (_, _) {
                final floatY = _floatCtrl != null
                    ? math.sin(_floatCtrl!.value * math.pi) * -2.5
                    : 0.0;
                return buildBadge(floatY);
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// Tactile 3D-styled animated icon wrapper for nav items and unselected icons
/// that plays an individual micro-animation whenever tapped.
class CozyAnimatedIcon extends StatefulWidget {
  final IconData icon;
  final Color? color;
  final double size;
  final CozyIconTapStyle tapStyle;

  const CozyAnimatedIcon({
    super.key,
    required this.icon,
    this.color,
    this.size = 22,
    this.tapStyle = CozyIconTapStyle.auto,
  });

  @override
  State<CozyAnimatedIcon> createState() => _CozyAnimatedIconState();
}

class _CozyAnimatedIconState extends State<CozyAnimatedIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _tapCtrl;

  @override
  void initState() {
    super.initState();
    _tapCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );
  }

  @override
  void dispose() {
    _tapCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final resolved = _resolveTapStyle(widget.icon, widget.tapStyle);

    return Listener(
      onPointerUp: (_) {
        if (mounted && !reduceMotion) _tapCtrl.forward(from: 0);
      },
      child: AnimatedBuilder(
        animation: _tapCtrl,
        builder: (_, _) {
          final t = reduceMotion ? 0.0 : _tapCtrl.value;
          double scale = 1.0;
          double rot = 0.0;
          double dy = 0.0;
          if (t > 0 && t < 1) {
            switch (resolved) {
              case CozyIconTapStyle.wiggle:
                rot = math.sin(t * math.pi * 4) * (1 - t) * 0.25;
                scale = 1.0 + math.sin(t * math.pi) * 0.14;
                break;
              case CozyIconTapStyle.spin:
                rot = Curves.easeOutBack.transform(t) * math.pi * 2;
                scale = 1.0 + math.sin(t * math.pi) * 0.10;
                break;
              case CozyIconTapStyle.pulse:
                scale = 1.0 + math.sin(t * math.pi) * 0.20;
                break;
              case CozyIconTapStyle.bounce:
              case CozyIconTapStyle.auto:
                dy = -math.sin(t * math.pi) * 4.0;
                scale = 1.0 + math.sin(t * math.pi) * 0.16;
                break;
            }
          }
          return Transform.translate(
            offset: Offset(0, dy),
            child: Transform.scale(
              scale: scale,
              child: Transform.rotate(
                angle: rot,
                child: Icon(
                  widget.icon,
                  size: widget.size,
                  color: widget.color,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

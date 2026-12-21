import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:study_library/core/theme/app_motion.dart';

/// Compact icon button that smoothly morphs into a checkmark icon with subtle
/// haptic feedback for 1.5 seconds after tapping (e.g., Copy, Share, Save).
class AnimatedActionIcon extends StatefulWidget {
  final IconData icon;
  final IconData doneIcon;
  final String? tooltip;
  final String? doneTooltip;
  final Color? color;
  final Color doneColor;
  final double size;
  final FutureOr<void> Function() onPressed;
  final Duration resetAfter;

  const AnimatedActionIcon({
    super.key,
    required this.icon,
    this.doneIcon = Icons.check_rounded,
    this.tooltip,
    this.doneTooltip = 'Done',
    this.color,
    this.doneColor = const Color(0xFF059669),
    this.size = 20,
    required this.onPressed,
    this.resetAfter = const Duration(milliseconds: 1500),
  });

  @override
  State<AnimatedActionIcon> createState() => _AnimatedActionIconState();
}

class _AnimatedActionIconState extends State<AnimatedActionIcon> {
  bool _done = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _handleTap() async {
    HapticFeedback.selectionClick();
    await widget.onPressed();
    if (!mounted) return;
    setState(() => _done = true);
    _timer?.cancel();
    _timer = Timer(widget.resetAfter, () {
      if (mounted) setState(() => _done = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final activeIcon = _done ? widget.doneIcon : widget.icon;
    final activeColor = _done ? widget.doneColor : widget.color;
    return IconButton(
      tooltip: _done ? widget.doneTooltip : widget.tooltip,
      onPressed: _handleTap,
      icon: AnimatedSwitcher(
        duration: AppMotion.iconMorph,
        transitionBuilder: (child, anim) => ScaleTransition(
          scale: CurvedAnimation(parent: anim, curve: AppMotion.springRelease),
          child: FadeTransition(opacity: anim, child: child),
        ),
        child: Icon(
          activeIcon,
          key: ValueKey(_done),
          color: activeColor,
          size: widget.size,
        ),
      ),
    );
  }
}

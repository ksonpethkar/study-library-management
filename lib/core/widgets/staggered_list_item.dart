import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:study_library/core/theme/app_motion.dart';

/// Wraps a list item widget with a one-shot staggered entrance animation.
///
/// Plays once per mount (does not replay on every parent rebuild) and respects
/// platform reduced-motion settings.
class StaggeredListItem extends StatefulWidget {
  final int index;
  final Widget child;

  /// Maximum delay cap (items beyond this index all animate at the same time).
  final int maxDelayIndex;

  const StaggeredListItem({
    super.key,
    required this.index,
    required this.child,
    this.maxDelayIndex = 5,
  });

  @override
  State<StaggeredListItem> createState() => _StaggeredListItemState();
}

class _StaggeredListItemState extends State<StaggeredListItem> {
  bool _hasAnimated = false;

  @override
  Widget build(BuildContext context) {
    if (_hasAnimated || AppMotion.reduceMotion(context)) {
      return widget.child;
    }

    final clampedIndex = widget.index.clamp(0, widget.maxDelayIndex);
    return widget.child
        .animate(onComplete: (_) {
          if (mounted) _hasAnimated = true;
        })
        .fadeIn(
          duration: 160.ms,
          delay: (clampedIndex * 20).ms,
          curve: AppMotion.standard,
        )
        .slideY(
          begin: 0.03,
          end: 0,
          duration: 160.ms,
          delay: (clampedIndex * 20).ms,
          curve: AppMotion.standard,
        );
  }
}

/// Extension to easily wrap any widget with staggered animation.
extension StaggeredAnimateExtension on Widget {
  Widget staggered(int index, {int maxDelay = 5}) {
    return StaggeredListItem(
      index: index,
      maxDelayIndex: maxDelay,
      child: this,
    );
  }
}

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Reusable right-edge docked shortcut pill (matching Students tab's edge shortcut).
/// Collapsed by default (after a brief first-visit intro) so it never obscures cards or seats.
/// First tap expands to show the full label; second tap executes [onPressed].
class EdgeDockedActionButton extends StatefulWidget {
  final VoidCallback onPressed;
  final ValueNotifier<int> collapseTrigger;
  final String label;
  final String collapsedTooltip;
  final IconData icon;

  const EdgeDockedActionButton({
    super.key,
    required this.onPressed,
    required this.collapseTrigger,
    required this.label,
    required this.collapsedTooltip,
    required this.icon,
  });

  @override
  State<EdgeDockedActionButton> createState() => _EdgeDockedActionButtonState();
}

class _EdgeDockedActionButtonState extends State<EdgeDockedActionButton> {
  static final Set<String> _shownIntroLabels = <String>{};
  late bool _isExpanded;
  Timer? _autoCollapseTimer;

  @override
  void initState() {
    super.initState();
    widget.collapseTrigger.addListener(_onExternalCollapse);
    if (!_shownIntroLabels.contains(widget.label)) {
      _shownIntroLabels.add(widget.label);
      _isExpanded = true;
      _scheduleAutoCollapse(const Duration(milliseconds: 2200));
    } else {
      _isExpanded = false;
    }
  }

  void _onExternalCollapse() {
    if (_isExpanded && mounted) {
      _autoCollapseTimer?.cancel();
      setState(() => _isExpanded = false);
    }
  }

  void _scheduleAutoCollapse(Duration delay) {
    _autoCollapseTimer?.cancel();
    _autoCollapseTimer = Timer(delay, () {
      if (mounted && _isExpanded) {
        setState(() => _isExpanded = false);
      }
    });
  }

  void _handleTap() {
    HapticFeedback.selectionClick();
    if (!_isExpanded) {
      setState(() => _isExpanded = true);
      _scheduleAutoCollapse(const Duration(seconds: 4));
    } else {
      _autoCollapseTimer?.cancel();
      widget.onPressed();
    }
  }

  @override
  void dispose() {
    widget.collapseTrigger.removeListener(_onExternalCollapse);
    _autoCollapseTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor = theme.colorScheme.primaryContainer;
    final fgColor = theme.colorScheme.onPrimaryContainer;

    return Tooltip(
      message: _isExpanded ? widget.label : widget.collapsedTooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _handleTap,
          borderRadius: _isExpanded
              ? BorderRadius.circular(18)
              : const BorderRadius.horizontal(left: Radius.circular(22)),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
            margin: EdgeInsets.only(right: _isExpanded ? 16 : 0),
            padding: _isExpanded
                ? const EdgeInsets.symmetric(horizontal: 16, vertical: 13)
                : const EdgeInsets.fromLTRB(8, 11, 7, 11),
            decoration: BoxDecoration(
              color: _isExpanded ? bgColor : bgColor.withValues(alpha: 0.92),
              borderRadius: _isExpanded
                  ? BorderRadius.circular(18)
                  : const BorderRadius.horizontal(left: Radius.circular(22)),
              border: Border.all(
                color: theme.colorScheme.primary.withValues(alpha: _isExpanded ? 0.25 : 0.35),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.18),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: AnimatedSize(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOutCubic,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!_isExpanded)
                    Icon(Icons.chevron_left_rounded, size: 15, color: fgColor.withValues(alpha: 0.85)),
                  Icon(widget.icon, size: _isExpanded ? 20 : 19, color: fgColor),
                  if (_isExpanded) ...[
                    const SizedBox(width: 8),
                    Text(
                      widget.label,
                      style: TextStyle(
                        color: fgColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

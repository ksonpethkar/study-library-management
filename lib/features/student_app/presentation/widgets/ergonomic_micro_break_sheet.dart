import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Silent 30-second ergonomic micro-break guide shown between completed focus
/// sessions to relieve 10-hour sitting neck/wrist/eye strain without gamification.
class ErgonomicMicroBreakSheet extends StatefulWidget {
  const ErgonomicMicroBreakSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: const ErgonomicMicroBreakSheet(),
        ),
      ),
    );
  }

  @override
  State<ErgonomicMicroBreakSheet> createState() =>
      _ErgonomicMicroBreakSheetState();
}

class _ErgonomicMicroBreakSheetState extends State<ErgonomicMicroBreakSheet> {
  static const int _totalSeconds = 30;
  int _remainingSeconds = _totalSeconds;
  Timer? _timer;

  static const List<_MicroBreakStep> _steps = [
    _MicroBreakStep(
      title: '20-20-20 Eye Rest',
      subtitle: 'Look 20 ft away (or out a window) to relax eye strain.',
      durationLabel: '0–15s',
      icon: Icons.visibility_outlined,
      color: Color(0xFF0284C7),
    ),
    _MicroBreakStep(
      title: 'Silent Neck & Shoulder Roll',
      subtitle: 'Drop shoulders down, gently roll neck side-to-side.',
      durationLabel: '15–25s',
      icon: Icons.accessibility_new_rounded,
      color: Color(0xFF0D9488),
    ),
    _MicroBreakStep(
      title: 'Wrist Stretch & Sip Water',
      subtitle: 'Stretch palms forward, unclench jaw, and hydrate.',
      durationLabel: '25–30s',
      icon: Icons.water_drop_outlined,
      color: Color(0xFF059669),
    ),
  ];

  int get _currentStepIndex {
    final elapsed = _totalSeconds - _remainingSeconds;
    if (elapsed < 15) return 0;
    if (elapsed < 25) return 1;
    return 2;
  }

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_remainingSeconds <= 1) {
        _timer?.cancel();
        HapticFeedback.lightImpact();
        setState(() => _remainingSeconds = 0);
      } else {
        setState(() => _remainingSeconds--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final activeIdx = _currentStepIndex;
    final currentStep = _steps[activeIdx];
    final isComplete = _remainingSeconds == 0;
    final progress = (_totalSeconds - _remainingSeconds) / _totalSeconds;

    return Container(
      margin: const EdgeInsets.fromLTRB(12, 12, 12, 16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.16),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          20,
          14,
          20,
          20 + MediaQuery.of(context).padding.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 14),
                decoration: BoxDecoration(
                  color: theme.colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: currentStep.color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    isComplete ? Icons.check_circle_rounded : currentStep.icon,
                    color: isComplete ? const Color(0xFF10B981) : currentStep.color,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '30s Ergonomic Reset',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        isComplete
                            ? 'Reset complete — ready for your next block'
                            : 'Silent desk recovery • ${_remainingSeconds}s remaining',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: (isComplete ? const Color(0xFF10B981) : currentStep.color)
                        .withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    isComplete ? 'Done' : '${_remainingSeconds}s',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: isComplete ? const Color(0xFF10B981) : currentStep.color,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: progress.clamp(0.0, 1.0),
                minHeight: 6,
                color: isComplete ? const Color(0xFF10B981) : currentStep.color,
                backgroundColor: isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.black.withValues(alpha: 0.06),
              ),
            ),
            const SizedBox(height: 16),
            for (int i = 0; i < _steps.length; i++) ...[
              _buildStepTile(
                context,
                step: _steps[i],
                index: i,
                isActive: !isComplete && i == activeIdx,
                isDone: isComplete || i < activeIdx,
              ),
              if (i < _steps.length - 1) const SizedBox(height: 8),
            ],
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(isComplete ? 'Close' : 'Skip'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.check_rounded, size: 18),
                    label: Text(isComplete ? 'Back to Study' : 'Done Early'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepTile(
    BuildContext context, {
    required _MicroBreakStep step,
    required int index,
    required bool isActive,
    required bool isDone,
  }) {
    final theme = Theme.of(context);
    final borderColor = isActive
        ? step.color.withValues(alpha: 0.55)
        : (isDone
            ? const Color(0xFF10B981).withValues(alpha: 0.35)
            : theme.colorScheme.outlineVariant.withValues(alpha: 0.35));

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isActive
            ? step.color.withValues(alpha: 0.09)
            : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor, width: isActive ? 1.4 : 1.0),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isDone ? Icons.check_circle_rounded : step.icon,
            size: 20,
            color: isDone
                ? const Color(0xFF10B981)
                : (isActive ? step.color : theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        step.title,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: isActive ? FontWeight.bold : FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      step.durationLabel,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: isActive
                            ? step.color
                            : theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  step.subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MicroBreakStep {
  final String title;
  final String subtitle;
  final String durationLabel;
  final IconData icon;
  final Color color;

  const _MicroBreakStep({
    required this.title,
    required this.subtitle,
    required this.durationLabel,
    required this.icon,
    required this.color,
  });
}

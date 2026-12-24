import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/theme/app_decorations.dart';
import 'package:study_library/core/widgets/cozy_pressable.dart';
import 'package:study_library/models/student_model.dart';

class CompactQuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const CompactQuickAction({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return CozyPressable(
      onTap: onTap,
      pressScale: 0.95,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: isDark ? 0.16 : 0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withValues(alpha: isDark ? 0.32 : 0.18),
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: isDark ? 0.12 : 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 19,
              backgroundColor: color.withValues(alpha: isDark ? 0.32 : 0.16),
              child: Icon(icon, size: 19, color: color),
            ),
            const SizedBox(height: 7),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 11.5,
                color: isDark ? Colors.white : color,
                letterSpacing: -0.1,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class SecondaryQuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  final int? badgeCount;

  const SecondaryQuickAction({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
    this.badgeCount,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return CozyPressable(
      onTap: onTap,
      pressScale: 0.97,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.2 : 0.4),
            width: 1.0,
          ),
          boxShadow: AppDecorations.softShadows(context, elevation: 0.5),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withValues(alpha: isDark ? 0.2 : 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 17, color: color),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12.5),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (badgeCount != null && badgeCount! > 0) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFDC2626),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  badgeCount! > 9 ? '9+' : '$badgeCount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 6),
            ],
            Icon(
              Icons.chevron_right_rounded,
              size: 16,
              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildPendingApprovalView(BuildContext context, ThemeData theme, StudentModel student) {
  return Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              color: Colors.amber.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.pending_actions_rounded, size: 48, color: Colors.amber.shade700),
          ),
          const SizedBox(height: 24),
          Text(
            'Application Under Review',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: Colors.amber.shade50,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.amber.shade300),
            ),
            child: Text(
              '⏳ Pending Admin Approval',
              style: TextStyle(color: Colors.amber.shade800, fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Hello ${student.name.split(' ').first}! 👋\n\nYour registration is currently being reviewed by the library administrator. You will receive a notification once your membership is confirmed.\n\nThis usually takes less than 24 hours.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ),
  );
}

/// Shown when student has a pending request doc but no student record yet.
/// Reacts in real-time: auto-transitions to full home when admin approves.
Widget buildRealTimePendingView(BuildContext context, ThemeData theme, Map<String, dynamic> request) {
  final studentName = (request['studentName'] as String? ?? 'Student').split(' ').first;
  final requestId = request['id'] as String? ?? '';
  return Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(color: Colors.amber.shade100, shape: BoxShape.circle),
            child: Icon(Icons.pending_actions_rounded, size: 48, color: Colors.amber.shade700),
          ),
          const SizedBox(height: 24),
          Text(
            'Application Under Review',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: Colors.amber.shade50,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.amber.shade300),
            ),
            child: Text(
              '⏳ Pending Admin Approval',
              style: TextStyle(color: Colors.amber.shade800, fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Hello $studentName! 👋\n\nYour registration is being reviewed by the library administrator. You will be notified once your membership is confirmed.\n\nThis usually takes less than 24 hours.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
          if (requestId.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              'Reference: #${requestId.substring(0, 8).toUpperCase()}',
              style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant, fontFamily: 'monospace'),
            ),
          ],
          const SizedBox(height: 8),
          Text(
            '🔄 This screen will update automatically when approved.',
            style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    ),
  );
}

/// Consolidated swipeable notice carousel for active library announcements.
/// Prevents vertical banner stacking on mobile viewports.
class NoticeCarouselBanner extends StatefulWidget {
  final List<dynamic> announcements;
  final void Function(dynamic announcement) onTapAnnouncement;

  const NoticeCarouselBanner({
    super.key,
    required this.announcements,
    required this.onTapAnnouncement,
  });

  @override
  State<NoticeCarouselBanner> createState() => _NoticeCarouselBannerState();
}

class _NoticeCarouselBannerState extends State<NoticeCarouselBanner> {
  late final PageController _pageController;
  int _currentPage = 0;
  Timer? _expiryTimer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _scheduleNextExpiryTimer();
  }

  @override
  void didUpdateWidget(covariant NoticeCarouselBanner oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.announcements != widget.announcements) {
      _scheduleNextExpiryTimer();
    }
  }

  void _scheduleNextExpiryTimer() {
    _expiryTimer?.cancel();
    _expiryTimer = null;
    final now = DateTime.now();
    DateTime? earliest;
    for (final a in widget.announcements) {
      final exp = a.expiresAt as DateTime?;
      if (exp != null && exp.isAfter(now)) {
        if (earliest == null || exp.isBefore(earliest)) {
          earliest = exp;
        }
      }
    }
    if (earliest == null) return;
    final wait = earliest.difference(now) + const Duration(milliseconds: 500);
    if (wait <= const Duration(days: 1)) {
      _expiryTimer = Timer(wait, () {
        if (!mounted) return;
        setState(() {
          _currentPage = 0;
        });
        _scheduleNextExpiryTimer();
      });
    }
  }

  @override
  void dispose() {
    _expiryTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final items = widget.announcements
        .where((a) => a.isActive == true && a.isExpired != true)
        .toList();
    if (items.isEmpty) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: theme.colorScheme.tertiaryContainer.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.tertiary.withValues(alpha: 0.3)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 92,
            child: PageView.builder(
              controller: _pageController,
              itemCount: items.length,
              onPageChanged: (index) {
                if (mounted) setState(() => _currentPage = index);
              },
              itemBuilder: (context, index) {
                final item = items[index];
                return InkWell(
                  onTap: () => widget.onTapAnnouncement(item),
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.campaign_rounded, color: theme.colorScheme.tertiary, size: 26),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      item.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14.5,
                                        color: theme.colorScheme.onTertiaryContainer,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    size: 13,
                                    color: theme.colorScheme.onTertiaryContainer.withValues(alpha: 0.6),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item.message,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  color: theme.colorScheme.onTertiaryContainer.withValues(alpha: 0.85),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          if (items.length > 1)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  items.length,
                  (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: _currentPage == i ? 14 : 6,
                    height: 5,
                    decoration: BoxDecoration(
                      color: _currentPage == i
                          ? theme.colorScheme.tertiary
                          : theme.colorScheme.tertiary.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Lightweight Timer-driven live clock badge for the Smart Access Pass.
/// Replaces inline `StreamBuilder(stream: Stream.periodic(...))` so rebuilds
/// never allocate or re-subscribe single-subscription streams.
class LivePassClockBadge extends StatefulWidget {
  final Color borderColor;
  final Color dotColor;
  final Color textColor;
  final double fontSize;
  final bool showDot;

  const LivePassClockBadge({
    super.key,
    required this.borderColor,
    required this.dotColor,
    required this.textColor,
    required this.fontSize,
    required this.showDot,
  });

  @override
  State<LivePassClockBadge> createState() => _LivePassClockBadgeState();
}

class _LivePassClockBadgeState extends State<LivePassClockBadge> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final timeStr = DateFormat('HH:mm:ss').format(DateTime.now());
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: widget.showDot ? 0.35 : 0.3),
        borderRadius: BorderRadius.circular(widget.showDot ? 5 : 4),
        border: Border.all(
          color: widget.borderColor,
          width: widget.showDot ? 0.7 : 0.6,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.showDot) ...[
            Container(
              width: 4.5,
              height: 4.5,
              decoration: BoxDecoration(
                color: widget.dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 3),
          ],
          Text(
            'LIVE $timeStr',
            style: TextStyle(
              color: widget.textColor,
              fontSize: widget.fontSize,
              fontFamily: 'monospace',
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

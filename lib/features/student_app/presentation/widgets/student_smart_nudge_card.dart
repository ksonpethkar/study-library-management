import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:study_library/models/student_model.dart';

/// Zero-extra-read Student contextual nudge card with daily dismissal persistence.
class StudentSmartNudgeCard extends StatefulWidget {
  final StudentModel student;
  final int gracePeriodDays;

  const StudentSmartNudgeCard({
    super.key,
    required this.student,
    this.gracePeriodDays = 3,
  });

  @override
  State<StudentSmartNudgeCard> createState() => _StudentSmartNudgeCardState();
}

class _StudentSmartNudgeCardState extends State<StudentSmartNudgeCard> {
  bool _dismissed = false;

  String get _dismissKey {
    final now = DateTime.now();
    return 'student_nudge_dismissed_${widget.student.id}_${now.year}_${now.month}_${now.day}';
  }

  @override
  void initState() {
    super.initState();
    _loadDismissed();
  }

  Future<void> _loadDismissed() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (mounted && prefs.getBool(_dismissKey) == true) {
        setState(() => _dismissed = true);
      }
    } catch (_) {}
  }

  Future<void> _dismissToday() async {
    setState(() => _dismissed = true);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_dismissKey, true);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    if (_dismissed) return const SizedBox.shrink();

    final s = widget.student;
    final status = s.effectiveStatusWithGrace(widget.gracePeriodDays);
    final now = DateTime.now();
    final todayMid = DateTime(now.year, now.month, now.day);
    final wallet = s.walletBalance ?? 0.0;

    String? title;
    String? subtitle;
    Color accent = const Color(0xFF0284C7);
    IconData icon = Icons.tips_and_updates_rounded;
    String ctaLabel = 'Renew Now';

    if (status == MembershipStatus.inactive && s.planEndDate == null) {
      title = 'Activate Your Study Pass';
      subtitle = 'Complete your first fee payment to activate your membership and lock your desk.';
      accent = const Color(0xFF0284C7);
      icon = Icons.rocket_launch_rounded;
      ctaLabel = 'Activate Pass';
    } else if (status == MembershipStatus.grace && s.planEndDate != null) {
      final endMid = DateTime(s.planEndDate!.year, s.planEndDate!.month, s.planEndDate!.day);
      final day = todayMid.difference(endMid).inDays.clamp(1, widget.gracePeriodDays);
      final left = (widget.gracePeriodDays - day).clamp(0, widget.gracePeriodDays);
      final hoursLeft = left * 24 + (23 - now.hour).clamp(0, 23);
      title = left == 0
          ? 'Last Day to Keep Your Desk! (~${hoursLeft}h left)'
          : 'Grace Period — $left Day${left == 1 ? '' : 's'} (~${hoursLeft}h) Left';
      subtitle = 'Renew now to protect your assigned desk from auto-release.';
      accent = const Color(0xFFDC2626);
      icon = Icons.hourglass_bottom_rounded;
      ctaLabel = 'Pay via UPI';
    } else if (status == MembershipStatus.active && s.planEndDate != null) {
      final endMid = DateTime(s.planEndDate!.year, s.planEndDate!.month, s.planEndDate!.day);
      final daysLeft = endMid.difference(todayMid).inDays;
      if (daysLeft >= 0 && daysLeft <= 3) {
        title = daysLeft == 0
            ? 'Your Plan Ends Today'
            : 'Renew Early — $daysLeft Day${daysLeft == 1 ? '' : 's'} Remaining';
        subtitle = 'Validity extends smoothly from the day after your current plan ends.';
        accent = const Color(0xFFD97706);
        icon = Icons.event_repeat_rounded;
      } else if (daysLeft > 10 && wallet <= 0) {
        title = 'Tip: Save With Multi-Month Plans';
        subtitle = 'Check 3- or 6-month plans to lock your desk without monthly reminders.';
        accent = const Color(0xFF4F46E5);
        icon = Icons.savings_rounded;
        ctaLabel = 'View Plans';
      }
    } else if (status == MembershipStatus.expired &&
        s.previousSeatId != null &&
        s.previousSeatId!.isNotEmpty) {
      title = 'Ready to Come Back?';
      subtitle = 'Renew anytime — if ${SeatHelper.formatDeskLabel(seatId: s.previousSeatId)} is free, it will be reassigned to you.';
      accent = const Color(0xFF7C3AED);
      icon = Icons.chair_alt_rounded;
      ctaLabel = 'Rejoin';
    }

    if (title == null && wallet > 0) {
      title = '₹${wallet.toStringAsFixed(0)} Wallet Credit Available';
      subtitle = 'Your credit will be applied automatically on your next renewal.';
      accent = const Color(0xFF059669);
      icon = Icons.account_balance_wallet_rounded;
      ctaLabel = 'Use Credit';
    }

    if (title == null) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accent.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Icon(icon, color: accent, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: accent)),
                if (subtitle != null)
                  Text(subtitle, style: const TextStyle(fontSize: 11.5)),
              ],
            ),
          ),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: accent,
              visualDensity: VisualDensity.compact,
            ),
            onPressed: () => context.push(Routes.studentRenew),
            child: Text(ctaLabel, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          IconButton(
            icon: const Icon(Icons.close_rounded, size: 16),
            tooltip: 'Dismiss for today',
            onPressed: _dismissToday,
          ),
        ],
      ),
    );
  }
}

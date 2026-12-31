import 'package:intl/intl.dart';
import 'package:study_library/models/expense_model.dart';
import 'package:study_library/models/plan_model.dart';
import 'package:study_library/models/student_model.dart';

/// Priority category for zero-read Smart Action Queue & suggestions.
enum SmartActionPriority { critical, high, medium, info, none }

class SmartNextAction {
  final String title;
  final String subtitle;
  final String actionLabel;
  final String actionType; // 'whatsapp_grace' | 'whatsapp_expiring' | 'whatsapp_rejoin' | 'clear_due' | 'activate_fee' | 'refund_deposit' | 'none'
  final SmartActionPriority priority;

  const SmartNextAction({
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.actionType,
    required this.priority,
  });

  static const none = SmartNextAction(
    title: '',
    subtitle: '',
    actionLabel: '',
    actionType: 'none',
    priority: SmartActionPriority.none,
  );
}

class SmartQueueSummary {
  final int graceEndingToday;
  final int expiringIn3Days;
  final int unpaidFirstActivation;
  final int pendingDues;
  final int expiredWithOldSeat;
  final int unrefundedDeposits;
  final int powerSurchargeActive;
  final double totalPendingDues;
  final double atRiskRevenue;

  const SmartQueueSummary({
    this.graceEndingToday = 0,
    this.expiringIn3Days = 0,
    this.unpaidFirstActivation = 0,
    this.pendingDues = 0,
    this.expiredWithOldSeat = 0,
    this.unrefundedDeposits = 0,
    this.powerSurchargeActive = 0,
    this.totalPendingDues = 0,
    this.atRiskRevenue = 0,
  });
}

class CashFlowForecast {
  final double expected30DayRenewals;
  final double monthlyRecurringExpenses;
  final double atRiskRevenue;
  final double projectedNet;
  final bool hasHighDueAnomaly;

  const CashFlowForecast({
    required this.expected30DayRenewals,
    required this.monthlyRecurringExpenses,
    required this.atRiskRevenue,
    required this.projectedNet,
    required this.hasHighDueAnomaly,
  });
}

/// Pure in-memory intelligence engine (0 extra Firestore reads).
/// Strictly based on plan validity, payment status, dues, grace period,
/// security deposits, power surcharge, and seat availability (NO attendance).
class StudentIntelligenceService {
  StudentIntelligenceService._();

  /// Quiet hours guard: reminders/nudges should only be suggested 9:00 AM – 8:00 PM.
  static bool isWithinReminderHours(DateTime now) {
    return now.hour >= 9 && now.hour < 20;
  }

  /// Renewal churn / retention risk score (0–100) using zero attendance data.
  static int computeChurnRiskScore(
    StudentModel s, {
    int gracePeriodDays = 3,
    DateTime? now,
  }) {
    final effNow = now ?? DateTime.now();
    final todayMid = DateTime(effNow.year, effNow.month, effNow.day);
    final status = s.effectiveStatusWithGrace(gracePeriodDays);
    if (status == MembershipStatus.archived ||
        status == MembershipStatus.blocked ||
        status == MembershipStatus.pending) {
      return 0;
    }

    int score = 0;
    final due = s.pendingDueBalance ?? 0.0;
    if (due > 0) score += 25;
    if (due >= 1000) score += 10;

    if (status == MembershipStatus.expired) {
      score += 55;
    } else if (status == MembershipStatus.grace) {
      score += 35;
      if (s.planEndDate != null) {
        final endMid = DateTime(s.planEndDate!.year, s.planEndDate!.month, s.planEndDate!.day);
        final daysPast = todayMid.difference(endMid).inDays;
        if (daysPast >= gracePeriodDays) score += 15;
      }
    } else if (status == MembershipStatus.active && s.planEndDate != null) {
      final endMid = DateTime(s.planEndDate!.year, s.planEndDate!.month, s.planEndDate!.day);
      final daysLeft = endMid.difference(todayMid).inDays;
      if (daysLeft <= 1) {
        score += 20;
      } else if (daysLeft <= 3) {
        score += 10;
      }
    } else if (status == MembershipStatus.inactive && s.planEndDate == null) {
      score += 30;
    }

    return score.clamp(0, 100);
  }

  /// Determines the single highest-priority next action for a student (0 extra reads).
  static SmartNextAction computeSmartNextAction(
    StudentModel s, {
    int gracePeriodDays = 3,
    DateTime? now,
  }) {
    final effNow = now ?? DateTime.now();
    final todayMid = DateTime(effNow.year, effNow.month, effNow.day);
    final status = s.effectiveStatusWithGrace(gracePeriodDays);
    final due = s.pendingDueBalance ?? 0.0;

    // 1. Unrefunded security deposit on archived/expired student
    if ((status == MembershipStatus.archived || status == MembershipStatus.expired) &&
        (s.securityDepositAmount ?? 0) > 0 &&
        !s.isDepositRefunded) {
      return SmartNextAction(
        title: 'Security Deposit Refund Pending',
        subtitle:
            '₹${s.securityDepositAmount!.toStringAsFixed(0)} refundable deposit is still marked unrefunded.',
        actionLabel: 'Review Deposit',
        actionType: 'refund_deposit',
        priority: SmartActionPriority.high,
      );
    }

    // 2. First-time approved unpaid student
    if (status == MembershipStatus.inactive && s.planEndDate == null) {
      return const SmartNextAction(
        title: 'Admission Approved — First Fee Pending',
        subtitle: 'Send activation reminder so student can pay and unlock their pass.',
        actionLabel: 'Send Reminder',
        actionType: 'activate_fee',
        priority: SmartActionPriority.high,
      );
    }

    // 3. Grace period urgency
    if (status == MembershipStatus.grace && s.planEndDate != null) {
      final endMid = DateTime(s.planEndDate!.year, s.planEndDate!.month, s.planEndDate!.day);
      final graceDay = todayMid.difference(endMid).inDays.clamp(1, gracePeriodDays);
      final isLastDay = graceDay >= gracePeriodDays;
      return SmartNextAction(
        title: isLastDay
            ? 'Grace Period Ends Today (Day $graceDay/$gracePeriodDays)'
            : 'In Grace Period (Day $graceDay/$gracePeriodDays)',
        subtitle: isLastDay
            ? 'Seat will auto-release after today. Send an urgent renewal alert.'
            : 'Seat is currently held. Send a polite WhatsApp renewal reminder.',
        actionLabel: 'Send Alert',
        actionType: 'whatsapp_grace',
        priority: isLastDay ? SmartActionPriority.critical : SmartActionPriority.high,
      );
    }

    // 4. Stored pending due balance
    if (due > 0) {
      final cycleText = (s.dueCycleLabel != null && s.dueCycleLabel!.isNotEmpty)
          ? ' (${s.dueCycleLabel})'
          : '';
      return SmartNextAction(
        title: 'Outstanding Due: ₹${due.toStringAsFixed(0)}$cycleText',
        subtitle: 'Record fee payment to clear the balance and keep records accurate.',
        actionLabel: 'Clear Due',
        actionType: 'clear_due',
        priority: SmartActionPriority.high,
      );
    }

    // 5. Expired rejoin suggestion
    if (status == MembershipStatus.expired) {
      final hasOldSeat = s.previousSeatId != null && s.previousSeatId!.isNotEmpty;
      return SmartNextAction(
        title: 'Membership Expired',
        subtitle: hasOldSeat
            ? 'Previous desk ${s.previousSeatId} on record. Send a 1-tap Rejoin Offer.'
            : 'Send a Rejoin Offer to invite this student back.',
        actionLabel: 'Send Rejoin Offer',
        actionType: 'whatsapp_rejoin',
        priority: SmartActionPriority.medium,
      );
    }

    // 6. Expiring within 3 days
    if (status == MembershipStatus.active && s.planEndDate != null) {
      final endMid = DateTime(s.planEndDate!.year, s.planEndDate!.month, s.planEndDate!.day);
      final daysLeft = endMid.difference(todayMid).inDays;
      if (daysLeft >= 0 && daysLeft <= 3) {
        return SmartNextAction(
          title: daysLeft == 0 ? 'Plan Expires Today' : 'Expires in $daysLeft Day${daysLeft == 1 ? '' : 's'}',
          subtitle: 'Advance renewal extends validity from ${DateFormat('dd MMM').format(endMid.add(const Duration(days: 1)))}.',
          actionLabel: 'Send Alert',
          actionType: 'whatsapp_expiring',
          priority: daysLeft <= 1 ? SmartActionPriority.high : SmartActionPriority.medium,
        );
      }
    }

    return SmartNextAction.none;
  }

  /// Computes dashboard Smart Action Queue counts strictly in memory (0 extra reads).
  static SmartQueueSummary computeSmartQueueSummary(
    List<StudentModel> students, {
    Map<String, double> planPrices = const {},
    int gracePeriodDays = 3,
    DateTime? now,
  }) {
    final effNow = now ?? DateTime.now();
    final todayMid = DateTime(effNow.year, effNow.month, effNow.day);

    int graceEndingToday = 0;
    int expiringIn3Days = 0;
    int unpaidFirstActivation = 0;
    int pendingDues = 0;
    int expiredWithOldSeat = 0;
    int unrefundedDeposits = 0;
    int powerSurchargeActive = 0;
    double totalPendingDues = 0;
    double atRiskRevenue = 0;

    for (final s in students) {
      final status = s.effectiveStatusWithGrace(gracePeriodDays);
      final due = s.pendingDueBalance ?? 0.0;
      final baseFee = (s.planId != null && planPrices.containsKey(s.planId))
          ? planPrices[s.planId]!
          : (s.customPlanFee ?? 0.0);

      if (due > 0) {
        pendingDues++;
        totalPendingDues += due;
      }

      if (s.hasPowerSurcharge && status == MembershipStatus.active) {
        powerSurchargeActive++;
      }

      if ((status == MembershipStatus.archived || status == MembershipStatus.expired) &&
          (s.securityDepositAmount ?? 0) > 0 &&
          !s.isDepositRefunded) {
        unrefundedDeposits++;
      }

      if (status == MembershipStatus.inactive && s.planEndDate == null) {
        unpaidFirstActivation++;
      } else if (status == MembershipStatus.grace && s.planEndDate != null) {
        atRiskRevenue += due > 0 ? due : baseFee;
        final endMid = DateTime(s.planEndDate!.year, s.planEndDate!.month, s.planEndDate!.day);
        final graceDay = todayMid.difference(endMid).inDays;
        if (graceDay >= gracePeriodDays) {
          graceEndingToday++;
        }
      } else if (status == MembershipStatus.expired) {
        if (s.previousSeatId != null && s.previousSeatId!.isNotEmpty) {
          expiredWithOldSeat++;
        }
      } else if (status == MembershipStatus.active && s.planEndDate != null) {
        final endMid = DateTime(s.planEndDate!.year, s.planEndDate!.month, s.planEndDate!.day);
        final daysLeft = endMid.difference(todayMid).inDays;
        if (daysLeft >= 0 && daysLeft <= 3) {
          expiringIn3Days++;
        }
      }
    }

    return SmartQueueSummary(
      graceEndingToday: graceEndingToday,
      expiringIn3Days: expiringIn3Days,
      unpaidFirstActivation: unpaidFirstActivation,
      pendingDues: pendingDues,
      expiredWithOldSeat: expiredWithOldSeat,
      unrefundedDeposits: unrefundedDeposits,
      powerSurchargeActive: powerSurchargeActive,
      totalPendingDues: totalPendingDues,
      atRiskRevenue: atRiskRevenue,
    );
  }

  /// Projects next 30-day renewal inflow vs current-month expenses in memory.
  static CashFlowForecast computeCashFlowForecast({
    required List<StudentModel> students,
    required List<PlanModel> plans,
    required List<ExpenseModel> expenses,
    int gracePeriodDays = 3,
    DateTime? now,
  }) {
    final effNow = now ?? DateTime.now();
    final todayMid = DateTime(effNow.year, effNow.month, effNow.day);
    final in30Days = todayMid.add(const Duration(days: 30));
    final planMap = {for (final p in plans) p.id: p.price};

    double expectedRenewals = 0;
    double atRisk = 0;
    double totalDue = 0;

    for (final s in students) {
      final status = s.effectiveStatusWithGrace(gracePeriodDays);
      final due = s.pendingDueBalance ?? 0.0;
      final baseFee = (s.planId != null && planMap.containsKey(s.planId))
          ? planMap[s.planId]!
          : (s.customPlanFee ?? 0.0);
      final effectiveFee =
          baseFee + (s.hasPowerSurcharge ? (s.powerSurchargeAmount ?? 0.0) : 0.0);

      totalDue += due;
      if (status == MembershipStatus.grace) {
        atRisk += due > 0 ? due : effectiveFee;
      } else if (status == MembershipStatus.active && s.planEndDate != null) {
        final endMid = DateTime(s.planEndDate!.year, s.planEndDate!.month, s.planEndDate!.day);
        if (!endMid.isBefore(todayMid) && !endMid.isAfter(in30Days)) {
          expectedRenewals += effectiveFee;
        }
      }
    }

    final currentMonthExpenses = expenses
        .where((e) => !e.isDeleted && e.date.year == effNow.year && e.date.month == effNow.month)
        .fold<double>(0.0, (sum, e) => sum + e.amount);

    final hasHighDueAnomaly =
        expectedRenewals > 0 && (totalDue / expectedRenewals) > 0.20;

    return CashFlowForecast(
      expected30DayRenewals: expectedRenewals,
      monthlyRecurringExpenses: currentMonthExpenses,
      atRiskRevenue: atRisk,
      projectedNet: expectedRenewals - currentMonthExpenses,
      hasHighDueAnomaly: hasHighDueAnomaly,
    );
  }
}

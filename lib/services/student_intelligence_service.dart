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

  /// Detects orphan active students (missing plan/expiry), duplicate seat overlaps,
  /// and 7+ day expired rejoin candidates purely in memory (0 extra Firestore reads).
  static ({
    int orphanActiveCount,
    List<String> duplicateSeatIds,
    int rejoin7PlusDaysCount,
    int draftRiskCount,
  }) detectOrphanAndDuplicateGuards(
    List<StudentModel> students, {
    int gracePeriodDays = 3,
    DateTime? now,
  }) {
    final effNow = now ?? DateTime.now();
    final todayMid = DateTime(effNow.year, effNow.month, effNow.day);
    int orphanActiveCount = 0;
    int rejoin7PlusDaysCount = 0;
    final seatOwners = <String, int>{};

    for (final s in students) {
      final status = s.effectiveStatusWithGrace(gracePeriodDays);
      if (status == MembershipStatus.active) {
        if ((s.planId == null || s.planId!.isEmpty) || s.planEndDate == null) {
          orphanActiveCount++;
        }
      }
      if (status == MembershipStatus.active || status == MembershipStatus.grace) {
        final seat = s.seatId?.trim() ?? '';
        if (seat.isNotEmpty) {
          seatOwners[seat] = (seatOwners[seat] ?? 0) + 1;
        }
      }
      if (status == MembershipStatus.expired && s.planEndDate != null) {
        final endMid = DateTime(s.planEndDate!.year, s.planEndDate!.month, s.planEndDate!.day);
        if (todayMid.difference(endMid).inDays >= 7) {
          rejoin7PlusDaysCount++;
        }
      }
    }

    final duplicateSeatIds = seatOwners.entries
        .where((e) => e.value > 1)
        .map((e) => e.key)
        .toList();

    return (
      orphanActiveCount: orphanActiveCount,
      duplicateSeatIds: duplicateSeatIds,
      rejoin7PlusDaysCount: rejoin7PlusDaysCount,
      draftRiskCount: 0,
    );
  }

  /// Priority follow-up order (`Grace Last Day` → `Expiring Tomorrow` → `High Due` → `Expired 7+d Rejoin`),
  /// respecting `remindedStages` so students never get duplicate reminders (anti-spam).
  static List<StudentModel> buildPriorityFollowUpQueue(
    List<StudentModel> students, {
    int gracePeriodDays = 3,
    DateTime? now,
  }) {
    final effNow = now ?? DateTime.now();
    final todayMid = DateTime(effNow.year, effNow.month, effNow.day);
    final scored = <({StudentModel student, int rank})>[];

    for (final s in students) {
      final status = s.effectiveStatusWithGrace(gracePeriodDays);
      final reminded = s.remindedStages;
      if (status == MembershipStatus.grace && s.planEndDate != null) {
        final endMid = DateTime(s.planEndDate!.year, s.planEndDate!.month, s.planEndDate!.day);
        final graceDay = todayMid.difference(endMid).inDays;
        if (graceDay >= gracePeriodDays && !reminded.contains('grace_last_day')) {
          scored.add((student: s, rank: 1));
        }
      } else if (status == MembershipStatus.active && s.planEndDate != null) {
        final endMid = DateTime(s.planEndDate!.year, s.planEndDate!.month, s.planEndDate!.day);
        final daysLeft = endMid.difference(todayMid).inDays;
        if (daysLeft <= 1 && daysLeft >= 0 && !reminded.contains('expiring_tomorrow')) {
          scored.add((student: s, rank: 2));
        }
      } else if ((s.pendingDueBalance ?? 0) >= 500 && !reminded.contains('high_due')) {
        scored.add((student: s, rank: 3));
      } else if (status == MembershipStatus.expired && s.planEndDate != null) {
        final endMid = DateTime(s.planEndDate!.year, s.planEndDate!.month, s.planEndDate!.day);
        if (todayMid.difference(endMid).inDays >= 7 && !reminded.contains('rejoin_7d')) {
          scored.add((student: s, rank: 4));
        }
      }
    }

    scored.sort((a, b) => a.rank.compareTo(b.rank));
    return scored.map((e) => e.student).toList();
  }

  /// Computes peak seat demand months purely from in-memory student start/join dates.
  static ({int? peakMonth, int peakCount, Map<int, int> byMonth}) computeExamSeasonDemandInsight(
    List<StudentModel> students,
  ) {
    final byMonth = <int, int>{};
    for (final s in students) {
      final refDate = s.planStartDate ?? s.createdAt;
      if (refDate == null) continue;
      byMonth[refDate.month] = (byMonth[refDate.month] ?? 0) + 1;
    }
    int? peakMonth;
    int peakCount = 0;
    byMonth.forEach((m, count) {
      if (count > peakCount) {
        peakMonth = m;
        peakCount = count;
      }
    });
    return (peakMonth: peakMonth, peakCount: peakCount, byMonth: byMonth);
  }

  /// Matches the oldest waiting/pending student for a freshly released seat.
  static StudentModel? suggestWaitlistMatch({
    required List<StudentModel> students,
    String? preferredSectionId,
  }) {
    final waiting = students
        .where((s) => s.membershipStatus == MembershipStatus.pending)
        .toList();
    if (waiting.isEmpty) return null;
    waiting.sort((a, b) {
      final aPref = preferredSectionId != null && a.previousSectionId == preferredSectionId ? 0 : 1;
      final bPref = preferredSectionId != null && b.previousSectionId == preferredSectionId ? 0 : 1;
      if (aPref != bPref) return aPref.compareTo(bPref);
      final aTime = a.createdAt ?? DateTime(2099);
      final bTime = b.createdAt ?? DateTime(2099);
      return aTime.compareTo(bTime);
    });
    return waiting.first;
  }

  /// Verifies daily backup snapshot counts match live ledger counts.
  static bool computeBackupIntegrityCheck({
    required int liveStudents,
    required int liveReceipts,
    required int liveExpenses,
    required int backupStudents,
    required int backupReceipts,
    required int backupExpenses,
  }) {
    return liveStudents == backupStudents &&
        liveReceipts == backupReceipts &&
        liveExpenses == backupExpenses;
  }
}

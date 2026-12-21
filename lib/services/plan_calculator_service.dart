import 'package:study_library/models/plan_model.dart';
import 'package:study_library/models/student_model.dart';

/// Data class representing the result of a smart calendar-month-aligned plan calculation
class SmartPlanCalculation {
  final PlanModel plan;
  final DateTime startDate;
  final DateTime endDate;
  final int daysRemaining;
  final int totalCycleDays;
  final double dailyRate;
  final double fullPrice;
  final double proratedPrice;
  final bool isProrated;
  final String cycleLabel;

  // Bridge Bundle Fields (Available when joining on or after Day 20)
  final bool hasBridgeOption;
  final double? bridgePrice;
  final DateTime? bridgeEndDate;
  final String? bridgeCycleLabel;

  const SmartPlanCalculation({
    required this.plan,
    required this.startDate,
    required this.endDate,
    required this.daysRemaining,
    required this.totalCycleDays,
    required this.dailyRate,
    required this.fullPrice,
    required this.proratedPrice,
    required this.isProrated,
    required this.cycleLabel,
    this.hasBridgeOption = false,
    this.bridgePrice,
    this.bridgeEndDate,
    this.bridgeCycleLabel,
  });

  /// Formatted daily rate string e.g. "₹25.0/day"
  String get formattedDailyRate => '₹${dailyRate.toStringAsFixed(1)}/day';

  /// Formatted prorated price string e.g. "₹1,850"
  String get formattedProratedPrice => '₹${proratedPrice.toStringAsFixed(0)}';

  /// Formatted full price string e.g. "₹2,300"
  String get formattedFullPrice => '₹${fullPrice.toStringAsFixed(0)}';

  /// Formatted bridge bundle price string e.g. "₹2,950"
  String? get formattedBridgePrice => bridgePrice != null ? '₹${bridgePrice!.toStringAsFixed(0)}' : null;

  /// Convenient alias for endDate
  DateTime get effectiveExpiry => endDate;
}

enum RenewalType {
  advance,          // Renewing before expiry (extends from planEndDate + 1 day)
  backdatedGrace,   // Renewing during grace period (< 10 days since expiry, backdated to 1st of month)
  gapRenewal,       // Renewing after 10+ days gap (starts fresh from today with pro-rata / bridge options)
  fresh,            // Fresh admission or inactive student
}

/// Data class representing the result of a student membership renewal calculation
class RenewalCalculation {
  final RenewalType type;
  final DateTime startDate;
  final DateTime endDate;
  final double price;
  final bool isProrated;
  final String explanation;
  final SmartPlanCalculation smartCalc;

  const RenewalCalculation({
    required this.type,
    required this.startDate,
    required this.endDate,
    required this.price,
    required this.isProrated,
    required this.explanation,
    required this.smartCalc,
  });

  String get formattedPrice => '₹${price.toStringAsFixed(0)}';
}

/// Data class representing the result of a membership freeze / study vacation calculation (10+ days)
class FreezeCalculation {
  final DateTime originalEndDate;
  final DateTime freezeStartDate;
  final DateTime freezeEndDate;
  final int freezeDays;
  final DateTime newEndDate;
  final bool isValid;
  final String message;

  const FreezeCalculation({
    required this.originalEndDate,
    required this.freezeStartDate,
    required this.freezeEndDate,
    required this.freezeDays,
    required this.newEndDate,
    required this.isValid,
    required this.message,
  });
}

/// Data class representing the result of an early exit settlement and refund calculation
class ExitSettlementCalculation {
  final DateTime startDate;
  final DateTime originalEndDate;
  final DateTime exitDate;
  final int totalCycleDays;
  final int usedDays;
  final int unusedDays;
  final double dailyRate;
  final double totalPaid;
  final double fairUsageFee;
  final double grossRefund;
  final double processingFee;
  final double netRefund;
  final String explanation;

  const ExitSettlementCalculation({
    required this.startDate,
    required this.originalEndDate,
    required this.exitDate,
    required this.totalCycleDays,
    required this.usedDays,
    required this.unusedDays,
    required this.dailyRate,
    required this.totalPaid,
    required this.fairUsageFee,
    required this.grossRefund,
    required this.processingFee,
    required this.netRefund,
    required this.explanation,
  });

  String get formattedGrossRefund => '₹${grossRefund.toStringAsFixed(0)}';
  String get formattedNetRefund => '₹${netRefund.toStringAsFixed(0)}';
  String get formattedFairUsage => '₹${fairUsageFee.toStringAsFixed(0)}';
}

enum PlanTransitionType { upgrade, downgrade, lateralSwitch }

/// Data class representing the result of a plan upgrade / downgrade mid-cycle settlement
class PlanChangeSettlement {
  final PlanModel currentPlan;
  final PlanModel targetPlan;
  final PlanTransitionType transitionType;
  final DateTime changeDate;
  final DateTime currentStartDate;
  final DateTime currentEndDate;
  final int totalCurrentDays;
  final int usedDays;
  final int remainingDays;
  final double currentDailyRate;
  final double unusedCredit;

  // Fresh cycle parameters (starts from changeDate)
  final DateTime freshStartDate;
  final DateTime freshEndDate;
  final int freshDays;
  final double freshGrossPrice;
  final double freshNetPayable; // (freshGrossPrice - unusedCredit).clamp(0, inf)
  final double freshSurplusCredit; // (unusedCredit - freshGrossPrice).clamp(0, inf)

  // Extended Month-End Bundle (Remainder of current month + full target cycle)
  final DateTime extendedEndDate;
  final int extendedDays;
  final double extendedGrossPrice;
  final double extendedNetPayable;
  final double extendedSurplusCredit;

  // Scheduled downgrade parameters (takes effect on currentEndDate + 1)
  final DateTime scheduledStartDate;
  final DateTime scheduledEndDate;
  final int scheduledDays;

  // Prorated / mid-cycle difference
  final double newPlanProratedFee;
  final double netDifference; // Positive = student pays difference; Negative = refund/credit to student
  final bool isUpgrade;
  final DateTime newEndDate;
  final String explanation;

  const PlanChangeSettlement({
    required this.currentPlan,
    required this.targetPlan,
    required this.transitionType,
    required this.changeDate,
    required this.currentStartDate,
    required this.currentEndDate,
    required this.totalCurrentDays,
    required this.usedDays,
    required this.remainingDays,
    required this.currentDailyRate,
    required this.unusedCredit,
    required this.freshStartDate,
    required this.freshEndDate,
    required this.freshDays,
    required this.freshGrossPrice,
    required this.freshNetPayable,
    required this.freshSurplusCredit,
    required this.extendedEndDate,
    required this.extendedDays,
    required this.extendedGrossPrice,
    required this.extendedNetPayable,
    required this.extendedSurplusCredit,
    required this.scheduledStartDate,
    required this.scheduledEndDate,
    required this.scheduledDays,
    required this.newPlanProratedFee,
    required this.netDifference,
    required this.isUpgrade,
    required this.newEndDate,
    required this.explanation,
  });

  bool get isDowngrade => transitionType == PlanTransitionType.downgrade;
  bool get isLateralSwitch => transitionType == PlanTransitionType.lateralSwitch;
  double get payableByStudent => netDifference > 0 ? netDifference : 0.0;
  double get refundableToStudent => netDifference < 0 ? (-netDifference) : 0.0;
}

/// Service that computes fair prorated billing for plans aligned with calendar month ends
class PlanCalculatorService {
  /// Intelligently finds the monthly plan from catalog/active plans.
  /// Matches DurationUnit.months == 1, DurationUnit.days between 28 and 31 (e.g. 30 days),
  /// or any plan with "month" in its name.
  static PlanModel? findMonthlyPlan(Iterable<PlanModel> plans) {
    if (plans.isEmpty) return null;
    final m1 = plans.where((p) => p.durationUnit == DurationUnit.months && p.duration == 1).firstOrNull;
    if (m1 != null) return m1;
    final d30 = plans.where((p) => p.durationUnit == DurationUnit.days && p.duration >= 28 && p.duration <= 31).firstOrNull;
    if (d30 != null) return d30;
    final nameMatch = plans.where((p) => p.name.toLowerCase().contains('month')).firstOrNull;
    if (nameMatch != null) return nameMatch;
    return plans.firstOrNull;
  }

  /// Returns the base monthly price from plans catalog, defaulting to 700.0 if not yet configured.
  static double getBaseMonthlyPrice(Iterable<PlanModel> plans) {
    final m = findMonthlyPlan(plans);
    return m?.price ?? 700.0;
  }

  /// Computes end date from start date and plan duration parameters.
  /// Strictly aligns to the end of the calendar month (e.g. Oct 31 23:59:59).
  static DateTime calculatePlanEndDate(DateTime startDate, int duration, DurationUnit unit) {
    // Normalize startDate to start of day
    final cleanStart = DateTime(startDate.year, startDate.month, startDate.day);
    if (unit == DurationUnit.months) {
      if (cleanStart.day == 1) {
        return DateTime(cleanStart.year, cleanStart.month + duration, 0, 23, 59, 59);
      } else {
        // Ends on (start day - 1) of target month e.g. 23 Nov -> 22 Dec
        final targetMonth = cleanStart.month + duration;
        final targetYear = cleanStart.year + (targetMonth - 1) ~/ 12;
        final normalizedMonth = ((targetMonth - 1) % 12) + 1;
        final daysInTargetMonth = DateTime(targetYear, normalizedMonth + 1, 0).day;
        final targetDay = (cleanStart.day - 1).clamp(1, daysInTargetMonth);
        return DateTime(targetYear, normalizedMonth, targetDay, 23, 59, 59);
      }
    } else if (unit == DurationUnit.weeks) {
      return cleanStart.add(Duration(days: duration * 7)).subtract(const Duration(seconds: 1));
    } else {
      // Days-based plan: add exact days from the start date
      final effectiveDays = duration > 0 ? duration : 30;
      return cleanStart
          .add(Duration(days: effectiveDays))
          .subtract(const Duration(seconds: 1));
    }
  }

  /// Computes the effective daily rate for any plan
  static double getDailyRate(PlanModel plan) {
    if (plan.price <= 0) return 0.0;
    final standardDays = getStandardCycleDays(plan);
    if (standardDays <= 0) return 0.0;
    return plan.price / standardDays;
  }

  /// Returns the standard number of days for the plan duration
  static int getStandardCycleDays(PlanModel plan) {
    final duration = plan.duration > 0 ? plan.duration : 1;
    switch (plan.durationUnit) {
      case DurationUnit.days:
        return 30; // standard calendar month basis
      case DurationUnit.weeks:
        return duration * 7;
      case DurationUnit.months:
        if (duration == 1) return 30;
        if (duration == 3) return 90; // Standard Quarter
        if (duration == 6) return 180; // Standard Half-Year
        if (duration == 12) return 365; // Standard Annual
        return duration * 30;
    }
  }

  /// Computes strict calendar-month-end aligned date for a given start date and duration.
  /// Example:
  /// - Starting 16 Nov, duration 1 month  -> Ends 30 Nov 23:59:59 (Current month end)
  /// - Starting 16 Nov, duration 3 months -> Ends 31 Jan 23:59:59 (3rd month end)
  /// - Starting 16 Nov, duration 6 months -> Ends 30 Apr 23:59:59 (6th month end)
  /// - Starting 16 Nov, duration 12 months -> Ends 31 Oct 23:59:59 (12th month end)
  static DateTime calculateMonthEndDate({
    required DateTime startDate,
    required int durationMonths,
    bool extendExtraMonth = false,
  }) {
    final cleanStart = DateTime(startDate.year, startDate.month, startDate.day);
    final effectiveDuration = durationMonths > 0 ? durationMonths : 1;
    final totalMonthsToAdd = effectiveDuration + (extendExtraMonth ? 1 : 0);
    return DateTime(cleanStart.year, cleanStart.month + totalMonthsToAdd, 0, 23, 59, 59, 999);
  }

  /// Computes fair pro-rata fee for any arbitrary date range based on standard plan duration.
  static double calculateProratedFeeForRange({
    required PlanModel plan,
    required DateTime startDate,
    required DateTime endDate,
  }) {
    final cleanStart = DateTime(startDate.year, startDate.month, startDate.day);
    final cleanEnd = DateTime(endDate.year, endDate.month, endDate.day);
    final totalDays = cleanEnd.difference(cleanStart).inDays + 1;
    if (totalDays <= 0) return 0.0;

    final standardDays = getStandardCycleDays(plan);
    final dailyRate = standardDays > 0 ? (plan.price / standardDays) : (plan.price / 30);
    final rawFee = totalDays * dailyRate;
    // Round cleanly to 10 for cash/UPI convenience
    return ((rawFee / 10).round() * 10.0).clamp(50.0, double.infinity);
  }

  /// Calculates smart calendar-month-end aligned plan details.
  /// Strictly aligns to the current calendar month end (e.g. Oct 31 23:59:59).
  /// Mid-month joiners are automatically and fairly prorated for remaining days.
  /// Joining on or after Day 20 activates the "Bridge Bundle" option (Remainder + Next Full Month).
  static SmartPlanCalculation calculateSmartPlan({
    required PlanModel plan,
    DateTime? fromDate,
    bool isBridgeBundle = false,
    int? bundleThresholdDays,
  }) {
    final start = fromDate ?? DateTime.now();
    final startDay = DateTime(start.year, start.month, start.day);
    final isDays = plan.durationUnit == DurationUnit.days;
    final int duration = isDays
        ? ((plan.duration / 30).round().clamp(1, 12))
        : (plan.duration > 0 ? plan.duration : 1);

    DateTime cycleStart;
    DateTime cycleEnd;
    String cycleLabel;
    int totalCycleDays;
    int daysRemaining;
    bool isProrated = false;

    final int daysInCurrentMonthForCheck = DateTime(startDay.year, startDay.month + 1, 0).day;
    final int remainingInCurrentMonthForCheck =
        (daysInCurrentMonthForCheck - startDay.day + 1).clamp(1, daysInCurrentMonthForCheck);

    // Check if Bridge Bundle option is available:
    // If bundleThresholdDays is provided (e.g. 20, 15, 10, 5), trigger when remaining days <= threshold (and not 1st of month).
    // Otherwise keep default backward-compatible threshold (joining on or after 20th of the month).
    final bool meetsBridgeThreshold = bundleThresholdDays != null
        ? (startDay.day > 1 && remainingInCurrentMonthForCheck <= bundleThresholdDays)
        : (startDay.day >= 20);

    // Multi-month passes already span multiple months, so bridge bundle is only for 1-month passes.
    final bool hasBridgeOption =
        meetsBridgeThreshold && (plan.durationUnit == DurationUnit.months || isDays) && duration == 1;
    double? bridgePrice;
    DateTime? bridgeEndDate;
    String? bridgeCycleLabel;

    if (plan.durationUnit == DurationUnit.months || isDays) {
      // 1. Current Month Calculations
      final daysInCurrentMonth = DateTime(startDay.year, startDay.month + 1, 0).day;
      final daysRemainingInCurrentMonth = (daysInCurrentMonth - startDay.day + 1).clamp(1, daysInCurrentMonth);
      final currentMonthDailyRate = plan.price / daysInCurrentMonth;
      final rawCurrentMonthFee = daysRemainingInCurrentMonth * currentMonthDailyRate;
      final currentMonthProrated = startDay.day == 1
          ? plan.price
          : ((rawCurrentMonthFee / 10).round() * 10.0).clamp(plan.price < 50.0 ? 0.0 : 50.0, plan.price);

      // 2. Next Month Calculations (for Bridge Bundle)
      if (hasBridgeOption) {
        final nextMonthStart = DateTime(startDay.year, startDay.month + 1, 1);
        bridgeEndDate = DateTime(nextMonthStart.year, nextMonthStart.month + duration, 0, 23, 59, 59);
        final rawBridgePrice = currentMonthProrated + plan.price;
        // Clean round to 10 for cash/UPI handling
        bridgePrice = ((rawBridgePrice / 10).round() * 10.0);
        bridgeCycleLabel = 'Combined Pass: Rest of ${_monthName(startDay.month)} (${daysRemainingInCurrentMonth}d) + Full ${_monthName(nextMonthStart.month)}';
      }

      if (isBridgeBundle && hasBridgeOption && bridgeEndDate != null && bridgePrice != null) {
        cycleStart = startDay;
        cycleEnd = bridgeEndDate;
        cycleLabel = bridgeCycleLabel!;
        totalCycleDays = cycleEnd.difference(DateTime(startDay.year, startDay.month, 1)).inDays + 1;
        daysRemaining = cycleEnd.difference(startDay).inDays + 1;
        isProrated = true;
      } else {
        cycleStart = DateTime(startDay.year, startDay.month, 1);
        cycleEnd = DateTime(startDay.year, startDay.month + duration, 0, 23, 59, 59);
        totalCycleDays = cycleEnd.difference(cycleStart).inDays + 1;
        daysRemaining = cycleEnd.difference(startDay).inDays + 1;
        isProrated = startDay.day > 1 && daysRemaining < totalCycleDays && totalCycleDays > 0;

        if (duration == 1) {
          cycleLabel = 'Current Month (ends ${_monthName(cycleEnd.month)} ${cycleEnd.day})';
        } else if (duration == 3) {
          cycleLabel = 'Quarterly (ends ${_monthName(cycleEnd.month)} ${cycleEnd.day})';
        } else if (duration == 6) {
          cycleLabel = 'Half-Yearly (ends ${_monthName(cycleEnd.month)} ${cycleEnd.day})';
        } else if (duration == 12) {
          cycleLabel = 'Annual (ends ${_monthName(cycleEnd.month)} ${cycleEnd.day})';
        } else {
          cycleLabel = '${duration}M Cycle (ends ${_monthName(cycleEnd.month)} ${cycleEnd.day})';
        }
      }
    } else if (plan.durationUnit == DurationUnit.weeks) {
      cycleStart = startDay;
      cycleEnd = startDay.add(Duration(days: duration * 7)).subtract(const Duration(seconds: 1));
      cycleLabel = '$duration Weeks';
      totalCycleDays = duration * 7;
      daysRemaining = totalCycleDays;
      isProrated = false;
    } else {
      // Days-based fallback
      cycleStart = startDay;
      cycleEnd = startDay.add(Duration(days: plan.duration > 0 ? plan.duration : 1)).subtract(const Duration(seconds: 1));
      cycleLabel = '${plan.duration} Days';
      totalCycleDays = plan.duration > 0 ? plan.duration : 1;
      daysRemaining = totalCycleDays;
      isProrated = false;
    }

    final standardDailyRate = getDailyRate(plan);

    double finalProratedPrice = plan.price;
    if (isBridgeBundle && bridgePrice != null) {
      finalProratedPrice = bridgePrice;
    } else if (isProrated) {
      // Use the actual subscription cycle's duration so multi-month plans (e.g. 3M, 6M)
      // are accurately prorated based on their full duration instead of dividing by a single month.
      final cycleDailyRate = totalCycleDays > 0 ? (plan.price / totalCycleDays) : (plan.price / 30);
      final rawFee = daysRemaining * cycleDailyRate;
      finalProratedPrice = ((rawFee / 10).round() * 10.0).clamp(plan.price < 50.0 ? 0.0 : 50.0, plan.price);
    }

    return SmartPlanCalculation(
      plan: plan,
      startDate: startDay,
      endDate: cycleEnd,
      daysRemaining: daysRemaining > 0 ? daysRemaining : 1,
      totalCycleDays: totalCycleDays,
      dailyRate: standardDailyRate,
      fullPrice: plan.price,
      proratedPrice: finalProratedPrice,
      isProrated: isProrated,
      cycleLabel: cycleLabel,
      hasBridgeOption: hasBridgeOption,
      bridgePrice: bridgePrice,
      bridgeEndDate: bridgeEndDate,
      bridgeCycleLabel: bridgeCycleLabel,
    );
  }

  /// Calculates dynamic pro-rata pricing for an explicit [startDate]..[endDate] range
  /// (e.g. when Admin overrides Plan Start / End dates in Add Student).
  static SmartPlanCalculation calculateCustomRangePlan({
    required PlanModel plan,
    required DateTime startDate,
    required DateTime endDate,
  }) {
    final s = DateTime(startDate.year, startDate.month, startDate.day);
    final e = DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59);
    final effectiveEnd = e.isBefore(s) ? DateTime(s.year, s.month, s.day, 23, 59, 59) : e;
    final days = (DateTime(effectiveEnd.year, effectiveEnd.month, effectiveEnd.day)
                .difference(s)
                .inDays +
            1)
        .clamp(1, 3660);
    final dailyRate = getDailyRate(plan);
    final rawFee = days * dailyRate;
    final roundedFee = ((rawFee / 10).round() * 10.0).clamp(50.0, 999999.0);
    final standardDays = getStandardCycleDays(plan);

    return SmartPlanCalculation(
      plan: plan,
      startDate: s,
      endDate: effectiveEnd,
      daysRemaining: days,
      totalCycleDays: standardDays,
      dailyRate: dailyRate,
      fullPrice: plan.price,
      proratedPrice: roundedFee,
      isProrated: days != standardDays,
      cycleLabel: 'Custom Range ($days Days)',
    );
  }

  static DateTime _computeCycleEnd(DateTime start, int durationMonths) {
    if (start.day == 1) {
      return DateTime(start.year, start.month + durationMonths, 0, 23, 59, 59);
    }
    // If start is within the last 3 days of the month (e.g. 28-30 Nov), snap to
    // the end of the next full calendar month(s) so billing re-aligns to the 1st.
    final daysInStartMonth = DateTime(start.year, start.month + 1, 0).day;
    final remainingInStartMonth = daysInStartMonth - start.day + 1;
    if (remainingInStartMonth <= 3) {
      return DateTime(start.year, start.month + 1 + durationMonths, 0, 23, 59, 59);
    }
    final targetMonthLastDay = DateTime(start.year, start.month + durationMonths + 1, 0).day;
    final clampedDay = start.day > targetMonthLastDay ? targetMonthLastDay : start.day;
    final anniversary = DateTime(start.year, start.month + durationMonths, clampedDay);
    final end = anniversary.subtract(const Duration(days: 1));
    return DateTime(end.year, end.month, end.day, 23, 59, 59);
  }

  /// Calculates renewal parameters honoring:
  /// - Advance Renewal (renewing before expiry: extends seamlessly from current planEndDate)
  /// - Backdated Grace Renewal (within [gracePeriodDays] since expiry: backdates to protect seats)
  /// - Gap Renewal (> [gracePeriodDays] since expiry: student was on a break, starts fresh from today with pro-rata!)
  static RenewalCalculation calculateRenewal({
    required StudentModel student,
    required PlanModel plan,
    DateTime? fromDate,
    bool chooseBridgeBundle = false,
    int gracePeriodDays = 3,
  }) {
    final now = fromDate ?? DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final isDeactivated = student.membershipStatus == MembershipStatus.inactive ||
        student.membershipStatus == MembershipStatus.archived;
    final currentEnd = isDeactivated ? null : student.planEndDate;

    if (currentEnd != null) {
      final cleanCurrentEnd = DateTime(currentEnd.year, currentEnd.month, currentEnd.day);

      // 1. Advance Renewal: current membership has not expired yet
      if (cleanCurrentEnd.isAfter(today) || cleanCurrentEnd.isAtSameMomentAs(today)) {
        final nextStart = DateTime(cleanCurrentEnd.year, cleanCurrentEnd.month, cleanCurrentEnd.day + 1);
        final nextEnd = _computeCycleEnd(nextStart, plan.duration);
        final smartCalc = calculateSmartPlan(plan: plan, fromDate: nextStart);
        return RenewalCalculation(
          type: RenewalType.advance,
          startDate: nextStart,
          endDate: nextEnd,
          price: plan.price,
          isProrated: false,
          explanation: 'Seamless Renewal: Continuous desk access starting ${_monthName(nextStart.month)} ${nextStart.day} until ${_monthName(nextEnd.month)} ${nextEnd.day}.',
          smartCalc: smartCalc,
        );
      }

      // 2. Expired: calculate the gap in days
      final daysSinceExpiry = today.difference(cleanCurrentEnd).inDays;
      final effectiveGraceWindow = gracePeriodDays > 0 ? gracePeriodDays : 0;

      // 3. Backdated Grace Renewal (within library grace period)
      // Student occupied/held the seat during grace period; backdate to day after expiry
      if (effectiveGraceWindow > 0 && daysSinceExpiry <= effectiveGraceWindow) {
        final backdatedStart = DateTime(cleanCurrentEnd.year, cleanCurrentEnd.month, cleanCurrentEnd.day + 1);
        final smartCalc = calculateSmartPlan(
          plan: plan,
          fromDate: backdatedStart,
          isBridgeBundle: chooseBridgeBundle,
        );
        final cycleEnd = chooseBridgeBundle && smartCalc.hasBridgeOption
            ? smartCalc.endDate
            : _computeCycleEnd(backdatedStart, plan.duration);
        final cyclePrice = chooseBridgeBundle && smartCalc.hasBridgeOption
            ? smartCalc.proratedPrice
            : plan.price;
        return RenewalCalculation(
          type: RenewalType.backdatedGrace,
          startDate: backdatedStart,
          endDate: cycleEnd,
          price: cyclePrice,
          isProrated: chooseBridgeBundle && smartCalc.hasBridgeOption,
          explanation: 'Grace Period — Day $daysSinceExpiry of $effectiveGraceWindow: Keeps your reserved desk and seat assignment protected from ${_monthName(backdatedStart.month)} ${backdatedStart.day}.',
          smartCalc: smartCalc,
        );
      }

      // 4. Gap Renewal (> gracePeriodDays since expiry):
      // Existing enrolled students NEVER get mid-month pro-rata discount on renewal
      // (prevents waiting past grace to pay less). Starts a full cycle from TODAY at full plan.price.
      final smartCalc = calculateSmartPlan(
        plan: plan,
        fromDate: today,
        isBridgeBundle: chooseBridgeBundle,
      );
      final fullCycleEnd = chooseBridgeBundle && smartCalc.hasBridgeOption
          ? smartCalc.endDate
          : _computeCycleEnd(today, plan.duration);
      final renewalPrice = chooseBridgeBundle && smartCalc.hasBridgeOption
          ? smartCalc.proratedPrice
          : plan.price;
      return RenewalCalculation(
        type: RenewalType.gapRenewal,
        startDate: today,
        endDate: fullCycleEnd,
        price: renewalPrice,
        isProrated: false,
        explanation: 'Welcome back after $daysSinceExpiry days! Starts a full cycle from today (${_monthName(today.month)} ${today.day}) until ${_monthName(fullCycleEnd.month)} ${fullCycleEnd.day}.',
        smartCalc: smartCalc,
      );
    }

    // 5. Fresh / Inactive existing student calculation (full plan price, no pro-rata discount)
    final smartCalc = calculateSmartPlan(
      plan: plan,
      fromDate: today,
      isBridgeBundle: chooseBridgeBundle,
    );
    final fullFreshEnd = chooseBridgeBundle && smartCalc.hasBridgeOption
        ? smartCalc.endDate
        : _computeCycleEnd(today, plan.duration);
    final freshPrice = chooseBridgeBundle && smartCalc.hasBridgeOption
        ? smartCalc.proratedPrice
        : plan.price;
    return RenewalCalculation(
      type: RenewalType.fresh,
      startDate: today,
      endDate: fullFreshEnd,
      price: freshPrice,
      isProrated: false,
      explanation: 'Full Cycle Renewal: Starts today (${_monthName(today.month)} ${today.day}) until ${_monthName(fullFreshEnd.month)} ${fullFreshEnd.day}.',
      smartCalc: smartCalc,
    );
  }

  /// Calculates study vacation / membership freeze validity extension (configurable minFreezeDays rule)
  static FreezeCalculation calculateMembershipFreeze({
    required StudentModel student,
    required DateTime freezeStartDate,
    required DateTime freezeEndDate,
    int minFreezeDays = 10,
  }) {
    final origEnd = student.planEndDate ?? DateTime.now();
    final cleanStart = DateTime(freezeStartDate.year, freezeStartDate.month, freezeStartDate.day);
    final cleanEnd = DateTime(freezeEndDate.year, freezeEndDate.month, freezeEndDate.day);

    final freezeDays = cleanEnd.difference(cleanStart).inDays + 1;
    final effectiveMinDays = minFreezeDays < 1 ? 1 : minFreezeDays;

    if (freezeDays < effectiveMinDays) {
      return FreezeCalculation(
        originalEndDate: origEnd,
        freezeStartDate: cleanStart,
        freezeEndDate: cleanEnd,
        freezeDays: freezeDays,
        newEndDate: origEnd,
        isValid: false,
        message: 'Membership freeze is only permitted for $effectiveMinDays or more consecutive days ($freezeDays days selected).',
      );
    }

    final newEndDate = origEnd.add(Duration(days: freezeDays));
    return FreezeCalculation(
      originalEndDate: origEnd,
      freezeStartDate: cleanStart,
      freezeEndDate: cleanEnd,
      freezeDays: freezeDays,
      newEndDate: newEndDate,
      isValid: true,
      message: 'Study vacation approved for $freezeDays days. Validity extended from ${_monthName(origEnd.month)} ${origEnd.day} to ${_monthName(newEndDate.month)} ${newEndDate.day}.',
    );
  }

  /// Calculates pricing for sub-1-month custom durations based on the Monthly Plan price
  static double calculateSubMonthPrice({
    required int days,
    required double monthlyPrice,
  }) {
    if (days <= 0 || monthlyPrice <= 0) return 0.0;
    final dailyRate = monthlyPrice / 30.0;
    final raw = days * dailyRate;
    // Round to nearest 5 for clean cash handling
    return (raw / 5).round() * 5.0;
  }

  /// Computes fair pro-rata exit settlement, unused days, fair usage fee, and refund amount
  static ExitSettlementCalculation calculateExitSettlement({
    required DateTime startDate,
    required DateTime originalEndDate,
    required DateTime exitDate,
    required double totalPaid,
    required PlanModel plan,
    double processingFee = 0.0,
  }) {
    final start = DateTime(startDate.year, startDate.month, startDate.day);
    final origEnd = DateTime(originalEndDate.year, originalEndDate.month, originalEndDate.day);
    final exit = DateTime(exitDate.year, exitDate.month, exitDate.day);

    final totalDays = origEnd.difference(start).inDays + 1;
    final used = (exit.difference(start).inDays + 1).clamp(0, totalDays);
    final unused = (totalDays - used).clamp(0, totalDays);

    final dailyRate = totalDays > 0 ? (plan.price / totalDays) : getDailyRate(plan);

    double fairUsageFee = 0.0;
    if (used >= totalDays) {
      fairUsageFee = totalPaid;
    } else if (used > 0) {
      final rawUsage = used * dailyRate;
      // Round to nearest 10 for clean handling
      fairUsageFee = ((rawUsage / 10).round() * 10.0).clamp(0.0, totalPaid);
    }

    final grossRefund = (totalPaid - fairUsageFee).clamp(0.0, double.infinity);
    final netRefund = (grossRefund - processingFee).clamp(0.0, double.infinity);

    final explanation = used >= totalDays
        ? 'Full term of $totalDays days completed. No refund applicable.'
        : 'Used $used of $totalDays days ($unused days unused). Fair usage: ₹${fairUsageFee.toStringAsFixed(0)} out of ₹${totalPaid.toStringAsFixed(0)} paid.';

    return ExitSettlementCalculation(
      startDate: start,
      originalEndDate: origEnd,
      exitDate: exit,
      totalCycleDays: totalDays,
      usedDays: used,
      unusedDays: unused,
      dailyRate: dailyRate,
      totalPaid: totalPaid,
      fairUsageFee: fairUsageFee,
      grossRefund: grossRefund,
      processingFee: processingFee,
      netRefund: netRefund,
      explanation: explanation,
    );
  }

  /// Computes fair credit adjustment when upgrading or downgrading between plans mid-cycle
  static PlanChangeSettlement calculatePlanChangeSettlement({
    required PlanModel currentPlan,
    required PlanModel targetPlan,
    required DateTime currentStartDate,
    required DateTime currentEndDate,
    DateTime? changeDate,
    required double totalPaidForCurrent,
  }) {
    final now = changeDate ?? DateTime.now();
    final change = DateTime(now.year, now.month, now.day);
    final start = DateTime(currentStartDate.year, currentStartDate.month, currentStartDate.day);
    final end = DateTime(currentEndDate.year, currentEndDate.month, currentEndDate.day);

    final totalDays = end.difference(start).inDays + 1;
    final used = (change.difference(start).inDays).clamp(0, totalDays);
    final remaining = (totalDays - used).clamp(0, totalDays);

    final currentDailyRate = totalDays > 0 ? (totalPaidForCurrent / totalDays) : getDailyRate(currentPlan);
    final rawCredit = remaining * currentDailyRate;
    final unusedCredit = ((rawCredit / 10).round() * 10.0).clamp(0.0, totalPaidForCurrent);

    // Transition type determination
    final int curMonths = currentPlan.durationUnit == DurationUnit.months
        ? (currentPlan.duration > 0 ? currentPlan.duration : 1)
        : (currentPlan.durationUnit == DurationUnit.weeks
            ? (currentPlan.duration / 4).round().clamp(1, 12)
            : (currentPlan.duration / 30).round().clamp(1, 12));

    final int targetMonths = targetPlan.durationUnit == DurationUnit.months
        ? (targetPlan.duration > 0 ? targetPlan.duration : 1)
        : (targetPlan.durationUnit == DurationUnit.weeks
            ? (targetPlan.duration / 4).round().clamp(1, 12)
            : (targetPlan.duration / 30).round().clamp(1, 12));

    PlanTransitionType transitionType;
    if (targetPlan.price > currentPlan.price || (targetMonths > curMonths && targetPlan.price >= currentPlan.price)) {
      transitionType = PlanTransitionType.upgrade;
    } else if (targetPlan.price < currentPlan.price || targetMonths < curMonths) {
      transitionType = PlanTransitionType.downgrade;
    } else {
      transitionType = PlanTransitionType.lateralSwitch;
    }

    // 1. Month-End Aligned according to target plan duration (Primary / Standard)
    final freshStartDate = change;
    final freshEndDate = calculateMonthEndDate(startDate: freshStartDate, durationMonths: targetMonths);
    final freshDays = freshEndDate.difference(freshStartDate).inDays + 1;
    final freshGrossPrice = calculateProratedFeeForRange(
      plan: targetPlan,
      startDate: freshStartDate,
      endDate: freshEndDate,
    );
    final freshNetPayable = (freshGrossPrice - unusedCredit).clamp(0.0, double.infinity);
    final freshSurplusCredit = (unusedCredit - freshGrossPrice).clamp(0.0, double.infinity);

    // 2. Extended Month-End Bundle (Extra Days Option: Remainder of current month + full subsequent cycle)
    final extendedEndDate = calculateMonthEndDate(startDate: freshStartDate, durationMonths: targetMonths, extendExtraMonth: true);
    final extendedDays = extendedEndDate.difference(freshStartDate).inDays + 1;
    final extendedGrossPrice = calculateProratedFeeForRange(
      plan: targetPlan,
      startDate: freshStartDate,
      endDate: extendedEndDate,
    );
    final extendedNetPayable = (extendedGrossPrice - unusedCredit).clamp(0.0, double.infinity);
    final extendedSurplusCredit = (unusedCredit - extendedGrossPrice).clamp(0.0, double.infinity);

    // 3. Scheduled downgrade parameters (takes effect on current end date + 1, ending on target month end)
    final scheduledStartDate = end.add(const Duration(days: 1));
    final scheduledEndDate = calculateMonthEndDate(startDate: scheduledStartDate, durationMonths: targetMonths);
    final scheduledDays = scheduledEndDate.difference(scheduledStartDate).inDays + 1;

    // Target plan calculation for remaining days
    final targetDailyRate = getDailyRate(targetPlan);
    final rawNewFee = remaining * targetDailyRate;
    final newPlanProratedFee = ((rawNewFee / 10).round() * 10.0).clamp(0.0, targetPlan.price);
    final netDifference = newPlanProratedFee - unusedCredit;
    final isUpgrade = transitionType == PlanTransitionType.upgrade;

    final explanation = isUpgrade
        ? 'Upgrade to "${targetPlan.displayName}": Unused credit is ₹${unusedCredit.toStringAsFixed(0)} ($remaining days). New month-end fee is ₹${freshGrossPrice.toStringAsFixed(0)}. Net payable: ₹${freshNetPayable.toStringAsFixed(0)}.'
        : (transitionType == PlanTransitionType.downgrade
            ? 'Downgrade to "${targetPlan.displayName}": Unused credit is ₹${unusedCredit.toStringAsFixed(0)} ($remaining days). Surplus credit of ₹${freshSurplusCredit.toStringAsFixed(0)} protected.'
            : 'Shift Switch to "${targetPlan.displayName}": ₹0 surcharge.');

    return PlanChangeSettlement(
      currentPlan: currentPlan,
      targetPlan: targetPlan,
      transitionType: transitionType,
      changeDate: change,
      currentStartDate: start,
      currentEndDate: end,
      totalCurrentDays: totalDays,
      usedDays: used,
      remainingDays: remaining,
      currentDailyRate: currentDailyRate,
      unusedCredit: unusedCredit,
      freshStartDate: freshStartDate,
      freshEndDate: freshEndDate,
      freshDays: freshDays,
      freshGrossPrice: freshGrossPrice,
      freshNetPayable: freshNetPayable,
      freshSurplusCredit: freshSurplusCredit,
      extendedEndDate: extendedEndDate,
      extendedDays: extendedDays,
      extendedGrossPrice: extendedGrossPrice,
      extendedNetPayable: extendedNetPayable,
      extendedSurplusCredit: extendedSurplusCredit,
      scheduledStartDate: scheduledStartDate,
      scheduledEndDate: scheduledEndDate,
      scheduledDays: scheduledDays,
      newPlanProratedFee: newPlanProratedFee,
      netDifference: netDifference,
      isUpgrade: isUpgrade,
      newEndDate: freshEndDate,
      explanation: explanation,
    );
  }

  static String _monthName(int month) {
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    if (month >= 1 && month <= 12) return months[month];
    return '';
  }
}

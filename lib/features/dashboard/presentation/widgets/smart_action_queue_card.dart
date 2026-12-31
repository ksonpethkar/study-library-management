import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/features/expenses/presentation/providers/expense_providers.dart';
import 'package:study_library/features/plans/presentation/providers/plan_providers.dart';
import 'package:study_library/features/students/presentation/providers/student_providers.dart';
import 'package:study_library/services/student_intelligence_service.dart';

/// Zero-extra-read Admin Dashboard card powered by [StudentIntelligenceService].
/// Uses existing in-memory providers (`studentsStreamProvider`, `plansStreamProvider`,
/// `expensesStreamProvider`) with 0 additional Firestore queries.
class SmartActionQueueCard extends ConsumerWidget {
  const SmartActionQueueCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final students = ref.watch(studentsStreamProvider).value ?? const [];
    if (students.isEmpty) return const SizedBox.shrink();

    final plans = ref.watch(plansStreamProvider).value ?? const [];
    final expenses = ref.watch(expensesStreamProvider).value ?? const [];
    final planPrices = {for (final p in plans) p.id: p.price};

    final summary = StudentIntelligenceService.computeSmartQueueSummary(
      students,
      planPrices: planPrices,
    );
    final forecast = StudentIntelligenceService.computeCashFlowForecast(
      students: students,
      plans: plans,
      expenses: expenses,
    );

    final hasAnyAction = summary.graceEndingToday > 0 ||
        summary.expiringIn3Days > 0 ||
        summary.unpaidFirstActivation > 0 ||
        summary.pendingDues > 0 ||
        summary.expiredWithOldSeat > 0 ||
        summary.unrefundedDeposits > 0;

    if (!hasAnyAction && forecast.expected30DayRenewals <= 0) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    Widget chip(String label, Color color, String route) {
      return InkWell(
        onTap: () => context.push(route),
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: color.withValues(alpha: isDark ? 0.22 : 0.10),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: color.withValues(alpha: 0.4)),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: isDark ? color.withValues(alpha: 0.95) : color,
            ),
          ),
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? theme.colorScheme.surfaceContainerHigh : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.55)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_awesome_rounded, size: 18, color: theme.colorScheme.primary),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Smart Action Queue & 30-Day Forecast',
                  style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold),
                ),
              ),
              if (forecast.hasHighDueAnomaly)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'High Dues',
                    style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: Colors.red),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (summary.graceEndingToday > 0)
                chip('Grace Ends Today (${summary.graceEndingToday})', const Color(0xFFDC2626), Routes.adminStudents),
              if (summary.expiringIn3Days > 0)
                chip('Expiring ≤3d (${summary.expiringIn3Days})', const Color(0xFFD97706), Routes.adminStudents),
              if (summary.unpaidFirstActivation > 0)
                chip('First Fee Pending (${summary.unpaidFirstActivation})', const Color(0xFF0284C7), Routes.adminStudents),
              if (summary.pendingDues > 0)
                chip('Dues ₹${summary.totalPendingDues.toStringAsFixed(0)} (${summary.pendingDues})', const Color(0xFFB45309), '${Routes.adminStudents}?filter=Has+Dues'),
              if (summary.expiredWithOldSeat > 0)
                chip('Rejoin Candidates (${summary.expiredWithOldSeat})', const Color(0xFF7C3AED), Routes.adminStudents),
              if (summary.unrefundedDeposits > 0)
                chip('Deposits Due (${summary.unrefundedDeposits})', const Color(0xFF0F766E), Routes.adminStudents),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(height: 1),
          const SizedBox(height: 8),
          Wrap(
            spacing: 16,
            runSpacing: 4,
            children: [
              Text(
                '30d Expected: ₹${forecast.expected30DayRenewals.toStringAsFixed(0)}',
                style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: Color(0xFF059669)),
              ),
              Text(
                'At Risk: ₹${forecast.atRiskRevenue.toStringAsFixed(0)}',
                style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: Color(0xFFD97706)),
              ),
              Text(
                'Expenses: ₹${forecast.monthlyRecurringExpenses.toStringAsFixed(0)}',
                style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: theme.colorScheme.onSurfaceVariant),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

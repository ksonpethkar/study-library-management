import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/features/expenses/presentation/providers/expense_providers.dart';
import 'package:study_library/l10n/app_localizations.dart';

final revenueDataProvider = FutureProvider<List<_MonthlyRevenue>>((ref) async {
  final ledger = await ref.watch(unifiedFinancialLedgerProvider.future);
  if (ledger.monthlyRevenueByYearMonth.isEmpty) return [];

  const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
  return ledger.monthlyRevenueByYearMonth.entries.map((e) {
    final month = e.key % 100;
    return _MonthlyRevenue(
      label: months[month - 1],
      amount: e.value,
    );
  }).toList();
});

class _MonthlyRevenue {
  final String label;
  final double amount;
  _MonthlyRevenue({required this.label, required this.amount});
}

class RevenueChart extends ConsumerWidget {
  const RevenueChart({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final revenueAsync = ref.watch(revenueDataProvider);
    final netProfitAsync = ref.watch(netProfitProvider);
    final theme = Theme.of(context);

    return revenueAsync.when(
      loading: () => const SizedBox(height: 200, child: Center(child: CircularProgressIndicator())),
      error: (_, _) => const SizedBox.shrink(),
      data: (data) {
        if (data.isEmpty) return const SizedBox.shrink();

        final maxY = data.map((e) => e.amount).fold<double>(0, (a, b) => a > b ? a : b);
        final total = data.map((e) => e.amount).fold<double>(0, (a, b) => a + b);

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(AppLocalizations.of(context)?.revenueShort ?? 'Revenue', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                    Text('₹${_formatAmount(total)}', style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    )),
                  ],
                ),
                Text(AppLocalizations.of(context)?.last6Months ?? 'Last 6 months', style: theme.textTheme.bodySmall),
                const SizedBox(height: 16),
                SizedBox(
                  height: 160,
                  child: BarChart(
                    BarChartData(
                      alignment: BarChartAlignment.spaceAround,
                      maxY: maxY * 1.2,
                      barTouchData: BarTouchData(
                        touchTooltipData: BarTouchTooltipData(
                          getTooltipItem: (group, groupIndex, rod, rodIndex) {
                            return BarTooltipItem(
                              '₹${_formatAmount(rod.toY)}',
                              TextStyle(color: theme.colorScheme.onPrimary, fontWeight: FontWeight.bold),
                            );
                          },
                        ),
                      ),
                      titlesData: FlTitlesData(
                        show: true,
                        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              final idx = value.toInt();
                              if (idx >= 0 && idx < data.length) {
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: Text(data[idx].label, style: const TextStyle(fontSize: 11)),
                                );
                              }
                              return const Text('');
                            },
                          ),
                        ),
                      ),
                      borderData: FlBorderData(show: false),
                      gridData: const FlGridData(show: false),
                      barGroups: data.asMap().entries.map((e) {
                        return BarChartGroupData(
                          x: e.key,
                          barRods: [
                            BarChartRodData(
                              toY: e.value.amount,
                              color: theme.colorScheme.primary,
                              width: 20,
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Divider(height: 1),
                const SizedBox(height: 10),
                netProfitAsync.when(
                  data: (np) => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            np.isProfitable ? Icons.trending_up_rounded : Icons.trending_down_rounded,
                            size: 16,
                            color: np.isProfitable ? Colors.green : Colors.red,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '${AppLocalizations.of(context)?.netProfitLabel ?? 'Net Profit'}: ₹${_formatAmount(np.netProfit)} (${np.profitMargin.toStringAsFixed(1)}%)',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: np.isProfitable ? Colors.green.shade700 : Colors.red.shade700,
                            ),
                          ),
                        ],
                      ),
                      InkWell(
                        onTap: () => context.push(Routes.adminExpenses),
                        child: Text(
                          '${AppLocalizations.of(context)?.expensesLabel ?? 'Expenses'} →',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  loading: () => const SizedBox.shrink(),
                  error: (_, _) => const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static String _formatAmount(double amount) {
    if (amount >= 100000) return '${(amount / 100000).toStringAsFixed(1)}L';
    if (amount >= 1000) return '${(amount / 1000).toStringAsFixed(1)}K';
    return amount.toStringAsFixed(0);
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/utils/external_link_helper.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/core/services/runtime_tenant_resolver.dart';
import 'package:study_library/features/expenses/presentation/providers/expense_providers.dart';

/// Modal bottom sheet displaying the Daily Counter Closing Report (Cash vs. UPI vs. Expenses)
/// with 1-tap Copy & WhatsApp Owner Summary sharing.
class DailyCounterClosingSheet extends ConsumerStatefulWidget {
  const DailyCounterClosingSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const DailyCounterClosingSheet(),
    );
  }

  @override
  ConsumerState<DailyCounterClosingSheet> createState() => _DailyCounterClosingSheetState();
}

class _DailyCounterClosingSheetState extends ConsumerState<DailyCounterClosingSheet> {
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedDate = DateTime(now.year, now.month, now.day);
  }

  String _buildClosingReportText(DailyCounterClosingSummary s, String libName) {
    final fmt = NumberFormat('#,##0', 'en_IN');
    final dateStr = DateFormat('dd MMM yyyy').format(s.date);
    return '🧾 *Daily Counter Closing — $libName*\n'
        '📅 Date: *$dateStr*\n\n'
        '💵 Cash Collected: *₹${fmt.format(s.cashCollected)}*\n'
        '📲 UPI / Digital: *₹${fmt.format(s.upiCollected)}*\n'
        '💳 Other Modes: *₹${fmt.format(s.otherCollected)}*\n'
        '━━━━━━━━━━━━━━━━━━\n'
        '💰 Gross Collected (${s.paymentCount} txns): *₹${fmt.format(s.totalCollected)}*\n'
        '🧾 Expenses (${s.expenseCount}): *-₹${fmt.format(s.totalExpenses)}*\n'
        '🏦 Net Cash in Drawer: *₹${fmt.format(s.netCashInDrawer)}*\n'
        '✅ Net Day Total: *₹${fmt.format(s.netDayTotal)}*';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final lib = ref.watch(currentLibraryProvider).value;
    final libName = (lib?.name.isNotEmpty == true)
        ? lib!.name
        : RuntimeTenantResolver.effectiveAppName;
    final closingAsync = ref.watch(dailyCounterClosingProvider(_selectedDate));
    final fmt = NumberFormat('#,##0', 'en_IN');
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final isToday = _selectedDate == today;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 540),
        child: Container(
          margin: const EdgeInsets.only(top: 48),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20, 16, 20, 20 + MediaQuery.of(context).padding.bottom),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(9),
                        decoration: BoxDecoration(
                          color: const Color(0xFF059669).withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.point_of_sale_rounded, color: Color(0xFF059669), size: 22),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Daily Counter Closing',
                              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                            ),
                            Text(
                              'Cash vs. UPI vs. Expenses reconciliation',
                              style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: isDark ? 0.35 : 0.6),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.chevron_left_rounded),
                          onPressed: () => setState(() => _selectedDate = _selectedDate.subtract(const Duration(days: 1))),
                        ),
                        Text(
                          isToday
                              ? 'Today • ${DateFormat('dd MMM yyyy').format(_selectedDate)}'
                              : DateFormat('EEE, dd MMM yyyy').format(_selectedDate),
                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                        ),
                        IconButton(
                          icon: const Icon(Icons.chevron_right_rounded),
                          onPressed: isToday
                              ? null
                              : () => setState(() => _selectedDate = _selectedDate.add(const Duration(days: 1))),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  closingAsync.when(
                    loading: () => const Padding(
                      padding: EdgeInsets.symmetric(vertical: 32),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    error: (e, _) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: Text('Could not load closing report: $e', style: const TextStyle(color: Colors.red)),
                    ),
                    data: (s) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: _metricBox(
                                  theme: theme,
                                  label: 'Cash Collected',
                                  value: '₹${fmt.format(s.cashCollected)}',
                                  color: const Color(0xFF059669),
                                  icon: Icons.payments_outlined,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _metricBox(
                                  theme: theme,
                                  label: 'UPI / Digital',
                                  value: '₹${fmt.format(s.upiCollected)}',
                                  color: const Color(0xFF0284C7),
                                  icon: Icons.qr_code_2_rounded,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: _metricBox(
                                  theme: theme,
                                  label: 'Other Modes',
                                  value: '₹${fmt.format(s.otherCollected)}',
                                  color: const Color(0xFF7C3AED),
                                  icon: Icons.credit_card_rounded,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _metricBox(
                                  theme: theme,
                                  label: 'Expenses (${s.expenseCount})',
                                  value: '-₹${fmt.format(s.totalExpenses)}',
                                  color: const Color(0xFFDC2626),
                                  icon: Icons.receipt_long_rounded,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFF059669).withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: const Color(0xFF059669).withValues(alpha: 0.3)),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('Gross Collected (${s.paymentCount} txns)', style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600)),
                                    Text('₹${fmt.format(s.totalCollected)}', style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800)),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text('Net Cash in Drawer', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600)),
                                    Text(
                                      '₹${fmt.format(s.netCashInDrawer)}',
                                      style: TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w800,
                                        color: s.netCashInDrawer >= 0 ? const Color(0xFF059669) : Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                                const Divider(height: 16),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text('Net Day Total', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
                                    Text(
                                      '₹${fmt.format(s.netDayTotal)}',
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w900,
                                        color: s.netDayTotal >= 0 ? const Color(0xFF059669) : Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  icon: const Icon(Icons.copy_rounded, size: 17),
                                  label: const Text('Copy Summary'),
                                  onPressed: () {
                                    Clipboard.setData(ClipboardData(text: _buildClosingReportText(s, libName)));
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Daily closing report copied!')),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: FilledButton.icon(
                                  style: FilledButton.styleFrom(backgroundColor: const Color(0xFF25D366)),
                                  icon: const Icon(Icons.share_rounded, size: 17),
                                  label: const Text('WhatsApp'),
                                  onPressed: () {
                                    final text = _buildClosingReportText(s, libName);
                                    final uri = Uri.https('wa.me', '/', {'text': text});
                                    ExternalLinkHelper.openUrl(
                                      context,
                                      uri.toString(),
                                      errorMessage: 'Could not open WhatsApp. Report text can be copied above.',
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _metricBox({
    required ThemeData theme,
    required String label,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 15, color: color),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: theme.colorScheme.onSurfaceVariant),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: color),
          ),
        ],
      ),
    );
  }
}

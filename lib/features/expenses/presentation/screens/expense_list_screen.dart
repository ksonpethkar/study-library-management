import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/features/expenses/presentation/providers/expense_providers.dart';
import 'package:study_library/features/expenses/presentation/screens/add_expense_dialog.dart';
import 'package:study_library/models/expense_model.dart';
import 'package:study_library/models/receipt_model.dart';
import 'package:study_library/services/ca_export_service.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/core/utils/error_formatter.dart';
import 'package:study_library/l10n/app_localizations.dart';

class ExpenseListScreen extends ConsumerStatefulWidget {
  final bool isEmbedded;
  const ExpenseListScreen({super.key, this.isEmbedded = false});

  @override
  ConsumerState<ExpenseListScreen> createState() => _ExpenseListScreenState();
}

class _ExpenseListScreenState extends ConsumerState<ExpenseListScreen> {
  String _searchQuery = '';
  ExpenseCategory? _selectedCategory;
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _confirmDelete(ExpenseModel expense) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(AppLocalizations.of(context)?.deleteExpenseTitle ?? 'Delete Expense?'),
        content: Text('Are you sure you want to delete "${expense.title}" for ₹${expense.amount.toStringAsFixed(0)}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      final libraryId = ref.read(currentLibraryIdProvider);
      if (libraryId != null && libraryId.isNotEmpty) {
        final messenger = ScaffoldMessenger.of(context);
        final deletedMsg = AppLocalizations.of(context)?.expenseDeletedMsg ?? 'Expense deleted';
        HapticFeedback.mediumImpact();
        try {
          await ref.read(expenseRepositoryProvider).deleteExpense(libraryId, expense.id);
          ref.invalidate(expensesStreamProvider);
          ref.invalidate(unifiedFinancialLedgerProvider);
          ref.invalidate(netProfitProvider);
          messenger.showSnackBar(
            SnackBar(
              content: Text(deletedMsg),
              backgroundColor: Colors.green,
              action: SnackBarAction(
                label: 'UNDO',
                textColor: Colors.white,
                onPressed: () async {
                  try {
                    await FirebaseFirestore.instance
                        .collection('libraries')
                        .doc(libraryId)
                        .collection('expenses')
                        .doc(expense.id)
                        .update({'isDeleted': false, 'deletedAt': FieldValue.delete()});
                    ref.invalidate(expensesStreamProvider);
                    ref.invalidate(unifiedFinancialLedgerProvider);
                    ref.invalidate(netProfitProvider);
                  } catch (_) {}
                },
              ),
            ),
          );
        } catch (e) {
          messenger.showSnackBar(
            SnackBar(content: Text(AppErrorFormatter.toUserFriendly(e)), backgroundColor: Colors.red),
          );
        }
      }
    }
  }

  Widget _buildRecurringFacilityTemplates(
    BuildContext context,
    List<ExpenseModel> expenses,
  ) {
    final now = DateTime.now();
    final monthLabel = DateFormat('MMMM yyyy').format(now);
    final templates = <({String label, String title, ExpenseCategory category})>[
      (
        label: 'Monthly Rent',
        title: 'Monthly Rent - $monthLabel',
        category: ExpenseCategory.rent,
      ),
      (
        label: 'Electricity Bill',
        title: 'Electricity Bill - $monthLabel',
        category: ExpenseCategory.electricity,
      ),
      (
        label: 'Broadband / Wi-Fi',
        title: 'Broadband / Wi-Fi - $monthLabel',
        category: ExpenseCategory.wifi,
      ),
      (
        label: 'Housekeeping & Cleaning',
        title: 'Housekeeping & Cleaning - $monthLabel',
        category: ExpenseCategory.cleaning,
      ),
    ];

    bool isLoggedThisMonth(ExpenseCategory cat) => expenses.any(
          (e) =>
              e.category == cat &&
              e.date.year == now.year &&
              e.date.month == now.month,
        );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 2, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recurring Facility Templates ($monthLabel)',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 6),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: templates.map((t) {
                final logged = isLoggedThisMonth(t.category);
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ActionChip(
                    avatar: Icon(
                      logged ? Icons.check_circle_rounded : Icons.repeat_rounded,
                      size: 16,
                      color: logged ? Colors.green.shade700 : null,
                    ),
                    label: Text(
                      logged ? '${t.category.iconEmoji} ${t.label} (Logged)' : '${t.category.iconEmoji} ${t.label}',
                    ),
                    onPressed: () {
                      HapticFeedback.selectionClick();
                      AddExpenseDialog.show(
                        context,
                        initialTitle: t.title,
                        initialCategory: t.category,
                        initialNotes: 'Recurring monthly facility bill ($monthLabel)',
                      );
                    },
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final expensesAsync = ref.watch(expensesStreamProvider);
    final netProfitAsync = ref.watch(netProfitProvider);
    final dateFormat = DateFormat('dd MMM yyyy');

    final scaffold = Scaffold(
      appBar: widget.isEmbedded
          ? null
          : AppBar(
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                tooltip: 'Back',
                onPressed: () => context.canPop() ? context.pop() : context.go(Routes.adminHome),
              ),
              title: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(AppLocalizations.of(context)?.expensesScreenTitle ?? 'Operating Expenses & Net Profit'),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.download_for_offline_rounded),
                  tooltip: 'Export Monthly CA / GST CSV Packet',
                  onPressed: () async {
                    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
                    if (libraryId.isEmpty) return;
                    final expenses = ref.read(expensesStreamProvider).value ?? const <ExpenseModel>[];
                    final now = DateTime.now();
                    final monthStart = DateTime(now.year, now.month, 1);
                    final messenger = ScaffoldMessenger.of(context);
                    try {
                      final snap = await FirebaseFirestore.instance
                          .collection('libraries')
                          .doc(libraryId)
                          .collection('receipts')
                          .where('createdAt', isGreaterThanOrEqualTo: Timestamp.fromDate(monthStart))
                          .get();
                      final receipts = snap.docs.map((doc) {
                        final data = doc.data();
                        if (!data.containsKey('id') || (data['id'] as String?)?.isEmpty == true) {
                          data['id'] = doc.id;
                        }
                        return ReceiptModel.fromJson(data);
                      }).toList();
                      await CaExportService.downloadMonthlyPacket(
                        month: now,
                        receipts: receipts,
                        expenses: expenses,
                      );
                      messenger.showSnackBar(
                        SnackBar(
                          content: Text(
                            'CA/GST packet exported (${DateFormat('MMM yyyy').format(now)})',
                          ),
                        ),
                      );
                    } catch (e) {
                      messenger.showSnackBar(
                        SnackBar(
                          content: Text(
                            AppErrorFormatter.toUserFriendly(e, actionContext: 'expense'),
                          ),
                        ),
                      );
                    }
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.refresh_rounded),
                  tooltip: 'Refresh',
                  onPressed: () {
                    ref.invalidate(expensesStreamProvider);
                    ref.invalidate(unifiedFinancialLedgerProvider);
                    ref.invalidate(netProfitProvider);
                  },
                ),
              ],
            ),
      body: Column(
        children: [
          // ── 0. Monthly Bill Reminder Chip (1st–5th of month, 0 extra reads) ──
          if (DateTime.now().day <= 5)
            Builder(
              builder: (ctx) {
                final now = DateTime.now();
                final currentExpenses = ref.watch(expensesStreamProvider).value ?? const <ExpenseModel>[];
                final loggedCats = currentExpenses
                    .where((e) => !e.isDeleted && e.date.year == now.year && e.date.month == now.month)
                    .map((e) => e.category)
                    .toSet();
                final missingLabels = <String>[
                  if (!loggedCats.contains(ExpenseCategory.rent)) 'Rent',
                  if (!loggedCats.contains(ExpenseCategory.electricity)) 'Electricity',
                  if (!loggedCats.contains(ExpenseCategory.wifi)) 'Wi-Fi',
                ];
                if (missingLabels.isEmpty) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.amber.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.amber.shade700.withValues(alpha: 0.35)),
                    ),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Icon(Icons.calendar_today_rounded, size: 15, color: Colors.amber.shade900),
                        Text(
                          'Monthly Bills Pending (${DateFormat('MMM').format(now)}): ${missingLabels.join(', ')}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: isDark ? Colors.amber.shade200 : Colors.amber.shade900,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          // ── 1. Net Profit Engine Summary Banner ────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: netProfitAsync.when(
              data: (summary) {
                final isProfit = summary.isProfitable;
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isProfit
                          ? (isDark
                              ? [const Color(0xFF064E3B), const Color(0xFF022C22)]
                              : [const Color(0xFFECFDF5), const Color(0xFFD1FAE5)])
                          : (isDark
                              ? [const Color(0xFF7F1D1D), const Color(0xFF450A0A)]
                              : [const Color(0xFFFEF2F2), const Color(0xFFFEE2E2)]),
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: isProfit
                          ? (isDark ? const Color(0xFF059669) : const Color(0xFF10B981))
                          : (isDark ? const Color(0xFFDC2626) : const Color(0xFFEF4444)),
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                isProfit ? Icons.trending_up_rounded : Icons.trending_down_rounded,
                                color: isProfit ? const Color(0xFF059669) : const Color(0xFFDC2626),
                                size: 22,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                AppLocalizations.of(context)?.netProfitEngineLabel ?? 'NET PROFIT ENGINE',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1.2,
                                  color: isProfit
                                      ? (isDark ? const Color(0xFFA7F3D0) : const Color(0xFF065F46))
                                      : (isDark ? const Color(0xFFFECACA) : const Color(0xFF991B1B)),
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: isProfit
                                  ? (isDark ? const Color(0xFF065F46) : const Color(0xFFA7F3D0))
                                  : (isDark ? const Color(0xFF991B1B) : const Color(0xFFFECACA)),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '${summary.profitMargin.toStringAsFixed(1)}% Margin',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: isProfit
                                    ? (isDark ? Colors.white : const Color(0xFF064E3B))
                                    : (isDark ? Colors.white : const Color(0xFF7F1D1D)),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '₹${summary.netProfit.toStringAsFixed(0)}',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          color: isProfit
                              ? (isDark ? const Color(0xFF6EE7B7) : const Color(0xFF047857))
                              : (isDark ? const Color(0xFFFCA5A5) : const Color(0xFFB91C1C)),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Divider(height: 1),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(AppLocalizations.of(context)?.totalCreditedLabel ?? 'Total Credited (CR)', style: theme.textTheme.labelSmall),
                                Text(
                                  '+₹${summary.grossRevenue.toStringAsFixed(0)}',
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.green),
                                ),
                              ],
                            ),
                          ),
                          Container(width: 1, height: 28, color: theme.colorScheme.outlineVariant),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Total Debited (DR)', style: theme.textTheme.labelSmall),
                                  Text(
                                    '-₹${summary.totalExpenses.toStringAsFixed(0)}',
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.red),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(width: 1, height: 28, color: theme.colorScheme.outlineVariant),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Entries', style: theme.textTheme.labelSmall),
                                  Text(
                                    '${summary.expenseCount}',
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
              loading: () => const SizedBox(
                height: 120,
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (err, _) => Padding(
                padding: const EdgeInsets.all(12.0),
                child: Center(
                  child: Text(
                    AppErrorFormatter.toUserFriendly(err, actionContext: 'expense'),
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ),
              ),
            ),
          ),

          // ── 1b. Recurring Facility Expense Templates ───────────────────────
          _buildRecurringFacilityTemplates(
            context,
            expensesAsync.value ?? const [],
          ),

          // ── 2. Search & Category Filter Chips ──────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search expenses by title or vendor...',
                prefixIcon: const Icon(Icons.search, size: 20),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 18),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
              onChanged: (v) => setState(() => _searchQuery = v.trim().toLowerCase()),
            ),
          ),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              children: [
                ChoiceChip(
                  label: const Text('All'),
                  selected: _selectedCategory == null,
                  onSelected: (_) => setState(() => _selectedCategory = null),
                ),
                ...ExpenseCategory.values.map((cat) {
                  final isSelected = _selectedCategory == cat;
                  return Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: ChoiceChip(
                      avatar: Text(cat.iconEmoji),
                      label: Text(cat.displayName),
                      selected: isSelected,
                      onSelected: (_) => setState(() => _selectedCategory = isSelected ? null : cat),
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 4),

          // ── 3. Expense List ────────────────────────────────────────────────
          Expanded(
            child: expensesAsync.when(
              data: (expenses) {
                var filtered = expenses;
                if (_selectedCategory != null) {
                  filtered = filtered.where((e) => e.category == _selectedCategory).toList();
                }
                if (_searchQuery.isNotEmpty) {
                  filtered = filtered.where((e) {
                    return e.title.toLowerCase().contains(_searchQuery) ||
                        e.paidTo.toLowerCase().contains(_searchQuery) ||
                        (e.notes?.toLowerCase().contains(_searchQuery) ?? false);
                  }).toList();
                }

                if (filtered.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.receipt_long_outlined, size: 64, color: theme.colorScheme.outline),
                        const SizedBox(height: 12),
                        Text(
                          expenses.isEmpty ? 'No expenses recorded yet' : 'No matching expenses',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          expenses.isEmpty
                              ? 'Tap "+ Add Expense" below to start tracking your operational overheads'
                              : 'Try resetting your search query or category filters',
                          style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    HapticFeedback.selectionClick();
                    ref.invalidate(expensesStreamProvider);
                    ref.invalidate(unifiedFinancialLedgerProvider);
                    ref.invalidate(netProfitProvider);
                  },
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    scrollCacheExtent: const ScrollCacheExtent.pixels(600),
                    padding: EdgeInsets.fromLTRB(16, 8, 16, 96 + MediaQuery.of(context).padding.bottom),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final item = filtered[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.red.withValues(alpha: 0.1),
                            child: Text(item.category.iconEmoji, style: const TextStyle(fontSize: 18)),
                          ),
                          title: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item.title,
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.red.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
                                ),
                                child: const Text(
                                  'DR',
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '-₹${item.amount.toStringAsFixed(0)}',
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 2),
                            Text(
                              [
                                item.category.displayName,
                                if (item.paidTo.isNotEmpty) 'Paid to: ${item.paidTo}',
                                item.paymentMethod,
                              ].join(' • '),
                              style: theme.textTheme.bodySmall,
                            ),
                            const SizedBox(height: 1),
                            Text(
                              dateFormat.format(item.date),
                              style: TextStyle(fontSize: 11, color: theme.colorScheme.outline),
                            ),
                          ],
                        ),
                          trailing: PopupMenuButton<String>(
                            icon: const Icon(Icons.more_vert_rounded),
                            onSelected: (val) {
                              if (val == 'edit') {
                                AddExpenseDialog.show(context, expense: item);
                              } else if (val == 'delete') {
                                _confirmDelete(item);
                              }
                            },
                            itemBuilder: (_) => [
                              const PopupMenuItem(
                                value: 'edit',
                                child: Row(
                                  children: [
                                    Icon(Icons.edit_outlined, size: 18),
                                    SizedBox(width: 8),
                                    Text('Edit'),
                                  ],
                                ),
                              ),
                              const PopupMenuItem(
                                value: 'delete',
                                child: Row(
                                  children: [
                                    Icon(Icons.delete_outline, size: 18, color: Colors.red),
                                    SizedBox(width: 8),
                                    Text('Delete', style: TextStyle(color: Colors.red)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Text(
                    AppErrorFormatter.toUserFriendly(err, actionContext: 'expense'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Record Expense'),
        onPressed: () => AddExpenseDialog.show(context),
      ),
    );

    if (widget.isEmbedded) return scaffold;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (context.canPop()) {
          context.pop();
        } else {
          context.go(Routes.adminHome);
        }
      },
      child: scaffold,
    );
  }
}

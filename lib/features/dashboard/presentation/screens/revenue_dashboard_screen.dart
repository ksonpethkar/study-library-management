import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/features/expenses/presentation/providers/expense_providers.dart';
import 'package:study_library/features/staff/presentation/providers/staff_providers.dart';
import 'package:study_library/models/receipt_model.dart';
import 'package:study_library/models/expense_model.dart';
import 'package:study_library/core/widgets/cozy_segmented_tabs.dart';
import 'package:study_library/l10n/app_localizations.dart';

class RevenueDashboardScreen extends ConsumerStatefulWidget {
  final bool isEmbedded;
  const RevenueDashboardScreen({super.key, this.isEmbedded = false});
  @override
  ConsumerState<RevenueDashboardScreen> createState() => _RevenueDashboardScreenState();
}

class _RevenueDashboardScreenState extends ConsumerState<RevenueDashboardScreen> {
  String _range = 'month'; // week / month / year / all
  bool _isLoading = true;
  double _totalRevenue = 0;
  double _rangeRevenue = 0;
  double _rangeExpenses = 0;
  double _netProfit = 0;
  double _operatingMargin = 0;
  int _activeStudents = 0;
  Map<String, double> _byPlan = {};
  Map<String, double> _byMethod = {};
  List<ReceiptModel> _recentReceipts = [];
  int _totalReceiptsCount = 0;
  final Map<String, String> _studentNames = {};
  final Map<String, String> _planNames = {};
  StreamSubscription? _receiptsSub;
  StreamSubscription? _paymentsSub;
  StreamSubscription? _expensesSub;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void dispose() {
    _receiptsSub?.cancel();
    _paymentsSub?.cancel();
    _expensesSub?.cancel();
    super.dispose();
  }

  Future<void> _loadData({bool silent = false}) async {
    if (!silent) setState(() => _isLoading = true);
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    if (libraryId.isEmpty) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }
    try {
      // Determine date range filter
      final now = DateTime.now();
      DateTime? since;
      if (_range == 'week') {
        since = now.subtract(const Duration(days: 7));
      } else if (_range == 'month') {
        since = DateTime(now.year, now.month, 1);
      } else if (_range == 'year') {
        since = DateTime(now.year, 1, 1);
      }

      final db = FirebaseFirestore.instance;
      final libRef = db.collection('libraries').doc(libraryId);

      final receiptsQuery = since != null
          ? libRef
              .collection('receipts')
              .where('createdAt', isGreaterThanOrEqualTo: since.toIso8601String())
              .orderBy('createdAt', descending: true)
          : libRef.collection('receipts').orderBy('createdAt', descending: true);

      // Run all Firestore reads in parallel instead of 6 sequential roundtrips.
      // Cache plan & student lookup maps across range-chip toggles.
      final futures = await Future.wait<dynamic>([
        _planNames.isEmpty
            ? libRef.collection('plans').get().then<QuerySnapshot<Map<String, dynamic>>?>((s) => s).catchError((_) => null)
            : Future<QuerySnapshot<Map<String, dynamic>>?>.value(null),
        _studentNames.isEmpty
            ? libRef.collection('students').get().then<QuerySnapshot<Map<String, dynamic>>?>((s) => s).catchError((_) => null)
            : Future<QuerySnapshot<Map<String, dynamic>>?>.value(null),
        receiptsQuery
            .get()
            .then<QuerySnapshot<Map<String, dynamic>>?>((s) => s)
            .catchError((_) => null),
        libRef
            .collection('payments')
            .get()
            .then<QuerySnapshot<Map<String, dynamic>>?>((s) => s)
            .catchError((_) => null),
        libRef
            .collection('students')
            .where('membershipStatus', isEqualTo: 'active')
            .count()
            .get()
            .then<AggregateQuerySnapshot?>((s) => s)
            .catchError((_) => null),
        ref
            .read(expenseRepositoryProvider)
            .getExpenses(libraryId, startDate: since)
            .catchError((_) => <ExpenseModel>[]),
        since != null
            ? ref.read(unifiedFinancialLedgerProvider.future).catchError((_) => const UnifiedFinancialLedger())
            : Future<UnifiedFinancialLedger?>.value(null),
      ]);

      final plansSnap = futures[0] as QuerySnapshot<Map<String, dynamic>>?;
      if (plansSnap != null) {
        for (final doc in plansSnap.docs) {
          final pName = doc.data()['name'] as String? ?? '';
          if (pName.isNotEmpty) _planNames[doc.id] = pName;
        }
      }

      final studentsSnap = futures[1] as QuerySnapshot<Map<String, dynamic>>?;
      if (studentsSnap != null) {
        for (final doc in studentsSnap.docs) {
          final sName = doc.data()['name'] as String? ?? '';
          if (sName.isNotEmpty) _studentNames[doc.id] = sName;
        }
      }

      final allSnap = futures[2] as QuerySnapshot<Map<String, dynamic>>?;
      final paySnap = futures[3] as QuerySnapshot<Map<String, dynamic>>?;
      final stuSnap = futures[4] as AggregateQuerySnapshot?;
      final filteredExpenses = futures[5] as List;
      final cachedLedger = futures[6] as UnifiedFinancialLedger?;

      double total = cachedLedger != null && cachedLedger.grossRevenue > 0 ? cachedLedger.grossRevenue : 0;
      double rangeTotal = 0;
      final byPlan = <String, double>{};
      final byMethod = <String, double>{};
      final receipts = <ReceiptModel>[];

      if (allSnap != null) {
        for (final doc in allSnap.docs) {
          final data = {...doc.data(), 'id': doc.id};
          ReceiptModel receipt;
          try { receipt = ReceiptModel.fromJson(data); } catch (_) { continue; }

          // Skip deleted or voided receipts from all calculations
          if (receipt.deletedAt != null || receipt.status == ReceiptStatus.voided) continue;

          final amt = receipt.amount;
          if (cachedLedger == null || cachedLedger.grossRevenue <= 0) total += amt;

          final genAt = receipt.createdAt;
          if (since == null || (genAt != null && genAt.isAfter(since))) {
            rangeTotal += amt;
            final resolvedPlan = _planNames[receipt.planId] ?? (receipt.planId.isNotEmpty ? receipt.planId : 'General Membership');
            byPlan[resolvedPlan] = (byPlan[resolvedPlan] ?? 0) + amt;
            final method = receipt.paymentMethod.isNotEmpty ? receipt.paymentMethod : 'Cash';
            byMethod[method] = (byMethod[method] ?? 0) + amt;
          }
          receipts.add(receipt);
        }
      }

      final seenReceiptIds = <String>{};
      final seenReceiptNumbers = <String>{};
      for (final r in receipts) {
        if (r.id.isNotEmpty) seenReceiptIds.add(r.id);
        if (r.receiptNumber.isNotEmpty) seenReceiptNumbers.add(r.receiptNumber);
      }

      // Reconcile unreceipted payments so numbers match RevenueChart & netProfitProvider
      if (paySnap != null) {
        for (final doc in paySnap.docs) {
          final pData = doc.data();
          final status = (pData['status'] ?? '').toString().toLowerCase();
          if (status == 'voided' || status == 'cancelled' || status == 'refunded' || pData['isDeleted'] == true) {
            continue;
          }
          final rId = pData['receiptId'] as String?;
          final rNum = pData['receiptNumber'] as String?;
          if ((rId != null && seenReceiptIds.contains(rId)) ||
              (rNum != null && seenReceiptNumbers.contains(rNum)) ||
              seenReceiptIds.contains(doc.id)) {
            continue; // Already counted via receipt
          }

          final amt = (pData['amount'] as num?)?.toDouble() ?? 0.0;
          if (cachedLedger == null || cachedLedger.grossRevenue <= 0) total += amt;

          final dateRaw = pData['date'] ?? pData['createdAt'];
          DateTime? payDate;
          if (dateRaw is String) payDate = DateTime.tryParse(dateRaw);
          if (dateRaw is int) payDate = DateTime.fromMillisecondsSinceEpoch(dateRaw);
          if (dateRaw is Timestamp) payDate = dateRaw.toDate();
          if (dateRaw != null && dateRaw.runtimeType.toString() == 'Timestamp') {
            try { payDate = (dateRaw as dynamic).toDate(); } catch (_) {}
          }

          if (since == null || (payDate != null && payDate.isAfter(since))) {
            rangeTotal += amt;
            final planId = pData['planId'] as String? ?? '';
            final resolvedPlan = _planNames[planId] ?? (planId.isNotEmpty ? planId : 'General Membership');
            byPlan[resolvedPlan] = (byPlan[resolvedPlan] ?? 0) + amt;
            final method = (pData['method'] as String?)?.isNotEmpty == true ? pData['method'] as String : 'Cash';
            byMethod[method] = (byMethod[method] ?? 0) + amt;
          }

          // Create synthetic receipt so it appears in the transactions table
          receipts.add(ReceiptModel(
            id: doc.id,
            libraryId: libraryId,
            receiptNumber: rNum ?? 'PAY-${doc.id.substring(0, doc.id.length > 6 ? 6 : doc.id.length)}',
            studentId: pData['studentId'] as String? ?? '',
            planId: pData['planId'] as String? ?? '',
            amount: amt,
            paymentMethod: (pData['method'] as String?) ?? 'Cash',
            validFrom: payDate ?? DateTime.now(),
            validTo: payDate ?? DateTime.now(),
            createdAt: payDate ?? DateTime.now(),
            status: ReceiptStatus.active,
            customFields: const {},
          ));
        }
        receipts.sort((a, b) => (b.createdAt ?? DateTime(2000)).compareTo(a.createdAt ?? DateTime(2000)));
      }

      // Operating Expenses & Net Profit Calculation
      double rangeExpenses = 0.0;
      for (final ex in filteredExpenses) {
        rangeExpenses += (ex.amount as num).toDouble();
      }

      final netProfit = rangeTotal - rangeExpenses;
      final margin = rangeTotal > 0 ? (netProfit / rangeTotal) * 100 : 0.0;

      if (mounted) {
        setState(() {
          _totalRevenue = total;
          _rangeRevenue = rangeTotal;
          _rangeExpenses = rangeExpenses;
          _netProfit = netProfit;
          _operatingMargin = margin;
          _activeStudents = stuSnap?.count ?? 0;
          _totalReceiptsCount = receipts.length;
          _byPlan = byPlan;
          _byMethod = byMethod;
          _recentReceipts = receipts.take(10).toList();
          _isLoading = false;
        });

        _startLiveSubscriptions(libraryId);
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String? _subscribedLibraryId;

  void _startLiveSubscriptions(String libraryId) {
    if (_subscribedLibraryId == libraryId && _receiptsSub != null) return;
    _receiptsSub?.cancel();
    _paymentsSub?.cancel();
    _expensesSub?.cancel();
    _subscribedLibraryId = libraryId;

    _receiptsSub = FirebaseFirestore.instance
        .collection('libraries')
        .doc(libraryId)
        .collection('receipts')
        .snapshots()
        .listen((_) {
      if (mounted) _loadData(silent: true);
    }, onError: (_) {});

    _paymentsSub = FirebaseFirestore.instance
        .collection('libraries')
        .doc(libraryId)
        .collection('payments')
        .snapshots()
        .listen((_) {
      if (mounted) _loadData(silent: true);
    }, onError: (_) {});

    _expensesSub = FirebaseFirestore.instance
        .collection('libraries')
        .doc(libraryId)
        .collection('expenses')
        .snapshots()
        .listen((_) {
      if (mounted) _loadData(silent: true);
    }, onError: (_) {});
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<String?>(currentLibraryIdProvider, (prev, next) {
      if (next != null && next.isNotEmpty && next != prev) {
        _planNames.clear();
        _studentNames.clear();
        _startLiveSubscriptions(next);
        _loadData();
      }
    });
    final theme = Theme.of(context);
    final fmt = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);
    
    final canView = ref.watch(canViewRevenueProvider);
    if (!canView) {
      const restrictedBody = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.lock_rounded, size: 56, color: Colors.grey),
            SizedBox(height: 16),
            Text('Access Restricted', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('You do not have permission to view revenue data.',
                textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
      if (widget.isEmbedded) return restrictedBody;
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            tooltip: 'Back',
            onPressed: () => context.canPop() ? context.pop() : context.go(Routes.adminHome),
          ),
          title: Text(AppLocalizations.of(context)?.revenueDashboardTitle ?? 'Revenue Dashboard'),
        ),
        body: restrictedBody,
      );
    }

    final bodyContent = _isLoading
        ? const Center(child: CircularProgressIndicator())
        : RefreshIndicator(
            onRefresh: _loadData,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Date Range Filter (Sliding Pill Tabs)
                    CozySegmentedTabs<String>(
                      selectedValue: _range,
                      items: const [
                        CozySegmentItem(value: 'week', label: 'Week'),
                        CozySegmentItem(value: 'month', label: 'Month'),
                        CozySegmentItem(value: 'year', label: 'Year'),
                        CozySegmentItem(value: 'all', label: 'All Time'),
                      ],
                      onChanged: (val) {
                        setState(() => _range = val);
                        _loadData();
                      },
                    ),
                    const SizedBox(height: 16),
                    
                    // Net Profit Engine Banner
                    InkWell(
                      onTap: () => context.push(Routes.adminExpenses),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: _netProfit >= 0
                                ? [const Color(0xFFECFDF5), const Color(0xFFD1FAE5)]
                                : [const Color(0xFFFEF2F2), const Color(0xFFFEE2E2)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: _netProfit >= 0 ? const Color(0xFF10B981) : const Color(0xFFEF4444),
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
                                      _netProfit >= 0 ? Icons.trending_up_rounded : Icons.trending_down_rounded,
                                      color: _netProfit >= 0 ? const Color(0xFF059669) : const Color(0xFFDC2626),
                                      size: 20,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      'NET PROFIT ENGINE (${_rangeLabel().toUpperCase()})',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 1.1,
                                        color: _netProfit >= 0 ? const Color(0xFF065F46) : const Color(0xFF991B1B),
                                      ),
                                    ),
                                  ],
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: _netProfit >= 0 ? const Color(0xFFA7F3D0) : const Color(0xFFFECACA),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    '${_operatingMargin.toStringAsFixed(1)}% Margin',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: _netProfit >= 0 ? const Color(0xFF064E3B) : const Color(0xFF7F1D1D),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              fmt.format(_netProfit),
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w900,
                                color: _netProfit >= 0 ? const Color(0xFF047857) : const Color(0xFFB91C1C),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Text(
                                  'Gross: ${fmt.format(_rangeRevenue)}  •  Expenses: -${fmt.format(_rangeExpenses)}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: _netProfit >= 0 ? const Color(0xFF065F46) : const Color(0xFF991B1B),
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  'Manage Overheads →',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: _netProfit >= 0 ? const Color(0xFF059669) : const Color(0xFFDC2626),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Summary Cards
                    Row(
                      children: [
                        _SummaryCard(title: 'Total Revenue', value: fmt.format(_totalRevenue), icon: Icons.account_balance_wallet_rounded, color: Colors.green),
                        const SizedBox(width: 8),
                        _SummaryCard(title: _rangeLabel(), value: fmt.format(_rangeRevenue), icon: Icons.trending_up_rounded, color: Colors.blue),
                        const SizedBox(width: 8),
                        _SummaryCard(title: 'Active Students', value: '$_activeStudents', icon: Icons.people_rounded, color: Colors.orange),
                      ],
                    ),
                    if (_totalReceiptsCount >= 500) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.blue.shade200),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.info_outline, color: Colors.blue, size: 20),
                            const SizedBox(width: 8),
                            Expanded(child: Text('Showing all $_totalReceiptsCount payments. For very large datasets, use Data Export.', style: TextStyle(color: Colors.blue.shade900, fontSize: 13))),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),
                    
                    // Revenue by Plan
                    if (_byPlan.isNotEmpty) ...[
                      Text('Revenue by Plan', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      ..._buildBarChart(_byPlan, fmt, theme),
                      const SizedBox(height: 24),
                    ],
                    
                    // Payment Methods
                    if (_byMethod.isNotEmpty) ...[
                      Text('Payment Methods', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _byMethod.entries.map((e) => Chip(
                          avatar: const Icon(Icons.payment, size: 16),
                          label: Text('${e.key}: ${fmt.format(e.value)}'),
                        )).toList(),
                      ),
                      const SizedBox(height: 24),
                    ],
                    
                    // Recent Transactions
                    Text('Recent Transactions', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    if (_recentReceipts.isEmpty)
                      const Center(child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text('No transactions yet', style: TextStyle(color: Colors.grey)),
                      ))
                    else
                      ...(_recentReceipts.map((r) {
                        final studentName = _studentNames[r.studentId] ?? (r.studentId.isNotEmpty ? r.studentId : 'Student');
                        final planName = _planNames[r.planId] ?? (r.planId.isNotEmpty ? r.planId : 'General Membership');
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.green.shade50,
                              child: const Icon(Icons.receipt_rounded, color: Colors.green, size: 20),
                            ),
                            title: Text(studentName, style: const TextStyle(fontWeight: FontWeight.w600)),
                            subtitle: Text('$planName • ${r.paymentMethod}\n${r.createdAt != null ? DateFormat('dd MMM yyyy, hh:mm a').format(r.createdAt!) : ''}'),
                            trailing: Text(fmt.format(r.amount), style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green.shade700, fontSize: 15)),
                            isThreeLine: true,
                          ),
                        );
                      })),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            );

    if (widget.isEmbedded) return bodyContent;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (context.canPop()) {
          context.pop();
        } else {
          context.go(Routes.adminHome);
        }
      },
      child: Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back',
          onPressed: () => context.canPop() ? context.pop() : context.go(Routes.adminHome),
        ),
        title: Text(AppLocalizations.of(context)?.revenueNetProfitTitle ?? 'Revenue & Net Profit'),
        actions: [
          IconButton(
            icon: const Icon(Icons.receipt_long_rounded),
            tooltip: 'Operating Expenses',
            onPressed: () => context.push(Routes.adminExpenses),
          ),
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
            onPressed: _loadData,
          ),
        ],
      ),
      body: bodyContent,
    ),
    );
  }

  String _rangeLabel() {
    switch (_range) {
      case 'week': return 'This Week';
      case 'month': return 'This Month';
      case 'year': return 'This Year';
      default: return 'All Time';
    }
  }

  List<Widget> _buildBarChart(Map<String, double> data, NumberFormat fmt, ThemeData theme) {
    if (data.isEmpty) return [];
    final max = data.values.reduce((a, b) => a > b ? a : b);
    return data.entries.map((e) {
      final pct = max > 0 ? e.value / max : 0.0;
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(child: Text(e.key, style: const TextStyle(fontSize: 13), overflow: TextOverflow.ellipsis)),
                Text(fmt.format(e.value), style: TextStyle(fontWeight: FontWeight.bold, color: theme.colorScheme.primary)),
              ],
            ),
            const SizedBox(height: 4),
            LayoutBuilder(builder: (ctx, constraints) {
              return Container(
                height: 10,
                width: constraints.maxWidth,
                decoration: BoxDecoration(
                  color: Theme.of(ctx).brightness == Brightness.dark
                      ? Colors.white.withValues(alpha: 0.12)
                      : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FractionallySizedBox(
                    widthFactor: pct,
                    child: Container(
                      decoration: BoxDecoration(color: theme.colorScheme.primary, borderRadius: BorderRadius.circular(5)),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      );
    }).toList();
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  const _SummaryCard({required this.title, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(height: 6),
              Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: color)),
              const SizedBox(height: 2),
              Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}

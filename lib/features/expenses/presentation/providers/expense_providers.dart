import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/features/staff/presentation/providers/staff_providers.dart';
import 'package:study_library/features/expenses/data/repositories/expense_repository.dart';
import 'package:study_library/models/expense_model.dart';

final expenseRepositoryProvider = Provider<ExpenseRepository>((ref) {
  return ExpenseRepository();
});

final expensesStreamProvider = StreamProvider<List<ExpenseModel>>((ref) {
  final libraryId = ref.watch(currentLibraryIdProvider);
  if (libraryId == null || libraryId.isEmpty) return Stream.value(<ExpenseModel>[]).asBroadcastStream();
  if (!ref.watch(canViewRevenueProvider)) return Stream.value(<ExpenseModel>[]).asBroadcastStream();
  return ref.watch(expenseRepositoryProvider).streamExpenses(libraryId);
});

class NetProfitSummary {
  final double grossRevenue;
  final double totalExpenses;
  final double netProfit;
  final double profitMargin;
  final Map<ExpenseCategory, double> expensesByCategory;
  final int expenseCount;

  const NetProfitSummary({
    required this.grossRevenue,
    required this.totalExpenses,
    required this.netProfit,
    required this.profitMargin,
    required this.expensesByCategory,
    required this.expenseCount,
  });

  bool get isProfitable => netProfit >= 0;
}

class UnifiedFinancialLedger {
  final double grossRevenue;
  final double totalExpenses;
  final double netProfit;
  final double profitMargin;
  final Map<ExpenseCategory, double> expensesByCategory;
  final int expenseCount;
  final Map<int, double> monthlyRevenueByYearMonth;

  const UnifiedFinancialLedger({
    this.grossRevenue = 0.0,
    this.totalExpenses = 0.0,
    this.netProfit = 0.0,
    this.profitMargin = 0.0,
    this.expensesByCategory = const {},
    this.expenseCount = 0,
    this.monthlyRevenueByYearMonth = const {},
  });

  NetProfitSummary toNetProfitSummary() => NetProfitSummary(
        grossRevenue: grossRevenue,
        totalExpenses: totalExpenses,
        netProfit: netProfit,
        profitMargin: profitMargin,
        expensesByCategory: expensesByCategory,
        expenseCount: expenseCount,
      );
}

DateTime? _parseFinancialDate(dynamic dateRaw) {
  if (dateRaw is String) return DateTime.tryParse(dateRaw);
  if (dateRaw is int) return DateTime.fromMillisecondsSinceEpoch(dateRaw);
  if (dateRaw is Timestamp) return dateRaw.toDate();
  if (dateRaw != null && dateRaw.runtimeType.toString() == 'Timestamp') {
    try {
      return (dateRaw as dynamic).toDate() as DateTime?;
    } catch (_) {}
  }
  return null;
}

/// Fetches `payments`, `receipts`, and `expenses` ONCE in parallel and
/// reconciles both Net Profit and 6-month Revenue buckets in a single pass.
final unifiedFinancialLedgerProvider = FutureProvider<UnifiedFinancialLedger>((ref) async {
  final libraryId = ref.watch(currentLibraryIdProvider);
  if (libraryId == null || libraryId.isEmpty) {
    return const UnifiedFinancialLedger();
  }

  final now = DateTime.now();
  final monthData = <int, double>{};
  for (int i = 5; i >= 0; i--) {
    final month = DateTime(now.year, now.month - i, 1);
    monthData[month.year * 100 + month.month] = 0.0;
  }

  final db = FirebaseFirestore.instance;
  final libDoc = db.collection('libraries').doc(libraryId);
  final expenseRepo = ref.watch(expenseRepositoryProvider);

  final results = await Future.wait<dynamic>([
    libDoc.collection('payments').limit(1000).get().then<QuerySnapshot<Map<String, dynamic>>?>((s) => s).catchError((_) => null),
    libDoc.collection('receipts').limit(1000).get().then<QuerySnapshot<Map<String, dynamic>>?>((s) => s).catchError((_) => null),
    expenseRepo.getExpenses(libraryId).catchError((_) => <ExpenseModel>[]),
  ]);

  final paymentsSnap = results[0] as QuerySnapshot<Map<String, dynamic>>?;
  final receiptsSnap = results[1] as QuerySnapshot<Map<String, dynamic>>?;
  final expenses = results[2] as List<ExpenseModel>;

  double grossRevenue = 0.0;
  final seenReceiptIds = <String>{};
  final seenReceiptNumbers = <String>{};

  // 1. Reconcile Payments once for both lifetime revenue and 6-month trend
  if (paymentsSnap != null) {
    for (final doc in paymentsSnap.docs) {
      final d = doc.data();
      final status = (d['status'] ?? '').toString().toLowerCase();
      if (status == 'voided' || status == 'cancelled' || status == 'refunded' || d['isDeleted'] == true) {
        continue;
      }
      final amount = (d['amount'] as num?)?.toDouble() ?? 0.0;
      grossRevenue += amount;

      final rId = d['receiptId'] as String?;
      if (rId != null && rId.isNotEmpty) seenReceiptIds.add(rId);
      final rNum = d['receiptNumber'] as String?;
      if (rNum != null && rNum.isNotEmpty) seenReceiptNumbers.add(rNum);

      final date = _parseFinancialDate(d['date'] ?? d['createdAt']);
      if (date != null) {
        final key = date.year * 100 + date.month;
        if (monthData.containsKey(key)) {
          monthData[key] = monthData[key]! + amount;
        }
      }
    }
  }

  // 2. Include any orphan/legacy Receipts not already linked to a Payment
  if (receiptsSnap != null) {
    for (final doc in receiptsSnap.docs) {
      final d = doc.data();
      final status = (d['status'] ?? '').toString().toLowerCase();
      if (status == 'voided' || d['deletedAt'] != null || d['isDeleted'] == true) {
        continue;
      }
      final rNum = d['receiptNumber'] as String?;
      if (seenReceiptIds.contains(doc.id) || (rNum != null && seenReceiptNumbers.contains(rNum))) {
        continue;
      }

      final amount = (d['amount'] as num?)?.toDouble() ?? 0.0;
      grossRevenue += amount;

      final date = _parseFinancialDate(d['createdAt'] ?? d['date']);
      if (date != null) {
        final key = date.year * 100 + date.month;
        if (monthData.containsKey(key)) {
          monthData[key] = monthData[key]! + amount;
        }
      }
    }
  }

  // 3. Tally Expenses
  double totalExpenses = 0.0;
  final byCategory = <ExpenseCategory, double>{};
  int expenseCount = 0;

  for (final e in expenses) {
    if (e.isDeleted) continue;
    expenseCount++;
    totalExpenses += e.amount;
    byCategory[e.category] = (byCategory[e.category] ?? 0.0) + e.amount;
  }

  final netProfit = grossRevenue - totalExpenses;
  final profitMargin = grossRevenue > 0 ? (netProfit / grossRevenue) * 100 : 0.0;

  return UnifiedFinancialLedger(
    grossRevenue: grossRevenue,
    totalExpenses: totalExpenses,
    netProfit: netProfit,
    profitMargin: profitMargin,
    expensesByCategory: byCategory,
    expenseCount: expenseCount,
    monthlyRevenueByYearMonth: monthData,
  );
});

final netProfitProvider = FutureProvider<NetProfitSummary>((ref) async {
  final ledger = await ref.watch(unifiedFinancialLedgerProvider.future);
  return ledger.toNetProfitSummary();
});

class DailyCounterClosingSummary {
  final DateTime date;
  final double cashCollected;
  final double upiCollected;
  final double otherCollected;
  final double totalCollected;
  final double totalExpenses;
  final int paymentCount;
  final int expenseCount;

  const DailyCounterClosingSummary({
    required this.date,
    this.cashCollected = 0,
    this.upiCollected = 0,
    this.otherCollected = 0,
    this.totalCollected = 0,
    this.totalExpenses = 0,
    this.paymentCount = 0,
    this.expenseCount = 0,
  });

  double get netCashInDrawer => cashCollected - totalExpenses;
  double get netDayTotal => totalCollected - totalExpenses;
}

/// Computes Cash vs. UPI vs. Expenses for a specific calendar day (`yyyy-mm-dd`).
final dailyCounterClosingProvider =
    FutureProvider.family<DailyCounterClosingSummary, DateTime>((ref, day) async {
  final libraryId = ref.watch(currentLibraryIdProvider) ?? '';
  final targetDay = DateTime(day.year, day.month, day.day);
  if (libraryId.isEmpty) return DailyCounterClosingSummary(date: targetDay);

  final start = targetDay;
  final end = targetDay.add(const Duration(days: 1));
  final libRef = FirebaseFirestore.instance.collection('libraries').doc(libraryId);

  final snaps = await Future.wait([
    libRef.collection('payments').limit(1000).get(),
    libRef.collection('expenses').limit(1000).get(),
  ]);

  double cash = 0;
  double upi = 0;
  double other = 0;
  int pCount = 0;

  for (final doc in snaps[0].docs) {
    final d = doc.data();
    final status = (d['status'] as String? ?? 'paid').toLowerCase();
    if (status == 'cancelled' || status == 'voided' || status == 'refunded') continue;

    final dt = _parseFinancialDate(d['date'] ?? d['createdAt']);
    if (dt == null || dt.isBefore(start) || !dt.isBefore(end)) continue;

    final amt = (d['amount'] as num?)?.toDouble() ?? 0.0;
    if (amt <= 0) continue;

    final method = (d['method'] as String? ?? d['paymentMethod'] ?? 'cash').toLowerCase();
    if (method.contains('cash')) {
      cash += amt;
    } else if (method.contains('upi') ||
        method.contains('gpay') ||
        method.contains('phonepe') ||
        method.contains('paytm') ||
        method.contains('online') ||
        method.contains('qr')) {
      upi += amt;
    } else {
      other += amt;
    }
    pCount++;
  }

  double expTotal = 0;
  int eCount = 0;
  for (final doc in snaps[1].docs) {
    final d = doc.data();
    if (d['deletedAt'] != null) continue;
    final dt = _parseFinancialDate(d['date'] ?? d['createdAt']);
    if (dt == null || dt.isBefore(start) || !dt.isBefore(end)) continue;
    final amt = (d['amount'] as num?)?.toDouble() ?? 0.0;
    if (amt <= 0) continue;
    expTotal += amt;
    eCount++;
  }

  return DailyCounterClosingSummary(
    date: targetDay,
    cashCollected: cash,
    upiCollected: upi,
    otherCollected: other,
    totalCollected: cash + upi + other,
    totalExpenses: expTotal,
    paymentCount: pCount,
    expenseCount: eCount,
  );
});

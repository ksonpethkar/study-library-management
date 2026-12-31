import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/features/students/presentation/providers/student_providers.dart';
import 'package:study_library/features/receipts/presentation/screens/receipt_preview_screen.dart';
import 'package:study_library/features/receipts/presentation/widgets/receipt_action_sheet.dart';
import 'package:study_library/models/receipt_model.dart';
import 'package:study_library/models/payment_model.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/models/plan_model.dart';
import 'package:study_library/features/plans/presentation/providers/plan_providers.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:study_library/core/utils/student_ledger_helper.dart';
import 'package:study_library/core/utils/error_formatter.dart';
import 'package:study_library/core/utils/secure_screen_mixin.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:study_library/core/utils/external_link_helper.dart';

class MyReceiptsScreen extends ConsumerStatefulWidget {
  const MyReceiptsScreen({super.key});

  @override
  ConsumerState<MyReceiptsScreen> createState() => _MyReceiptsScreenState();
}

class _MyReceiptsScreenState extends ConsumerState<MyReceiptsScreen> with SecureScreenMixin {
  bool _isGenerating = false;
  String _activePaymentFilter = 'all';
  String? _streamKey;
  Stream<QuerySnapshot<Map<String, dynamic>>>? _receiptStream;
  Stream<QuerySnapshot<Map<String, dynamic>>>? _paymentStream;

  void _ensureStreams(String libraryId, String studentId) {
    final key = '$libraryId|$studentId';
    if (_streamKey == key && _receiptStream != null) return;
    _streamKey = key;
    _receiptStream = FirebaseFirestore.instance
        .collection('libraries')
        .doc(libraryId)
        .collection('receipts')
        .where('studentId', isEqualTo: studentId)
        .snapshots();
    _paymentStream = FirebaseFirestore.instance
        .collection('libraries')
        .doc(libraryId)
        .collection('payments')
        .where('studentId', isEqualTo: studentId)
        .snapshots();
  }

  Future<void> _generateActiveEnrollmentReceipt({
    required String libraryId,
    required StudentModel student,
    required double planPrice,
    required String planName,
  }) async {
    setState(() => _isGenerating = true);
    try {
      final startDate = student.planStartDate ?? student.createdAt ?? DateTime.now();
      final matchedPlan = (ref.read(plansStreamProvider).value ?? [])
          .where((p) => p.id == student.planId)
          .firstOrNull;
      final endDate = student.planEndDate ??
          StudentLedgerHelper.resolveFallbackPlanEndDate(startDate: startDate, plan: matchedPlan);

      final uniqueSuffix = student.membershipNumber?.isNotEmpty == true
          ? student.membershipNumber!
          : (student.id.length >= 6 ? student.id.substring(0, 6).toUpperCase() : student.id.toUpperCase());
      final receiptNumber = 'PASS-${DateTime.now().year}-$uniqueSuffix';

      final newReceipt = ReceiptModel(
        id: 'rec_${DateTime.now().millisecondsSinceEpoch}',
        libraryId: libraryId,
        receiptNumber: receiptNumber,
        studentId: student.id,
        studentUserId: student.userId,
        planId: student.planId ?? 'membership_enrollment',
        amount: planPrice > 0 ? planPrice : 700.0,
        paymentMethod: 'UPI / Desk Admission',
        validFrom: startDate,
        validTo: endDate,
        status: ReceiptStatus.active,
        customFields: const {},
        totalFee: planPrice > 0 ? planPrice : 700.0,
        paidAmount: planPrice > 0 ? planPrice : 700.0,
        remainingDue: 0.0,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Synthetic pass receipt is rendered strictly read-only for offline/UI preview;
      // students must never create ledger/payment/aggregate records from the receipt viewer.

      if (mounted) {
        Navigator.of(context, rootNavigator: true).push(
          MaterialPageRoute(
            builder: (_) => ReceiptPreviewScreen(
              receiptId: newReceipt.id,
              preloadedReceipt: newReceipt,
              preloadedStudent: student,
              isStudent: true,
              preloadedPlan: PlanModel(
                id: student.planId ?? 'membership_enrollment',
                libraryId: libraryId,
                name: planName,
                price: planPrice > 0 ? planPrice : 700.0,
                duration: 1,
                durationUnit: DurationUnit.months,
                description: '',
                gracePeriodDays: 0,
                isActive: true,
                isFeatured: false,
                displayOrder: 0,
              ),
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'receipt');
      }
    } finally {
      if (mounted) setState(() => _isGenerating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final studentAsync = ref.watch(currentStudentProvider);
    final libraryId = ref.watch(currentLibraryIdProvider);
    final libraryAsync = ref.watch(currentLibraryProvider);
    final libName = libraryAsync.value?.name.isNotEmpty == true ? libraryAsync.value!.name : 'Study Centre';
    final plansAsync = ref.watch(plansStreamProvider);
    final dateFormat = DateFormat('dd MMM yyyy');

    return PopScope(
      canPop: context.canPop(),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go(Routes.studentHome);
      },
      child: Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back to Home',
          onPressed: () => context.canPop() ? context.pop() : context.go(Routes.studentHome),
        ),
        title: Text(AppLocalizations.of(context)?.myReceipts ?? 'My Receipts & Invoices'),
        centerTitle: true,
      ),
      body: studentAsync.when(
        data: (student) {
          if (student == null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.receipt_long_outlined, size: 72, color: theme.colorScheme.outline),
                    const SizedBox(height: 16),
                    Text(
                      AppLocalizations.of(context)?.noReceiptsFound ?? 'No Receipts Found',
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Please ensure you are signed in with your registered student account.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            );
          }

          if (libraryId == null || libraryId.isEmpty) {
            return const Center(child: Text('No library selected'));
          }

          final authUid = FirebaseAuth.instance.currentUser?.uid ?? '';
          final effectiveUid = student.userId?.isNotEmpty == true ? student.userId! : authUid;

          _ensureStreams(libraryId, student.id);

          return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
            stream: _receiptStream,
            builder: (context, receiptSnapshot) {
              if (receiptSnapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: _paymentStream,
                builder: (context, paymentSnapshot) {
                  final hasPaymentsTruth =
                      paymentSnapshot.hasData && !paymentSnapshot.hasError;
                  final activePaymentDocs = hasPaymentsTruth
                      ? paymentSnapshot.data!.docs.where((d) {
                          final pData = d.data();
                          final status = (pData['status'] as String? ?? 'paid').toLowerCase();
                          return pData['deletedAt'] == null &&
                              status != 'voided' &&
                              status != 'cancelled' &&
                              status != 'refunded';
                        }).toList()
                      : <QueryDocumentSnapshot<Map<String, dynamic>>>[];
                  final activePaymentIds = activePaymentDocs.map((d) => d.id).toSet();
                  final activeLinkedReceiptIds = activePaymentDocs
                      .map((d) => (d.data()['receiptId'] as String?) ?? '')
                      .where((id) => id.isNotEmpty)
                      .toSet();
                  final activePaymentAmounts = activePaymentDocs
                      .map((d) => (d.data()['amount'] as num?)?.toDouble() ?? 0.0)
                      .toList();

                  // Safely extract docs, even if query had permission warning
                  final allReceiptDocs = (!receiptSnapshot.hasError && receiptSnapshot.hasData)
                      ? receiptSnapshot.data!.docs
                      : <QueryDocumentSnapshot<Map<String, dynamic>>>[];

                  final allReceipts = allReceiptDocs
                      .where((d) {
                        if (!hasPaymentsTruth) return true;
                        final dData = d.data();
                        final linkedPayId = (dData['paymentId'] as String?) ??
                            (dData['customFields'] is Map
                                ? (dData['customFields'] as Map)['paymentId']?.toString()
                                : null);
                        if (linkedPayId != null && linkedPayId.isNotEmpty) {
                          return activePaymentIds.contains(linkedPayId);
                        }
                        if (activeLinkedReceiptIds.contains(d.id)) return true;
                        if (activePaymentDocs.isNotEmpty) {
                          final rAmt = (dData['amount'] as num?)?.toDouble() ?? 0.0;
                          return activePaymentAmounts.any((amt) => (amt - rAmt).abs() < 1.0);
                        }
                        return false;
                      })
                      .map((d) => ReceiptModel.fromJson({...d.data(), 'id': d.id}))
                      .where((r) =>
                          r.deletedAt == null &&
                          r.status != ReceiptStatus.voided)
                      .toList();

              // Resilient match: studentId, userId, phone, membershipNumber
              final List<ReceiptModel> receipts = allReceipts.where((r) {
                if (r.studentId == student.id) return true;
                if (r.studentUserId != null && r.studentUserId == effectiveUid) return true;
                if (effectiveUid.isNotEmpty && r.studentId == effectiveUid) return true;
                if (student.membershipNumber != null && r.studentId == student.membershipNumber) return true;
                return false;
              }).toList();

              // Backfill synthesized receipt cards for any active PAID payment missing a Firestore receipt doc
              if (hasPaymentsTruth && activePaymentDocs.isNotEmpty) {
                final existingIds = receipts.map((r) => r.id).toSet();
                final existingPayIds = receipts
                    .map((r) => r.customFields['paymentId']?.toString() ?? '')
                    .where((id) => id.isNotEmpty)
                    .toSet();
                for (final pDoc in activePaymentDocs) {
                  final pData = pDoc.data();
                  final pAmt = (pData['amount'] as num?)?.toDouble() ?? 0.0;
                  if (pAmt <= 0) continue;
                  final pReceiptId = (pData['receiptId'] as String?) ?? '';
                  final alreadyMatched = existingPayIds.contains(pDoc.id) ||
                      (pReceiptId.isNotEmpty && existingIds.contains(pReceiptId)) ||
                      receipts.any((r) => (r.amount - pAmt).abs() < 1.0 && r.receiptNumber == pData['receiptNumber']);
                  if (alreadyMatched) continue;

                  final rawMethod = (pData['method'] ?? 'Payment').toString();
                  final cleanMethod = rawMethod == 'desk_cash'
                      ? 'Pay at Desk (Cash)'
                      : (rawMethod == 'bank' ? 'Bank Transfer' : rawMethod);
                  final pDate = StudentModel.parseDateStatic(pData['date']) ??
                      StudentModel.parseDateStatic(pData['createdAt']) ??
                      DateTime.now();
                  final rNum = (pData['receiptNumber'] as String?)?.trim();
                  receipts.add(
                    ReceiptModel(
                      id: pReceiptId.isNotEmpty ? pReceiptId : 'pay_${pDoc.id}',
                      libraryId: libraryId,
                      receiptNumber: (rNum != null && rNum.isNotEmpty)
                          ? rNum
                          : 'PAY-${pDoc.id.substring(0, pDoc.id.length < 6 ? pDoc.id.length : 6).toUpperCase()}',
                      studentId: student.id,
                      studentUserId: student.userId ?? effectiveUid,
                      planId: (pData['planId'] as String?) ?? student.planId ?? 'standard',
                      amount: pAmt,
                      paidAmount: pAmt,
                      paymentMethod: cleanMethod,
                      validFrom: student.planStartDate ?? pDate,
                      validTo: student.planEndDate ?? pDate.add(const Duration(days: 30)),
                      status: ReceiptStatus.active,
                      customFields: {
                        'paymentId': pDoc.id,
                        'synthesizedFromPayment': true,
                      },
                      createdAt: pDate,
                    ),
                  );
                }
              }

              receipts.sort((a, b) => (b.createdAt ?? DateTime(2000)).compareTo(a.createdAt ?? DateTime(2000)));

              // Synthesize fallback enrollment receipt ONLY for verified active paid members via shared helper
              if (receipts.isEmpty) {
                final synthetic = StudentLedgerHelper.buildSyntheticEnrollmentReceipt(
                  libraryId: libraryId,
                  student: student,
                  plans: plansAsync.value ?? [],
                  effectiveUid: effectiveUid,
                );
                if (synthetic != null) {
                  receipts.add(synthetic);
                }
              }

              // If receipts found in Firestore or active admission synthesized, display them
              if (receipts.isNotEmpty) {
                final totalInvestment = receipts.fold<double>(
                  0.0,
                  (acc, r) => (StudentLedgerHelper.isConfirmedPaidStatus(r.status.name) &&
                          r.customFields['isRefund'] != true)
                      ? acc + (r.paidAmount ?? r.amount)
                      : acc,
                );
                return RefreshIndicator(
                  onRefresh: () async {
                    setState(() {});
                    await Future.delayed(const Duration(milliseconds: 400));
                  },
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      // 1. Financial Pulse Summary Banner
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: theme.brightness == Brightness.dark
                                ? [const Color(0xFF064E3B), const Color(0xFF022C22)]
                                : [const Color(0xFFECFDF5), const Color(0xFFD1FAE5)],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: const Color(0xFF10B981).withValues(alpha: 0.4),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppLocalizations.of(context)?.totalInvestmentLabel ?? 'TOTAL INVESTMENT',
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 0.8,
                                    color: Color(0xFF059669),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '₹${totalInvestment.toStringAsFixed(0)}',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w900,
                                    color: theme.brightness == Brightness.dark ? Colors.white : const Color(0xFF065F46),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  (student.pendingDueBalance ?? 0) > 0
                                      ? 'Pending Due: ₹${(student.pendingDueBalance ?? 0).toStringAsFixed(0)}'
                                      : (AppLocalizations.of(context)?.allSettledZeroDues ?? '100% Settled • 0 Pending Dues'),
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: (student.pendingDueBalance ?? 0) > 0
                                        ? const Color(0xFFD97706)
                                        : const Color(0xFF059669),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFF10B981).withValues(alpha: 0.2),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.verified_user_rounded, color: Color(0xFF10B981), size: 28),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // 2. Filter Chips Ribbon
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            FilterChip(
                              selected: _activePaymentFilter == 'all',
                              label: Text('All (${receipts.length})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                              selectedColor: theme.colorScheme.primary.withValues(alpha: 0.18),
                              checkmarkColor: theme.colorScheme.primary,
                              onSelected: (_) => setState(() => _activePaymentFilter = 'all'),
                            ),
                            const SizedBox(width: 8),
                            FilterChip(
                              selected: _activePaymentFilter == 'cash',
                              avatar: const Icon(Icons.payments_outlined, size: 14),
                              label: Text(AppLocalizations.of(context)?.cashLabel ?? 'Cash', style: const TextStyle(fontSize: 12)),
                              selectedColor: theme.colorScheme.primary.withValues(alpha: 0.18),
                              checkmarkColor: theme.colorScheme.primary,
                              onSelected: (_) => setState(() => _activePaymentFilter = 'cash'),
                            ),
                            const SizedBox(width: 8),
                            FilterChip(
                              selected: _activePaymentFilter == 'upi',
                              avatar: const Icon(Icons.qr_code_2_rounded, size: 14),
                              label: Text(AppLocalizations.of(context)?.upiOnlineLabel ?? 'UPI / Online', style: const TextStyle(fontSize: 12)),
                              selectedColor: theme.colorScheme.primary.withValues(alpha: 0.18),
                              checkmarkColor: theme.colorScheme.primary,
                              onSelected: (_) => setState(() => _activePaymentFilter = 'upi'),
                            ),
                            const SizedBox(width: 8),
                            FilterChip(
                              selected: _activePaymentFilter == 'active',
                              avatar: const Icon(Icons.verified_outlined, size: 14),
                              label: Text(AppLocalizations.of(context)?.activePassesLabel ?? 'Active Passes', style: const TextStyle(fontSize: 12)),
                              selectedColor: theme.colorScheme.primary.withValues(alpha: 0.18),
                              checkmarkColor: theme.colorScheme.primary,
                              onSelected: (_) => setState(() => _activePaymentFilter = 'active'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // 3. Ticket-Style Receipt Cards (filtered)
                      ...receipts.where((r) {
                        if (_activePaymentFilter == 'cash') {
                          return r.paymentMethod.toLowerCase().contains('cash');
                        }
                        if (_activePaymentFilter == 'upi') {
                          final pm = r.paymentMethod.toLowerCase();
                          return pm.contains('upi') || pm.contains('online') || pm.contains('gpay');
                        }
                        if (_activePaymentFilter == 'active') {
                          return r.status == ReceiptStatus.active;
                        }
                        return true;
                      }).map((receipt) {
                        final createdDate = receipt.createdAt ?? DateTime.now();
                        final matchingPlan = plansAsync.value?.where((p) => p.id == receipt.planId).firstOrNull;

                        return Container(
                          margin: const EdgeInsets.only(bottom: 14),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.04),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Top Accent Gradient Bar
                              Container(
                                height: 5,
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [Color(0xFF10B981), Color(0xFF6366F1)],
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFF10B981).withValues(alpha: 0.15),
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              child: const Icon(Icons.receipt_long_rounded, color: Color(0xFF059669), size: 22),
                                            ),
                                            const SizedBox(width: 10),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Text(
                                                      receipt.receiptNumber,
                                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, fontFamily: 'monospace'),
                                                    ),
                                                    const SizedBox(width: 6),
                                                    Container(
                                                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                                                      decoration: BoxDecoration(
                                                        color: Colors.green.withValues(alpha: 0.15),
                                                        borderRadius: BorderRadius.circular(6),
                                                      ),
                                                      child: Text(AppLocalizations.of(context)?.paidBadge ?? 'PAID', style: const TextStyle(color: Colors.green, fontSize: 10, fontWeight: FontWeight.bold)),
                                                    ),
                                                  ],
                                                ),
                                                Text(
                                                  'Issued on ${dateFormat.format(createdDate)}',
                                                  style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        Text(
                                          '₹${receipt.amount.toStringAsFixed(0)}',
                                          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 20, color: Color(0xFF059669)),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 14),

                                    // Breakdown Box
                                    Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Column(
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(AppLocalizations.of(context)?.planServiceLabel ?? 'Plan / Service:', style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant)),
                                              Builder(builder: (context) {
                                                String displayPlanName = (receipt.customFields['planName'] as String?)?.trim() ?? '';
                                                if (displayPlanName.isEmpty && matchingPlan != null) {
                                                  displayPlanName = matchingPlan.name;
                                                }
                                                if (displayPlanName.isEmpty) {
                                                  final planByPrice = plansAsync.value?.where((p) => (p.price - receipt.amount).abs() < 1.0).firstOrNull;
                                                  if (planByPrice != null) {
                                                    displayPlanName = planByPrice.name;
                                                  }
                                                }
                                                final rawDesc = (receipt.customFields['description'] ?? receipt.customFields['notes']) as String?;
                                                if (displayPlanName.isEmpty && rawDesc != null && rawDesc.isNotEmpty) {
                                                  if (rawDesc.contains('Plan Renewal - ')) {
                                                    displayPlanName = rawDesc.replaceFirst('Plan Renewal - ', '').trim();
                                                  } else {
                                                    displayPlanName = rawDesc;
                                                  }
                                                }
                                                if (displayPlanName.isEmpty) {
                                                  displayPlanName = student.customPlanName ?? 'Study Pass';
                                                }
                                                return Text(displayPlanName, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold));
                                              }),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(AppLocalizations.of(context)?.paymentModeLabel ?? 'Payment Mode:', style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant)),
                                              Text(
                                                receipt.paymentMethod == 'desk_cash'
                                                    ? 'Pay at Desk (Cash)'
                                                    : (receipt.paymentMethod == 'bank'
                                                        ? 'Bank Transfer'
                                                        : receipt.paymentMethod),
                                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(AppLocalizations.of(context)?.validityPeriodLabel ?? 'Validity Period:', style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant)),
                                              Builder(builder: (context) {
                                                final latestActiveReceiptId = receipts
                                                    .where((r) => r.status != ReceiptStatus.voided)
                                                    .firstOrNull
                                                    ?.id;
                                                final resolvedValidity = StudentLedgerHelper.resolveReceiptValidity(
                                                  receipt: receipt,
                                                  student: student,
                                                  isLatestActiveReceipt: receipt.id == latestActiveReceiptId,
                                                );

                                                return Text(
                                                  '${dateFormat.format(resolvedValidity.validFrom)} → ${dateFormat.format(resolvedValidity.validTo)}',
                                                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                                                );
                                              }),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 14),

                                    // Action Buttons: View PDF & Share WhatsApp
                                    Row(
                                      children: [
                                        Expanded(
                                          child: FilledButton.icon(
                                            icon: const Icon(Icons.picture_as_pdf_rounded, size: 16),
                                            label: const FittedBox(
                                              fit: BoxFit.scaleDown,
                                              child: Text(
                                                'View & Download PDF',
                                                maxLines: 1,
                                                softWrap: false,
                                                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                                              ),
                                            ),
                                            style: FilledButton.styleFrom(
                                              padding: const EdgeInsets.symmetric(vertical: 10),
                                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                            ),
                                            onPressed: () {
                                              Navigator.of(context, rootNavigator: true).push(
                                                MaterialPageRoute(
                                                  builder: (_) => ReceiptPreviewScreen(
                                                    receiptId: receipt.id,
                                                    preloadedReceipt: receipt,
                                                    preloadedStudent: student,
                                                    preloadedPlan: matchingPlan,
                                                    isStudent: true,
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        IconButton.filledTonal(
                                          icon: const Icon(Icons.share_rounded, size: 18),
                                          tooltip: 'Share Receipt',
                                          style: IconButton.styleFrom(
                                            backgroundColor: const Color(0xFF25D366).withValues(alpha: 0.15),
                                            foregroundColor: const Color(0xFF25D366),
                                          ),
                                          onPressed: () {
                                            ReceiptActionSheet.show(
                                              context,
                                              receipt: receipt,
                                              student: student,
                                              plan: matchingPlan,
                                              library: libraryAsync.value,
                                              isStudent: true,
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }),

                      const SizedBox(height: 8),
                      // 4. Security & Tax Note
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.lock_clock_rounded, size: 16, color: theme.colorScheme.primary),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'All receipts are digitally verified by $libName and can be produced for tax/educational fee reimbursements.',
                                style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                );
              }

              // Zero-Index Single-Field Payments Query
              final studentIdVal = student.id;
              final paymentQuery = FirebaseFirestore.instance
                  .collection('libraries')
                  .doc(libraryId)
                  .collection('payments')
                  .where('studentId', isEqualTo: studentIdVal);

              return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: paymentQuery.snapshots(),
                builder: (context, paymentSnapshot) {
                  if (paymentSnapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (paymentSnapshot.hasError) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Text(
                          'No payment receipts available.',
                          style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
                        ),
                      ),
                    );
                  }

                  final allPaymentDocs = paymentSnapshot.data?.docs ?? [];
                  final payments = allPaymentDocs
                      .map((d) => PaymentModel.fromJson({...d.data(), 'id': d.id}))
                      .where((p) =>
                          p.status != PaymentStatus.cancelled &&
                          p.status != PaymentStatus.voided &&
                          (p.studentId == student.id ||
                              (student.userId != null && p.studentId == student.userId) ||
                              (student.membershipNumber != null && p.studentId == student.membershipNumber)))
                      .toList()
                    ..sort((a, b) => b.date.compareTo(a.date));

                  if (payments.isNotEmpty) {
                    return RefreshIndicator(
                      onRefresh: () async {
                        setState(() {});
                        await Future.delayed(const Duration(milliseconds: 400));
                      },
                      child: ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: payments.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final payment = payments[index];
                          return Card(
                            elevation: 1.5,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              leading: CircleAvatar(
                                backgroundColor: theme.colorScheme.primaryContainer,
                                child: Icon(Icons.payment_rounded, color: theme.colorScheme.primary),
                              ),
                              title: Text(
                                'Payment ₹${payment.amount.toStringAsFixed(0)}',
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              subtitle: Text('${payment.method} • ${dateFormat.format(payment.date)}'),
                              trailing: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.green.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  payment.status.name.toUpperCase(),
                                  style: const TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }

                  // Fallback: Student has an active enrollment/membership -> Synthesize real-time active invoice
                  final plans = plansAsync.value ?? [];
                  final matchedPlan = plans.where((p) => p.id == student.planId).firstOrNull;
                  final planName = matchedPlan?.name ?? 'Monthly Study Membership';
                  final planPrice = matchedPlan?.price ?? 700.0;
                  final startDate = student.planStartDate ?? student.createdAt ?? DateTime.now();
                  final endDate = student.planEndDate ?? startDate.add(const Duration(days: 30));

                  final isPaymentPending = (student.planEndDate == null ||
                          student.membershipStatus == MembershipStatus.inactive ||
                          student.membershipStatus == MembershipStatus.pending) &&
                      (student.planId != null || student.seatId != null);

                  final hasPaidAdmission = student.membershipStatus == MembershipStatus.active &&
                      student.planStartDate != null &&
                      student.planEndDate != null;

                  if (isPaymentPending) {
                    final libPhone = libraryAsync.value?.effectiveHelpline ?? libraryAsync.value?.contact ?? '';
                    final deskLabel = SeatHelper.formatSeatLabel(seatId: student.seatId);
                    return ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          child: Padding(
                            padding: const EdgeInsets.all(18.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF59E0B).withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(color: const Color(0xFFF59E0B).withValues(alpha: 0.5)),
                                      ),
                                      child: const Text(
                                        'ADMISSION APPROVED • AWAITING PAYMENT',
                                        style: TextStyle(color: Color(0xFFD97706), fontWeight: FontWeight.bold, fontSize: 11),
                                      ),
                                    ),
                                    Text(
                                      dateFormat.format(student.createdAt ?? DateTime.now()),
                                      style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  planName,
                                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '$deskLabel • Desk Allocated (Pass activates upon fee settlement)',
                                  style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                                ),
                                const Divider(height: 24),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text('Total Plan Fee:', style: TextStyle(fontWeight: FontWeight.w600)),
                                    Text(
                                      '₹${planPrice.toStringAsFixed(0)}',
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFFD97706)),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text('Payment Status:', style: TextStyle(color: Colors.grey, fontSize: 13)),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFEF3C7),
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(color: const Color(0xFFF59E0B)),
                                      ),
                                      child: const Text(
                                        'UNPAID / PENDING AT RECEPTION',
                                        style: TextStyle(color: Color(0xFFB45309), fontWeight: FontWeight.bold, fontSize: 11),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 14),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Icon(Icons.info_outline_rounded, size: 16, color: Color(0xFFD97706)),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          'Your seat is held. Please deposit fee at reception desk or via UPI to activate your smart pass and generate your official tax receipt.',
                                          style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant, height: 1.35),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 16),
                                if (libPhone.isNotEmpty)
                                  SizedBox(
                                    width: double.infinity,
                                    child: FilledButton.icon(
                                      icon: const Icon(Icons.chat_bubble_outline, size: 18),
                                      label: const Text('Contact Desk on WhatsApp to Pay'),
                                      style: FilledButton.styleFrom(
                                        backgroundColor: const Color(0xFF25D366),
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(vertical: 12),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                      ),
                                      onPressed: () {
                                        ExternalLinkHelper.openWhatsApp(
                                          context,
                                          phone: libPhone,
                                          message:
                                              'Hello! My admission is approved for $deskLabel ($planName, ₹${planPrice.toStringAsFixed(0)}). I would like to complete fee payment.',
                                        );
                                      },
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  }

                  if (hasPaidAdmission) {
                    return ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          child: Padding(
                            padding: const EdgeInsets.all(18.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: Colors.green.withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Text(
                                        'ACTIVE DESK ADMISSION',
                                        style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 11),
                                      ),
                                    ),
                                    Text(
                                      dateFormat.format(startDate),
                                      style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  planName,
                                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${SeatHelper.formatSeatLabel(seatId: student.seatId)} • Valid until ${dateFormat.format(endDate)}',
                                  style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                                ),
                                const Divider(height: 24),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text('Total Plan Fee:', style: TextStyle(fontWeight: FontWeight.w600)),
                                    Text(
                                      '₹${planPrice.toStringAsFixed(0)}',
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.green),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text('Payment Status:', style: TextStyle(color: Colors.grey, fontSize: 13)),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: Colors.green.shade50,
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(color: Colors.green.shade300),
                                      ),
                                      child: const Text(
                                        'PAID / CONFIRMED',
                                        style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 11),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 18),
                                SizedBox(
                                  width: double.infinity,
                                  child: FilledButton.icon(
                                    icon: _isGenerating
                                        ? const SizedBox(
                                            width: 18,
                                            height: 18,
                                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                          )
                                        : const Icon(Icons.picture_as_pdf_rounded),
                                    label: Text(_isGenerating
                                        ? 'Generating Tax Invoice...'
                                        : 'Generate & View Official PDF Receipt'),
                                    style: FilledButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    ),
                                    onPressed: _isGenerating
                                        ? null
                                        : () => _generateActiveEnrollmentReceipt(
                                              libraryId: libraryId,
                                              student: student,
                                              planPrice: planPrice,
                                              planName: planName,
                                            ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  }

                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.receipt_long_outlined, size: 64, color: theme.colorScheme.outline),
                          const SizedBox(height: 16),
                          Text(AppLocalizations.of(context)?.noReceiptsYet ?? 'No Receipts Available', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Text(
                            'Once your admission is confirmed and fee payment is recorded, your official tax receipt with validity dates will appear here.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
                },
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.sync_problem_rounded, size: 54, color: theme.colorScheme.primary),
                const SizedBox(height: 14),
                Text(
                  'Receipts Syncing',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  'Please check your network connection or tap retry.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Retry'),
                  onPressed: () {
                    ref.invalidate(currentStudentProvider);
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
}

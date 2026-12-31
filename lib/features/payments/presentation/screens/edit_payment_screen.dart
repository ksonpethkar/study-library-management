import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/security/audit_logger.dart';
import 'package:study_library/models/payment_model.dart';
import 'package:study_library/models/receipt_model.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/features/payments/data/repositories/payment_repository.dart';
import 'package:study_library/features/receipts/data/repositories/receipt_repository.dart';
import 'package:study_library/core/utils/error_formatter.dart';
import 'package:study_library/services/wallet_ledger_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class EditPaymentScreen extends ConsumerStatefulWidget {
  final PaymentModel payment;
  final StudentModel student;
  final String libraryId;
  final String? receiptNumber;

  const EditPaymentScreen({
    super.key,
    required this.payment,
    required this.student,
    required this.libraryId,
    this.receiptNumber,
  });

  @override
  ConsumerState<EditPaymentScreen> createState() => _EditPaymentScreenState();
}

class _EditPaymentScreenState extends ConsumerState<EditPaymentScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _amountController;
  late TextEditingController _remainingDueController;
  late TextEditingController _refController;
  late TextEditingController _notesController;
  late TextEditingController _bankNameController;

  late DateTime _selectedDate;
  late PaymentStatus _selectedStatus;
  late String _selectedMethod;
  bool _syncReceipt = true;
  bool _syncStudentValidity = true;
  bool _syncValidityToggledByUser = false;
  DateTime? _receiptValidFrom;
  DateTime? _receiptValidTo;
  DocumentReference<Map<String, dynamic>>? _cachedReceiptRef;
  bool _validityDatesEdited = false;
  bool _isSaving = false;
  String? _inlineError;

  final List<String> _availableMethods = [
    'Cash / Pay at Reception',
    'UPI / QR Code',
    'Debit / Credit Card',
    'Bank Transfer (NEFT/IMPS)',
    'Cheque / DD',
  ];

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController(text: widget.payment.amount.toStringAsFixed(0));
    _remainingDueController = TextEditingController(
      text: widget.payment.remainingDue != null && widget.payment.remainingDue! > 0
          ? widget.payment.remainingDue!.toStringAsFixed(0)
          : '',
    );
    _refController = TextEditingController(text: widget.payment.referenceNumber ?? '');
    _notesController = TextEditingController(text: widget.payment.notes ?? '');
    _bankNameController = TextEditingController(text: widget.payment.methodDetails ?? '');
    _selectedDate = widget.payment.date;
    _selectedStatus = widget.payment.status;
    _receiptValidFrom = widget.student.planStartDate;
    _receiptValidTo = widget.student.planEndDate;

    _selectedMethod = widget.payment.method.isNotEmpty
        ? widget.payment.method
        : 'Cash / Pay at Reception';

    // Normalize match
    if (!_availableMethods.contains(_selectedMethod)) {
      if (_selectedMethod.toLowerCase() == 'cash') {
        _selectedMethod = 'Cash / Pay at Reception';
      } else if (_selectedMethod.toLowerCase().contains('upi')) {
        _selectedMethod = 'UPI / QR Code';
      } else {
        _availableMethods.add(_selectedMethod);
      }
    }

    _loadPaymentMethods();
    _loadLinkedReceiptDates();
  }

  Future<void> _loadLinkedReceiptDates() async {
    final targetReceiptId = widget.payment.receiptId;
    if (targetReceiptId == null || targetReceiptId.isEmpty) return;
    try {
      final col = FirebaseFirestore.instance
          .collection('libraries')
          .doc(widget.libraryId)
          .collection('receipts');
      DocumentSnapshot<Map<String, dynamic>> doc = await col.doc(targetReceiptId).get();
      if (!doc.exists) {
        final q = await col.where('receiptNumber', isEqualTo: targetReceiptId).limit(1).get();
        if (q.docs.isNotEmpty) doc = q.docs.first;
      }
      if (doc.exists && doc.data() != null && mounted) {
        _cachedReceiptRef = doc.reference;
        if (!_validityDatesEdited) {
          final rd = doc.data()!;
          final vf = StudentModel.parseDateStatic(rd['validFrom']);
          final vt = StudentModel.parseDateStatic(rd['validTo']);
          if (vf != null || vt != null) {
            setState(() {
              if (vf != null) _receiptValidFrom = vf;
              if (vt != null) _receiptValidTo = vt;
            });
          }
        }
      }
    } catch (_) { /* intentionally silent */ }
  }

  Future<void> _loadPaymentMethods() async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(widget.libraryId)
          .collection('settings')
          .doc('payment_methods')
          .get();

      if (doc.exists && mounted) {
        final data = doc.data()?['methods'] as List<dynamic>?;
        if (data != null && data.isNotEmpty) {
          final loaded = data
              .cast<Map<String, dynamic>>()
              .where((m) => m['active'] as bool? ?? true)
              .map((m) => m['name'] as String? ?? '')
              .where((name) => name.isNotEmpty)
              .toList();

          if (loaded.isNotEmpty) {
            setState(() {
              for (final m in loaded) {
                final normalized = m.toLowerCase() == 'cash'
                    ? 'Cash / Pay at Reception'
                    : (m.toLowerCase().contains('upi') ? 'UPI / QR Code' : m);
                if (!_availableMethods.contains(normalized)) {
                  _availableMethods.add(normalized);
                }
              }
            });
          }
        }
      }
    } catch (_) { /* intentionally silent */ }
  }

  @override
  void dispose() {
    _amountController.dispose();
    _remainingDueController.dispose();
    _refController.dispose();
    _notesController.dispose();
    _bankNameController.dispose();
    super.dispose();
  }

  double get _currentAmount => double.tryParse(_amountController.text.trim()) ?? widget.payment.amount;
  double get _amountDelta => _currentAmount - widget.payment.amount;

  Future<void> _saveChanges() async {
    if (!_formKey.currentState!.validate()) return;
    if (_isSaving) return;

    setState(() {
      _isSaving = true;
      _inlineError = null;
    });

    try {
      if (widget.payment.id.trim().isEmpty || widget.student.id.trim().isEmpty) {
        throw Exception('Payment record could not be located. Please refresh and try again.');
      }
      final newAmount = _currentAmount;
      final newRef = _refController.text.trim();
      final newNotes = _notesController.text.trim();
      final newBank = _bankNameController.text.trim();

      // Check for duplicate UTR / Reference Number across library (excluding this payment)
      if (newRef.isNotEmpty && newRef.length >= 6) {
        final repo = ref.read(paymentRepositoryProvider);
        final dupPayment = await repo.findDuplicateUtr(
          widget.libraryId,
          newRef,
          excludePaymentId: widget.payment.id,
        );
        if (dupPayment != null) {
          if (!mounted) return;
          final dateStr = '${dupPayment.date.day}/${dupPayment.date.month}/${dupPayment.date.year}';
          final confirmUtr = await showDialog<bool>(
            context: context,
            builder: (ctx) => AlertDialog(
              title: Row(
                children: const [
                  Icon(Icons.warning_amber_rounded, color: Colors.deepOrange),
                  SizedBox(width: 8),
                  Text('Duplicate UTR / Ref Warning'),
                ],
              ),
              content: Text(
                'Transaction reference "$newRef" is already linked to another payment recorded on $dateStr '
                '(${dupPayment.receiptNumber != null ? "Receipt #${dupPayment.receiptNumber}, " : ""}₹${dupPayment.amount.toStringAsFixed(0)}).\n\n'
                'Are you sure you want to save this reference?',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: const Text('Cancel & Review'),
                ),
                FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: Colors.deepOrange),
                  onPressed: () => Navigator.pop(ctx, true),
                  child: const Text('Proceed Anyway'),
                ),
              ],
            ),
          );
          if (confirmUtr != true) {
            if (!mounted) return;
            setState(() => _isSaving = false);
            return;
          }
        }
      }
      // Effective paid calculation anchored on settlement status
      final oldEffectivePaid = (widget.payment.status != PaymentStatus.refunded &&
              widget.payment.status != PaymentStatus.voided &&
              widget.payment.status != PaymentStatus.cancelled)
          ? widget.payment.amount
          : 0.0;

      final newEffectivePaid = (_selectedStatus != PaymentStatus.refunded &&
              _selectedStatus != PaymentStatus.voided &&
              _selectedStatus != PaymentStatus.cancelled)
          ? newAmount
          : 0.0;

      final deltaPaid = newEffectivePaid - oldEffectivePaid;

      // 1. Calculate updated remaining due anchored on explicit input or effective payment delta
      final newDueInput = double.tryParse(_remainingDueController.text.trim());
      double? updatedDue = newDueInput ?? widget.payment.remainingDue;
      if (newDueInput == null && updatedDue != null) {
        updatedDue = (updatedDue - deltaPaid).clamp(0.0, double.infinity);
      }

      // 2. Use cached Receipt doc reference if available to avoid extra pre-transaction round-trip
      DocumentReference? targetReceiptRef;
      final targetReceiptId = widget.payment.receiptId;
      if (_syncReceipt && targetReceiptId != null && targetReceiptId.isNotEmpty) {
        targetReceiptRef = _cachedReceiptRef ??
            FirebaseFirestore.instance
                .collection('libraries')
                .doc(widget.libraryId)
                .collection('receipts')
                .doc(targetReceiptId);
      }

      // 3. Atomic Firestore Transaction: Guarantee 100% ledger parity across Payment, Receipt, and Student
      await FirebaseFirestore.instance.runTransaction((tx) async {
        // ── READS FIRST (parallel inside transaction) ──
        final paymentRef = FirebaseFirestore.instance
            .collection('libraries')
            .doc(widget.libraryId)
            .collection('payments')
            .doc(widget.payment.id);

        final studentRef = FirebaseFirestore.instance
            .collection('libraries')
            .doc(widget.libraryId)
            .collection('students')
            .doc(widget.student.id);

        final readFutures = <Future<DocumentSnapshot>>[
          tx.get(paymentRef),
          tx.get(studentRef),
          if (targetReceiptRef != null) tx.get(targetReceiptRef),
        ];
        final snaps = await Future.wait(readFutures);

        final paymentSnap = snaps[0];
        if (!paymentSnap.exists) {
          throw Exception('This payment record no longer exists. Please refresh the page.');
        }

        final studentSnap = snaps[1];
        if (!studentSnap.exists) {
          throw Exception('Student profile could not be found. Please refresh the page.');
        }
        final rawStudent = studentSnap.data();
        final studentData = rawStudent is Map ? Map<String, dynamic>.from(rawStudent) : <String, dynamic>{};

        double? currentReceiptDue;
        Map<String, dynamic> existingReceiptCustomFields = {};
        bool receiptExists = false;
        if (targetReceiptRef != null && snaps.length > 2) {
          final receiptSnap = snaps[2];
          if (receiptSnap.exists) {
            receiptExists = true;
            final rawReceipt = receiptSnap.data();
            final rData = rawReceipt is Map ? Map<String, dynamic>.from(rawReceipt) : <String, dynamic>{};
            currentReceiptDue = (rData['remainingDue'] as num?)?.toDouble();
            final rawCustom = rData['customFields'];
            if (rawCustom is Map) {
              existingReceiptCustomFields = Map<String, dynamic>.from(rawCustom);
            }
          }
        }

        // ── DETERMINISTIC CALCULATIONS ──
        final currentDue = (studentData['pendingDueBalance'] as num?)?.toDouble() ??
            (widget.student.pendingDueBalance ?? 0.0);
        final computedStudentDue = (currentDue - deltaPaid).clamp(0.0, double.infinity);
        final finalStudentDue = newDueInput ?? computedStudentDue;

        // ── WRITES ──
        final Map<String, dynamic> updateData = {
          'amount': newAmount,
          'method': _selectedMethod,
          'paymentMethod': _selectedMethod,
          'date': Timestamp.fromDate(_selectedDate),
          'paymentDate': Timestamp.fromDate(_selectedDate),
          if (newBank.isNotEmpty) 'methodDetails': newBank,
          'referenceNumber': newRef.isNotEmpty ? newRef : null,
          'notes': newNotes.isNotEmpty ? newNotes : null,
          'status': (updatedDue != null && updatedDue > 0 && _selectedStatus == PaymentStatus.paid)
              ? PaymentStatus.partial.name
              : _selectedStatus.name,
          'updatedAt': FieldValue.serverTimestamp(),
        };
        if (updatedDue != null) {
          updateData['remainingDue'] = updatedDue;
        }
        tx.update(paymentRef, updateData);

        if (targetReceiptRef != null && receiptExists) {
          final mergedCustomFields = Map<String, dynamic>.from(existingReceiptCustomFields);
          if (newNotes.isNotEmpty) {
            mergedCustomFields['notes'] = newNotes;
          } else {
            mergedCustomFields.remove('notes');
          }
          if (newRef.isNotEmpty) {
            mergedCustomFields['reference'] = newRef;
          } else {
            mergedCustomFields.remove('reference');
          }
          final receiptUpdate = <String, dynamic>{
            'amount': newAmount,
            'paidAmount': newEffectivePaid,
            'paymentMethod': _selectedMethod,
            'createdAt': Timestamp.fromDate(_selectedDate),
            'customFields': mergedCustomFields,
            'updatedAt': FieldValue.serverTimestamp(),
          };
          if (_selectedStatus == PaymentStatus.voided ||
              _selectedStatus == PaymentStatus.cancelled ||
              _selectedStatus == PaymentStatus.refunded) {
            receiptUpdate['status'] = ReceiptStatus.voided.name;
          } else if (_selectedStatus == PaymentStatus.paid ||
              _selectedStatus == PaymentStatus.partial) {
            receiptUpdate['status'] = ReceiptStatus.active.name;
          }
          if (newDueInput != null) {
            receiptUpdate['remainingDue'] = newDueInput;
          } else if (currentReceiptDue != null) {
            receiptUpdate['remainingDue'] = (currentReceiptDue - deltaPaid).clamp(0.0, double.infinity);
          }
          if (_receiptValidFrom != null) {
            receiptUpdate['validFrom'] = Timestamp.fromDate(
              DateTime(_receiptValidFrom!.year, _receiptValidFrom!.month, _receiptValidFrom!.day),
            );
          }
          if (_receiptValidTo != null) {
            receiptUpdate['validTo'] = Timestamp.fromDate(
              DateTime(_receiptValidTo!.year, _receiptValidTo!.month, _receiptValidTo!.day, 23, 59, 59),
            );
          }
          tx.update(targetReceiptRef, receiptUpdate);
        }

        final studentUpdates = <String, dynamic>{
          'pendingDueBalance': finalStudentDue,
          if (finalStudentDue <= 0) ...{
            'dueCycleLabel': FieldValue.delete(),
            'dueCycleStart': FieldValue.delete(),
            'dueCycleEnd': FieldValue.delete(),
            'dueReason': FieldValue.delete(),
          } else if (_receiptValidFrom != null) ...{
            'dueCycleLabel': DateFormat('MMM yyyy').format(_receiptValidFrom!),
            'dueCycleStart': Timestamp.fromDate(
              DateTime(_receiptValidFrom!.year, _receiptValidFrom!.month, _receiptValidFrom!.day),
            ),
            if (_receiptValidTo != null)
              'dueCycleEnd': Timestamp.fromDate(
                DateTime(_receiptValidTo!.year, _receiptValidTo!.month, _receiptValidTo!.day, 23, 59, 59),
              ),
          },
          'updatedAt': FieldValue.serverTimestamp(),
        };
        final bool coversCurrentOrFutureCycle = _receiptValidTo != null &&
            (widget.student.planEndDate == null ||
                !DateTime(_receiptValidTo!.year, _receiptValidTo!.month, _receiptValidTo!.day).isBefore(
                  DateTime(widget.student.planEndDate!.year, widget.student.planEndDate!.month, widget.student.planEndDate!.day),
                ));
        final bool shouldSyncStudentValidity = _syncStudentValidity &&
            (_validityDatesEdited || _syncValidityToggledByUser || coversCurrentOrFutureCycle);
        if (shouldSyncStudentValidity) {
          if (_receiptValidFrom != null) {
            final startTs = Timestamp.fromDate(
              DateTime(_receiptValidFrom!.year, _receiptValidFrom!.month, _receiptValidFrom!.day),
            );
            studentUpdates['planStartDate'] = startTs;
            studentUpdates['validFrom'] = startTs;
          }
          if (_receiptValidTo != null) {
            final endTs = Timestamp.fromDate(
              DateTime(_receiptValidTo!.year, _receiptValidTo!.month, _receiptValidTo!.day, 23, 59, 59),
            );
            studentUpdates['planEndDate'] = endTs;
            studentUpdates['validTo'] = endTs;
          }
        }
        if (finalStudentDue <= 0.0) {
          final currentNotes = (studentData['notes'] ?? '').toString();
          if (currentNotes.contains('Pending Fee Payment')) {
            studentUpdates['notes'] = currentNotes
                .replaceAll(RegExp(r'\s*[-–—]?\s*Pending Fee Payment', caseSensitive: false), '')
                .trim();
          }
        }
        tx.update(studentRef, studentUpdates);
      }).timeout(const Duration(seconds: 12));

      // Keep settings/revenue_aggregate in sync with edited amount / status
      final wasActive = widget.payment.status != PaymentStatus.voided &&
          widget.payment.status != PaymentStatus.cancelled &&
          widget.payment.status != PaymentStatus.refunded;
      final isNowActive = _selectedStatus != PaymentStatus.voided &&
          _selectedStatus != PaymentStatus.cancelled &&
          _selectedStatus != PaymentStatus.refunded;
      final double aggAmountDelta = (isNowActive ? newAmount : 0.0) - (wasActive ? widget.payment.amount : 0.0);
      final int aggPaymentsDelta = (isNowActive ? 1 : 0) - (wasActive ? 1 : 0);
      if (aggAmountDelta != 0 || aggPaymentsDelta != 0) {
        ReceiptRepository.applyRevenueAggregateDelta(
          FirebaseFirestore.instance,
          widget.libraryId,
          amountDelta: aggAmountDelta,
          paymentsDelta: aggPaymentsDelta,
          referenceDate: _selectedDate,
        ).ignore();
      }

      // Auto-fulfill any pending renewal requests now covered by edited validity dates (non-blocking)
      if (_syncStudentValidity &&
          _receiptValidTo != null &&
          _selectedStatus == PaymentStatus.paid) {
        final coveredEndDay = DateTime(
          _receiptValidTo!.year,
          _receiptValidTo!.month,
          _receiptValidTo!.day,
        );
        FirebaseFirestore.instance
            .collection('libraries')
            .doc(widget.libraryId)
            .collection('requests')
            .where('studentId', isEqualTo: widget.student.id)
            .where('type', isEqualTo: 'renewal')
            .get()
            .timeout(const Duration(seconds: 6))
            .then((pendingReqs) async {
          for (final doc in pendingReqs.docs) {
            final d = doc.data();
            final st = (d['status'] ?? '').toString().toLowerCase();
            if (st == 'pending' || st == 'desk_payment_pending' || st == 'payment_pending') {
              final reqEnd = StudentModel.parseDateStatic(d['cycleEndDate']);
              final reqEndDay = reqEnd != null ? DateTime(reqEnd.year, reqEnd.month, reqEnd.day) : null;
              if (reqEndDay == null || !coveredEndDay.isBefore(reqEndDay)) {
                await doc.reference.update({
                  'status': 'approved',
                  'paymentStatus': 'paid',
                  if (widget.payment.receiptId != null) 'receiptId': widget.payment.receiptId,
                  'fulfilledVia': 'edit_payment',
                  'resolvedAt': FieldValue.serverTimestamp(),
                });
              }
            }
          }
        }).catchError((Object e) {
          debugPrint('[EditPaymentScreen] linked renewal cleanup failed: $e');
        });
      }

      // 4. Audit Log Entry
      AuditLogger().log(
        action: AuditAction.updated,
        entityType: AuditEntity.payment,
        libraryId: widget.libraryId,
        entityId: widget.payment.id,
        entityName: widget.student.name,
        summary:
            'Edited payment for ${widget.student.name}: ₹${widget.payment.amount.toStringAsFixed(0)} → ₹${newAmount.toStringAsFixed(0)} ($_selectedMethod)',
        changes: {
          if (widget.payment.amount != newAmount)
            'amount': {'from': widget.payment.amount, 'to': newAmount},
          if (widget.payment.method != _selectedMethod)
            'method': {'from': widget.payment.method, 'to': _selectedMethod},
        },
        details: {
          'event': 'payment_edited',
          'studentName': widget.student.name,
          'studentId': widget.student.id,
          'oldAmount': widget.payment.amount,
          'newAmount': newAmount,
          'method': _selectedMethod,
        },
      ).ignore();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Row(
              children: [
                Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text('Payment details updated successfully!'),
              ],
            ),
            backgroundColor: Color(0xFF15803D),
            behavior: SnackBarBehavior.floating,
          ),
        );
        Navigator.of(context).pop(true);
      }
    } catch (e, st) {
      debugPrint('[EditPaymentScreen] _saveChanges failed: $e\n$st');
      if (mounted) {
        final friendly = AppErrorFormatter.toUserFriendly(e, actionContext: 'payment_update');
        setState(() => _inlineError = friendly);
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'payment_update');
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _deletePaymentToRecycleBin() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Move Payment to Recycle Bin?'),
        content: Text(
          'Are you sure you want to delete this ₹${widget.payment.amount.toStringAsFixed(0)} payment record? It will be stored in the Recycle Bin and can be restored anytime within 30 days.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Move to Bin'),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      setState(() => _isSaving = true);
      try {
        final now = DateTime.now();
        final currentUser = FirebaseAuth.instance.currentUser;
        final binData = {
          'id': widget.payment.id,
          'name': 'Payment ₹${widget.payment.amount.toStringAsFixed(0)} (${widget.payment.method})',
          'displayName': 'Payment ₹${widget.payment.amount.toStringAsFixed(0)} (${widget.student.name})',
          'type': 'payment',
          'libraryId': widget.libraryId,
          'studentId': widget.student.id,
          'amount': widget.payment.amount,
          'method': widget.payment.method,
          'date': widget.payment.date.toIso8601String(),
          'deletedAt': now.toIso8601String(),
          'deletedBy': currentUser?.email ?? currentUser?.uid ?? 'admin',
          'expiresAt': now.add(const Duration(days: 30)).toIso8601String(),
          'originalData': widget.payment.toJson(),
        };

        final batch = FirebaseFirestore.instance.batch();
        final binRef = FirebaseFirestore.instance
            .collection('libraries')
            .doc(widget.libraryId)
            .collection('recycle_bin')
            .doc(widget.payment.id);
        batch.set(binRef, binData);

        final payRef = FirebaseFirestore.instance
            .collection('libraries')
            .doc(widget.libraryId)
            .collection('payments')
            .doc(widget.payment.id);
        batch.delete(payRef);

        // Cascade soft-delete / void to any linked receipt(s) so Student Portal stays in sync
        try {
          final receiptsSnap = await FirebaseFirestore.instance
              .collection('libraries')
              .doc(widget.libraryId)
              .collection('receipts')
              .where('studentId', isEqualTo: widget.student.id)
              .get();

          final payDate = widget.payment.date;
          for (final rDoc in receiptsSnap.docs) {
            final rData = rDoc.data();
            if (rData['deletedAt'] != null) continue;
            final linkedPaymentId = (rData['paymentId'] ?? '').toString();
            final rAmount = (rData['amount'] as num?)?.toDouble() ?? 0.0;
            final rCreatedRaw = rData['createdAt'];
            DateTime? rDate;
            if (rCreatedRaw is Timestamp) {
              rDate = rCreatedRaw.toDate();
            } else if (rCreatedRaw is String) {
              rDate = DateTime.tryParse(rCreatedRaw);
            }
            final sameDay = rDate != null &&
                rDate.year == payDate.year &&
                rDate.month == payDate.month &&
                rDate.day == payDate.day;

            if (linkedPaymentId == widget.payment.id ||
                rDoc.id == widget.payment.receiptId ||
                (linkedPaymentId.isEmpty && rAmount == widget.payment.amount && sameDay)) {
              batch.update(rDoc.reference, {
                'status': 'voided',
                'deletedAt': now.toIso8601String(),
                'updatedAt': FieldValue.serverTimestamp(),
              });
            }
          }
        } catch (e) {
          debugPrint('[EditPaymentScreen] linked receipt cleanup query failed: $e');
        }

        // Restore due balance on student from live Firestore value (avoid stale widget snapshot)
        final studentRef = FirebaseFirestore.instance
            .collection('libraries')
            .doc(widget.libraryId)
            .collection('students')
            .doc(widget.student.id);
        final wasActivePayment = widget.payment.status != PaymentStatus.voided &&
            widget.payment.status != PaymentStatus.cancelled &&
            widget.payment.status != PaymentStatus.refunded;
        if (wasActivePayment && widget.payment.amount > 0) {
          batch.update(studentRef, {
            'pendingDueBalance': FieldValue.increment(widget.payment.amount),
            'updatedAt': FieldValue.serverTimestamp(),
          });
        } else {
          batch.update(studentRef, {
            'updatedAt': FieldValue.serverTimestamp(),
          });
        }

        await batch.commit();

        if (wasActivePayment && widget.payment.amount > 0) {
          ReceiptRepository.applyRevenueAggregateDelta(
            FirebaseFirestore.instance,
            widget.libraryId,
            amountDelta: -widget.payment.amount,
            paymentsDelta: -1,
            referenceDate: widget.payment.date,
          ).ignore();
        }

        await WalletLedgerService.syncSourceDeletedState(
          libraryId: widget.libraryId,
          studentId: widget.student.id,
          sourceId: widget.payment.id,
          isDeleted: true,
        );
        if (widget.payment.receiptId != null && widget.payment.receiptId!.isNotEmpty) {
          await WalletLedgerService.syncSourceDeletedState(
            libraryId: widget.libraryId,
            studentId: widget.student.id,
            sourceId: widget.payment.receiptId!,
            isDeleted: true,
          );
        }
        if (widget.receiptNumber != null && widget.receiptNumber!.isNotEmpty) {
          await WalletLedgerService.syncSourceDeletedState(
            libraryId: widget.libraryId,
            studentId: widget.student.id,
            sourceId: widget.receiptNumber!,
            isDeleted: true,
          );
        }

        AuditLogger().log(
          action: AuditAction.deleted,
          entityType: AuditEntity.payment,
          libraryId: widget.libraryId,
          entityId: widget.payment.id,
          entityName: widget.student.name,
          summary:
              'Moved ₹${widget.payment.amount.toStringAsFixed(0)} payment for ${widget.student.name} to Recycle Bin',
          details: {
            'studentName': widget.student.name,
            'studentId': widget.student.id,
            'amount': widget.payment.amount,
            'method': widget.payment.method,
            'movedToRecycleBin': true,
          },
        ).ignore();

        if (mounted) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Payment moved to Recycle Bin (available in Receipts & Payments tab).'),
              backgroundColor: Colors.orange,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          setState(() => _isSaving = false);
          AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'payment');
        }
      }
    }
  }

  Widget _buildCard({
    required ThemeData theme,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(icon, color: iconColor, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                    Text(subtitle, style: TextStyle(fontSize: 11.5, color: theme.colorScheme.onSurfaceVariant)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...children,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isPayingCash = _selectedMethod.toLowerCase().contains('cash');
    final isPayingUPI = _selectedMethod.toLowerCase().contains('upi') || _selectedMethod.toLowerCase().contains('qr');
    final isPayingCard = _selectedMethod.toLowerCase().contains('card');
    final isPayingCheque = _selectedMethod.toLowerCase().contains('cheque') || _selectedMethod.toLowerCase().contains('dd');

    final displayReceiptNum = widget.receiptNumber ??
        widget.payment.receiptNumber ??
        (widget.payment.receiptId != null && widget.payment.receiptId!.startsWith('REC-')
            ? widget.payment.receiptId
            : (widget.payment.receiptId != null && widget.payment.receiptId!.length >= 8
                ? '#${widget.payment.receiptId!.substring(0, 8).toUpperCase()}'
                : widget.payment.receiptId));

    return PopScope(
      canPop: context.canPop(),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go(Routes.adminHome);
      },
      child: Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)?.editPaymentTitle ?? 'Edit Payment Details'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline_rounded, color: Colors.red),
            tooltip: 'Move to Recycle Bin',
            onPressed: _isSaving ? null : _deletePaymentToRecycleBin,
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Form(
            key: _formKey,
            child: ListView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
              children: [
                // 1. Student Identity Header Banner
                Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: theme.colorScheme.primary.withValues(alpha: 0.2)),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: theme.colorScheme.primary,
                        child: Text(
                          widget.student.name.isNotEmpty ? widget.student.name[0].toUpperCase() : 'S',
                          style: TextStyle(color: theme.colorScheme.onPrimary, fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.student.name,
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${widget.student.membershipNumber ?? "Student"} • ${widget.student.phone}',
                              style: TextStyle(fontSize: 12.5, color: theme.colorScheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                      if (displayReceiptNum != null)
                        Tooltip(
                          message: 'Receipt #$displayReceiptNum • Tap to copy',
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                Clipboard.setData(ClipboardData(text: displayReceiptNum));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Copied Receipt $displayReceiptNum to clipboard'),
                                    duration: const Duration(seconds: 2),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                              borderRadius: BorderRadius.circular(8),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.surface,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: theme.colorScheme.primary.withValues(alpha: 0.3)),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.03),
                                      blurRadius: 4,
                                      offset: const Offset(0, 1),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.receipt_long_rounded, size: 14, color: theme.colorScheme.primary),
                                    const SizedBox(width: 5),
                                    Text(
                                      'Receipt: $displayReceiptNum',
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.bold,
                                        color: theme.colorScheme.primary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                // 2. Financial Amount & Date Card
                _buildCard(
                  theme: theme,
                  icon: Icons.currency_rupee_rounded,
                  iconColor: const Color(0xFF047857),
                  title: 'Payment Amount & Date',
                  subtitle: 'Amount collected and verified calendar date of payment',
                  children: [
                    // Payment Date Selector
                    InkWell(
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: _selectedDate,
                          firstDate: DateTime(2020),
                          lastDate: DateTime.now().add(const Duration(days: 365)),
                        );
                        if (picked != null) {
                          setState(() => _selectedDate = picked);
                        }
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Payment Date *',
                          prefixIcon: Icon(Icons.calendar_month_rounded),
                          border: OutlineInputBorder(),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              DateFormat('dd MMMM yyyy').format(_selectedDate),
                              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                            ),
                            const Icon(Icons.arrow_drop_down, color: Colors.grey),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Amount Field
                    TextFormField(
                      controller: _amountController,
                      decoration: const InputDecoration(
                        labelText: 'Paid Amount (₹) *',
                        prefixIcon: Icon(Icons.currency_rupee_rounded),
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      onChanged: (_) => setState(() {}),
                      validator: (val) {
                        final p = double.tryParse(val ?? '');
                        if (p == null || p <= 0) return 'Please enter a valid amount';
                        return null;
                      },
                    ),

                    // Dues delta indicator
                    if (_amountDelta.abs() >= 1.0) ...[
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: _amountDelta > 0 ? const Color(0xFFF0FDF4) : const Color(0xFFFEF3C7),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: _amountDelta > 0 ? const Color(0xFF86EFAC) : const Color(0xFFFDE68A),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              _amountDelta > 0 ? Icons.trending_down_rounded : Icons.trending_up_rounded,
                              color: _amountDelta > 0 ? const Color(0xFF15803D) : const Color(0xFFB45309),
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _amountDelta > 0
                                    ? 'Amount increased by ₹${_amountDelta.toStringAsFixed(0)}. Student pending dues will decrease by ₹${_amountDelta.toStringAsFixed(0)}.'
                                    : 'Amount reduced by ₹${(-_amountDelta).toStringAsFixed(0)}. Student pending dues will increase by ₹${(-_amountDelta).toStringAsFixed(0)}.',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: _amountDelta > 0 ? const Color(0xFF15803D) : const Color(0xFFB45309),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 14),

                    // Remaining Due Balance Field
                    TextFormField(
                      controller: _remainingDueController,
                      decoration: const InputDecoration(
                        labelText: 'Remaining Due Balance (₹) (Optional)',
                        prefixIcon: Icon(Icons.pending_actions_rounded),
                        helperText: 'Leave empty or 0 if student has no pending fee dues',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    ),
                  ],
                ),

                // 3. Status & Method Card
                _buildCard(
                  theme: theme,
                  icon: Icons.payment_rounded,
                  iconColor: theme.colorScheme.primary,
                  title: 'Payment Mode & Settlement Status',
                  subtitle: 'Instrument method used and current ledger status',
                  children: [
                    DropdownButtonFormField<PaymentStatus>(
                      initialValue: _selectedStatus,
                      decoration: const InputDecoration(
                        labelText: 'Settlement Status *',
                        prefixIcon: Icon(Icons.check_circle_outline_rounded),
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        const DropdownMenuItem(value: PaymentStatus.paid, child: Text('Paid (Full Settlement)')),
                        const DropdownMenuItem(value: PaymentStatus.partial, child: Text('Partial / Installment')),
                        const DropdownMenuItem(value: PaymentStatus.voided, child: Text('Voided / Cancelled')),
                        const DropdownMenuItem(value: PaymentStatus.refunded, child: Text('Refunded')),
                      ],
                      onChanged: (val) {
                        if (val != null) setState(() => _selectedStatus = val);
                      },
                    ),
                    const SizedBox(height: 14),

                    DropdownButtonFormField<String>(
                      initialValue: _availableMethods.contains(_selectedMethod)
                          ? _selectedMethod
                          : _availableMethods.first,
                      decoration: const InputDecoration(
                        labelText: 'Payment Method *',
                        prefixIcon: Icon(Icons.account_balance_wallet_outlined),
                        border: OutlineInputBorder(),
                      ),
                      items: _availableMethods.map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _selectedMethod = val);
                      },
                    ),
                    const SizedBox(height: 14),

                    if (isPayingCash) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0FDF4),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFF86EFAC)),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.payments_outlined, color: Color(0xFF15803D), size: 20),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Cash Payment: Verified & collected in person at library desk.',
                                style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w500, color: Color(0xFF15803D)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ] else if (isPayingUPI) ...[
                      TextFormField(
                        controller: _refController,
                        decoration: const InputDecoration(
                          labelText: 'UPI Reference / 12-Digit UTR Number *',
                          hintText: 'e.g. 429182910281 or Txn Reference ID',
                          prefixIcon: Icon(Icons.qr_code_2_rounded),
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter UPI reference number' : null,
                      ),
                    ] else if (isPayingCard) ...[
                      TextFormField(
                        controller: _refController,
                        decoration: const InputDecoration(
                          labelText: 'Card Last 4 Digits / POS Auth Code',
                          hintText: 'e.g. 4821 or TXN-9821',
                          prefixIcon: Icon(Icons.credit_card_rounded),
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ] else if (isPayingCheque) ...[
                      TextFormField(
                        controller: _refController,
                        decoration: const InputDecoration(
                          labelText: 'Cheque / DD Number *',
                          hintText: 'e.g. 000492',
                          prefixIcon: Icon(Icons.receipt_rounded),
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter Cheque or DD number' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _bankNameController,
                        decoration: const InputDecoration(
                          labelText: 'Issuing Bank Name & Branch *',
                          hintText: 'e.g. SBI Main Branch',
                          prefixIcon: Icon(Icons.account_balance_rounded),
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter issuing bank name' : null,
                      ),
                    ] else ...[
                      TextFormField(
                        controller: _refController,
                        decoration: const InputDecoration(
                          labelText: 'Transaction Reference / UTR Number',
                          hintText: 'e.g. IMPS/NEFT Ref #',
                          prefixIcon: Icon(Icons.tag_rounded),
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _bankNameController,
                        decoration: const InputDecoration(
                          labelText: 'Bank Name & Branch',
                          hintText: 'e.g. HDFC Bank',
                          prefixIcon: Icon(Icons.account_balance_rounded),
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ],
                ),

                // 4. Notes & Receipt Parity
                _buildCard(
                  theme: theme,
                  icon: Icons.receipt_long_rounded,
                  iconColor: const Color(0xFFD97706),
                  title: 'Remarks & Official Receipt Parity',
                  subtitle: 'Internal notes and automatic synchronization with student invoice',
                  children: [
                    TextFormField(
                      controller: _notesController,
                      decoration: const InputDecoration(
                        labelText: 'Admin Remarks / Notes (Optional)',
                        hintText: 'e.g. Cleared pending dues for October',
                        prefixIcon: Icon(Icons.note_alt_outlined),
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 2,
                    ),
                    if (displayReceiptNum != null) ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () async {
                                final picked = await showDatePicker(
                                  context: context,
                                  initialDate: _receiptValidFrom ?? DateTime.now(),
                                  firstDate: DateTime(2020),
                                  lastDate: DateTime(2032),
                                );
                                if (picked != null && mounted) {
                                  setState(() {
                                    _receiptValidFrom = picked;
                                    _validityDatesEdited = true;
                                  });
                                }
                              },
                              borderRadius: BorderRadius.circular(12),
                              child: InputDecorator(
                                decoration: const InputDecoration(
                                  labelText: 'Plan Start Date',
                                  prefixIcon: Icon(Icons.event_available_rounded, size: 18),
                                  border: OutlineInputBorder(),
                                  contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                ),
                                child: Text(
                                  _receiptValidFrom != null
                                      ? DateFormat('dd MMM yyyy').format(_receiptValidFrom!)
                                      : 'Select',
                                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: InkWell(
                              onTap: () async {
                                final picked = await showDatePicker(
                                  context: context,
                                  initialDate: _receiptValidTo ?? _receiptValidFrom ?? DateTime.now(),
                                  firstDate: _receiptValidFrom ?? DateTime(2020),
                                  lastDate: DateTime(2032),
                                );
                                if (picked != null && mounted) {
                                  setState(() {
                                    _receiptValidTo = picked;
                                    _validityDatesEdited = true;
                                  });
                                }
                              },
                              borderRadius: BorderRadius.circular(12),
                              child: InputDecorator(
                                decoration: const InputDecoration(
                                  labelText: 'Plan End Date',
                                  prefixIcon: Icon(Icons.event_busy_rounded, size: 18),
                                  border: OutlineInputBorder(),
                                  contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                ),
                                child: Text(
                                  _receiptValidTo != null
                                      ? DateFormat('dd MMM yyyy').format(_receiptValidTo!)
                                      : 'Select',
                                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.zero,
                        value: _syncStudentValidity,
                        title: const Text(
                          'Sync validity dates to Student Pass',
                          style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          'Updates student plan start & end dates alongside the receipt.',
                          style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant),
                        ),
                        onChanged: (v) => setState(() {
                          _syncStudentValidity = v;
                          _syncValidityToggledByUser = v;
                        }),
                      ),
                      const SizedBox(height: 8),
                      if (displayReceiptNum.startsWith('DRAFT-')) ...[
                        Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFBEB),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFF59E0B).withValues(alpha: 0.45)),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.info_outline_rounded, size: 16, color: Color(0xFFB45309)),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'This receipt was created with a temporary DRAFT number while offline or during a sync error.',
                                  style: TextStyle(fontSize: 11.5, color: Color(0xFF92400E)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4)),
                        ),
                        child: SwitchListTile.adaptive(
                          contentPadding: EdgeInsets.zero,
                          value: _syncReceipt,
                          title: Text(
                            'Sync changes with Receipt $displayReceiptNum',
                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            _syncReceipt
                                ? 'Updates official PDF receipt amount, date, and status in real-time.'
                                : 'Receipt sync is OFF — only the payment record will be updated.',
                            style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant),
                          ),
                          onChanged: (v) => setState(() => _syncReceipt = v),
                        ),
                      ),
                    ],
                  ],
                ),

                const SizedBox(height: 10),

                if (_inlineError != null) ...[
                  Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF2F2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFEF4444).withValues(alpha: 0.5)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.error_outline_rounded, size: 18, color: Color(0xFFDC2626)),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _inlineError!,
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF991B1B),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                // 5. Save Button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: FilledButton.icon(
                    onPressed: _isSaving ? null : _saveChanges,
                    icon: _isSaving
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                          )
                        : const Icon(Icons.save_rounded, size: 20),
                    label: Text(
                      _isSaving ? 'Saving Changes...' : 'Save Payment Changes',
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    style: FilledButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 2,
                    ),
                  ),
                ),
                SizedBox(height: 80 + MediaQuery.of(context).padding.bottom),
              ],
            ),
          ),
        ),
      ),
    ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:study_library/models/payment_model.dart';
import 'package:study_library/models/plan_model.dart';
import 'package:study_library/models/receipt_model.dart';
import 'package:study_library/features/payments/data/repositories/payment_repository.dart';
import 'package:study_library/features/receipts/data/repositories/receipt_repository.dart';
import 'package:study_library/features/plans/presentation/providers/plan_providers.dart';
import 'package:study_library/core/widgets/validated_text_field.dart';
import 'package:study_library/core/utils/app_validators.dart';
import 'package:study_library/core/utils/app_date_utils.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/core/providers/saas_providers.dart';
import 'package:study_library/services/messaging_hub_service.dart';
import 'package:study_library/services/whatsapp_service.dart';
import 'package:study_library/services/plan_calculator_service.dart';
import 'package:study_library/services/app_notification_service.dart';
import 'package:study_library/models/wallet_transaction_model.dart';
import 'package:study_library/services/wallet_ledger_service.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:study_library/services/ocr_service.dart';
import 'package:study_library/core/utils/error_formatter.dart';
import 'package:study_library/services/upi_ocr_parser.dart';
import 'package:study_library/features/seats/presentation/providers/seat_providers.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:study_library/services/soundbox_service.dart';
import 'package:study_library/services/remote_config_service.dart';
import 'package:study_library/features/expenses/presentation/providers/expense_providers.dart';
import 'package:study_library/features/students/presentation/providers/student_providers.dart';
import 'package:study_library/services/inactivity_lock_service.dart';

class RecordPaymentScreen extends ConsumerStatefulWidget {
  final String studentId;
  final String studentName;
  final String studentPhone;
  final double planPrice;
  final double? pendingDue;
  final DateTime? initialStartDate;
  final DateTime? initialEndDate;
  final bool isRenewalMode;

  const RecordPaymentScreen({
    super.key,
    required this.studentId,
    required this.studentName,
    this.studentPhone = '',
    required this.planPrice,
    this.pendingDue,
    this.initialStartDate,
    this.initialEndDate,
    this.isRenewalMode = false,
  });

  @override
  ConsumerState<RecordPaymentScreen> createState() => _RecordPaymentScreenState();
}

enum PaymentEntryMode { expressCash, advancedBilling }

class _RecordPaymentScreenState extends ConsumerState<RecordPaymentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _totalFeeController = TextEditingController();
  final _referenceController = TextEditingController();
  final _bankNameController = TextEditingController();
  final _notesController = TextEditingController();
  final _customPlanNameController = TextEditingController(text: 'Custom Plan');
  final _dailyRateController = TextEditingController(text: '25');
  final _discountReasonController = TextEditingController();
  bool _isStickyCustomPrice = false;

  PaymentEntryMode _entryMode = PaymentEntryMode.expressCash;
  String _paymentMethod = 'Cash';
  bool _isLoading = false;
  bool _isScanningScreenshot = false;
  bool _isPartialPayment = false;
  bool _generateReceipt = true;
  bool _extendValidity = true;
  final String _validityCycle = 'calendar_month';

  String? _selectedPlanId;
  String? _selectedPlanName;

  // Custom Plan configuration
  int _customDurationDays = 30; // default 30 days
  DateTime? _customStartDate; // if admin overrides start date
  DateTime? _customCustomExpiryDate; // if admin picked a specific date via calendar

  DateTime? _studentPlanStartDate;
  DateTime? _studentPlanEndDate;
  String? _studentMembershipStatus;
  String? _studentSeatId;
  String? _studentSectionId;
  String? _studentPreviousSeatId;
  String? _studentPreviousSectionId;
  String? _studentNotes;
  String? _studentUserId;
  bool _isLoadingStudent = true;
  bool _hasUnpaidCurrentCycle = false;
  bool _currentCycleAlreadyPaid = false;
  String? _paidCycleReceiptNumber;
  DateTime? _paidCycleStart;
  DateTime? _paidCycleEnd;

  double _studentWalletBalance = 0.0;
  double _appliedWalletCredit = 0.0;
  double _customPlanFee = 0.0;

  bool _hasPowerSurcharge = false;
  double _powerSurchargeAmount = 150.0;
  double _sectionPriceModifier = 0.0;
  bool _sectionModifierApplied = false;
  String _sectionTierName = '';

  double _lateFinePerDay = 0.0;
  int _gracePeriodDays = 3;
  bool _lateFineApplied = false;
  double _appliedLateFineAmount = 0.0;

  int get _overdueDaysBeyondGrace {
    final end = _studentPlanEndDate;
    if (end == null) return 0;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final expiry = DateTime(end.year, end.month, end.day);
    final diff = today.difference(expiry).inDays;
    if (diff <= _gracePeriodDays) return 0;
    return diff - _gracePeriodDays;
  }

  double get _suggestedLateFine {
    if (_lateFinePerDay <= 0 || _overdueDaysBeyondGrace <= 0) return 0.0;
    return _lateFinePerDay * _overdueDaysBeyondGrace;
  }

  void _toggleLateFine(bool apply) {
    final fine = apply ? _suggestedLateFine : _appliedLateFineAmount;
    if (fine <= 0 && apply) return;
    setState(() {
      _lateFineApplied = apply;
      final currentTotal = double.tryParse(_totalFeeController.text) ?? _effectiveTotalFee;
      final newTotal = apply
          ? (currentTotal + fine)
          : (currentTotal - _appliedLateFineAmount).clamp(0.0, double.infinity);
      _appliedLateFineAmount = apply ? fine : 0.0;
      _totalFeeController.text = newTotal.round().toString();
      if (!_isPartialPayment) {
        _amountController.text = newTotal.round().toString();
      }
    });
  }

  List<String> _paymentMethods = ['Cash', 'UPI / QR', 'Debit / Credit Card', 'Bank Transfer', 'Cheque / DD'];

  double get _effectiveTotalFee {
    final parsed = double.tryParse(_totalFeeController.text);
    if (parsed != null && parsed > 0) return parsed;
    if (_selectedPlanId == 'custom') {
      final amountParsed = double.tryParse(_amountController.text);
      if (amountParsed != null && amountParsed > 0) return amountParsed;
    }
    if (widget.pendingDue != null && widget.pendingDue! > 0) return widget.pendingDue!;
    return widget.planPrice;
  }

  double get _payingAmount => double.tryParse(_amountController.text) ?? 0.0;

  double get _netPayableAfterWallet =>
      (_effectiveTotalFee - _appliedWalletCredit).clamp(0.0, 99999.0);

  double get _calculatedRemainingDue {
    final diff = _effectiveTotalFee - _payingAmount - _appliedWalletCredit;
    return diff > 0 ? diff : 0.0;
  }

  void _syncAmountForTotal(double newTotal) {
    if (_studentWalletBalance > 0 && _appliedWalletCredit > 0) {
      _appliedWalletCredit = _studentWalletBalance.clamp(0.0, newTotal);
    }
    if (!_isPartialPayment) {
      final net = (newTotal - _appliedWalletCredit).clamp(0.0, 99999.0);
      _amountController.text = net.round().toString();
    }
  }

  void _togglePowerSurcharge(bool enabled) {
    setState(() {
      _hasPowerSurcharge = enabled;
      final currentTotal = double.tryParse(_totalFeeController.text) ?? widget.planPrice;
      final newTotal = enabled
          ? (currentTotal + _powerSurchargeAmount)
          : (currentTotal - _powerSurchargeAmount).clamp(0.0, double.infinity);
      _totalFeeController.text = newTotal.round().toString();
      _syncAmountForTotal(newTotal);
    });
  }

  @override
  void initState() {
    super.initState();
    final initialTotal = (widget.pendingDue != null && widget.pendingDue! > 0)
        ? widget.pendingDue!
        : widget.planPrice;
    _totalFeeController.text = initialTotal > 0 ? initialTotal.toStringAsFixed(0) : '';
    _amountController.text = initialTotal > 0 ? initialTotal.toStringAsFixed(0) : '';
    if (widget.initialStartDate != null) {
      _customStartDate = widget.initialStartDate;
    }
    if (widget.initialEndDate != null) {
      _customCustomExpiryDate = widget.initialEndDate;
    }
    // If explicit start/end dates are provided, payment is for this configured cycle
    if (widget.initialStartDate != null || widget.initialEndDate != null) {
      _extendValidity = false;
    }
    _loadPaymentMethods();
    _loadStudentDetails();
  }

  String get _effectiveLibraryId {
    final raw = ref.read(currentLibraryIdProvider);
    return (raw != null && raw.isNotEmpty) ? raw : RemoteConfigService.defaultLibraryId;
  }

  Future<void> _loadStudentDetails() async {
    try {
      final libraryId = _effectiveLibraryId;
      if (libraryId.isEmpty) return;

      final doc = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('students')
          .doc(widget.studentId)
          .get();

      if (doc.exists && mounted) {
        final data = doc.data()!;
        final startRaw = data['planStartDate'];
        final endRaw = data['planEndDate'];
        final pId = data['planId'] as String?;
        final status = data['membershipStatus'] as String?;

        DateTime? start;
        if (startRaw is Timestamp) {
          start = startRaw.toDate();
        } else if (startRaw is String) {
          start = DateTime.tryParse(startRaw);
        }

        DateTime? end;
        if (endRaw is Timestamp) {
          end = endRaw.toDate();
        } else if (endRaw is String) {
          end = DateTime.tryParse(endRaw);
        }

        final due = (data['pendingDueBalance'] as num?)?.toDouble() ?? 0.0;
        final hasActivePlanDue = due > 0 && end != null && end.isAfter(DateTime.now().subtract(const Duration(days: 30)));
        final resolvedUid = (data['userId'] ?? data['studentUserId'] ?? '').toString().trim();
        bool hasUnpaidCurrentCycle = false;
        if (!widget.isRenewalMode &&
            start != null &&
            end != null &&
            widget.initialStartDate == null &&
            widget.initialEndDate == null) {
          try {
            final libRef = FirebaseFirestore.instance.collection('libraries').doc(libraryId);
            final paySnap = await libRef
                .collection('payments')
                .where('studentId', isEqualTo: widget.studentId)
                .get();
            var hasAnyValidPayment = paySnap.docs.any((d) {
              final st = (d.data()['status'] as String? ?? 'paid').toLowerCase();
              final amt = (d.data()['amount'] as num?)?.toDouble() ?? 0.0;
              return amt > 0 && st != 'voided' && st != 'cancelled' && st != 'refunded';
            });
            if (!hasAnyValidPayment && resolvedUid.isNotEmpty && resolvedUid != widget.studentId) {
              final uidPaySnap = await libRef
                  .collection('payments')
                  .where('studentUserId', isEqualTo: resolvedUid)
                  .get();
              hasAnyValidPayment = uidPaySnap.docs.any((d) {
                final st = (d.data()['status'] as String? ?? 'paid').toLowerCase();
                final amt = (d.data()['amount'] as num?)?.toDouble() ?? 0.0;
                return amt > 0 && st != 'voided' && st != 'cancelled' && st != 'refunded';
              });
            }
            if (!hasAnyValidPayment) {
              hasUnpaidCurrentCycle = true;
            } else {
              final recSnap = await libRef
                  .collection('receipts')
                  .where('studentId', isEqualTo: widget.studentId)
                  .get();
              final recDocs = [...recSnap.docs];
              if (resolvedUid.isNotEmpty && resolvedUid != widget.studentId) {
                final uidRecSnap = await libRef
                    .collection('receipts')
                    .where('studentUserId', isEqualTo: resolvedUid)
                    .get();
                recDocs.addAll(uidRecSnap.docs);
              }
              final cycleStartDay = DateTime(start.year, start.month, start.day);
              final cycleEndDay = DateTime(end.year, end.month, end.day);
              final hasReceiptCoveringCycle = recDocs.any((d) {
                final rd = d.data();
                final rst = (rd['status'] as String? ?? 'active').toLowerCase();
                if (rst == 'voided' || rst == 'cancelled' || rst == 'refunded') return false;
                final vfRaw = rd['validFrom'];
                final vtRaw = rd['validTo'];
                DateTime? vf;
                DateTime? vt;
                if (vfRaw is Timestamp) {
                  vf = vfRaw.toDate();
                } else if (vfRaw is String) {
                  vf = DateTime.tryParse(vfRaw);
                }
                if (vtRaw is Timestamp) {
                  vt = vtRaw.toDate();
                } else if (vtRaw is String) {
                  vt = DateTime.tryParse(vtRaw);
                }
                if (vf == null || vt == null) return false;
                final rStart = DateTime(vf.year, vf.month, vf.day);
                final rEnd = DateTime(vt.year, vt.month, vt.day);
                // Overlap check: receipt covers at least part of the current plan cycle
                return !rEnd.isBefore(cycleStartDay) && !rStart.isAfter(cycleEndDay);
              });
              if (!hasReceiptCoveringCycle) {
                hasUnpaidCurrentCycle = true;
              }
            }
          } catch (_) {
            // Keep graceful fallback if payment/receipt lookup fails offline
          }
        }
        final seatId = data['seatId'] as String?;
        final sectionId = data['sectionId'] as String?;
        final prevSeatId = data['previousSeatId'] as String?;
        final prevSectionId = data['previousSectionId'] as String?;

        setState(() {
          _studentPlanStartDate = start;
          _studentPlanEndDate = end;
          _selectedPlanId = pId;
          _studentMembershipStatus = status;
          _studentSeatId = seatId;
          _studentSectionId = sectionId;
          _studentPreviousSeatId = prevSeatId;
          _studentPreviousSectionId = prevSectionId;
          _studentNotes = data['notes'] as String?;
          _studentUserId = (data['userId'] ?? data['studentUserId']) as String?;
          if (data['customPlanName'] != null) {
            _customPlanNameController.text = data['customPlanName'] as String;
            _selectedPlanName = data['customPlanName'] as String;
          }
          if (data['customPlanFee'] != null) {
            final rawFee = data['customPlanFee'];
            final cFee = rawFee is num ? rawFee.toDouble() : (double.tryParse(rawFee.toString()) ?? 0.0);
            _customPlanFee = cFee;
            if ((pId == 'custom' || data['isStickyCustomPrice'] == true) &&
                cFee > 0 &&
                (_totalFeeController.text.isEmpty || _totalFeeController.text == '0')) {
              _totalFeeController.text = cFee.toStringAsFixed(0);
              if (!_isPartialPayment) _amountController.text = cFee.toStringAsFixed(0);
            }
          }
          if (data['hasPowerSurcharge'] == true) {
            _hasPowerSurcharge = true;
            if (data['powerSurchargeAmount'] != null) {
              final rawPower = data['powerSurchargeAmount'];
              _powerSurchargeAmount = rawPower is num ? rawPower.toDouble() : (double.tryParse(rawPower.toString()) ?? 0.0);
            }
          }
          if (data['isStickyCustomPrice'] == true) {
            _isStickyCustomPrice = true;
          }
          if (data['customDiscountReason'] != null) {
            _discountReasonController.text = data['customDiscountReason'].toString();
          }
          if (data['walletBalance'] != null) {
            final rawWallet = data['walletBalance'];
            _studentWalletBalance = rawWallet is num ? rawWallet.toDouble() : (double.tryParse(rawWallet.toString()) ?? 0.0);
            if (_studentWalletBalance > 0 && _appliedWalletCredit == 0) {
              final total = _effectiveTotalFee;
              if (total > 0) {
                _appliedWalletCredit = _studentWalletBalance.clamp(0.0, total);
                final netPayable = (total - _appliedWalletCredit).clamp(0.0, 99999.0);
                _amountController.text = netPayable.toStringAsFixed(0);
              }
            }
          }
          _hasUnpaidCurrentCycle = hasUnpaidCurrentCycle;
          if (!widget.isRenewalMode && (hasActivePlanDue || hasUnpaidCurrentCycle)) {
            _extendValidity = false; // Paying current plan due / unpaid cycle does not advance expiry
          }
          if (widget.initialStartDate != null) {
            _customStartDate = widget.initialStartDate;
          } else if (_customStartDate == null && start != null && !_extendValidity) {
            _customStartDate = start;
          }
          if (widget.initialEndDate != null) {
            _customCustomExpiryDate = widget.initialEndDate;
          } else if (_customCustomExpiryDate == null && end != null && !_extendValidity) {
            _customCustomExpiryDate = end;
          }
          _isLoadingStudent = false;
        });

        // Smart Receipt Overlap Check: detect if the student's current cycle
        // (e.g. 01 Dec - 31 Dec) already has a settled active receipt. Applies to
        // both Clear Due (deleted later receipt leaving pendingDueBalance) and
        // Renew Plan so renewals never overlap or duplicate an already-paid cycle.
        if (start != null && end != null) {
          try {
            final receiptsSnap = await FirebaseFirestore.instance
                .collection('libraries')
                .doc(libraryId)
                .collection('receipts')
                .where('studentId', isEqualTo: widget.studentId)
                .limit(25)
                .get()
                .timeout(const Duration(seconds: 8));

            final targetStartDay = DateTime(start.year, start.month, start.day);
            final targetEndDay = DateTime(end.year, end.month, end.day);

            for (final rDoc in receiptsSnap.docs) {
              final rData = rDoc.data();
              if (rData['deletedAt'] != null) continue;
              final rStatus = (rData['status'] ?? 'active').toString().toLowerCase();
              if (rStatus == 'voided' || rStatus == 'cancelled') continue;
              final rRemDue = (rData['remainingDue'] as num?)?.toDouble() ?? 0.0;
              if (rRemDue > 0) continue;

              DateTime? rFrom;
              final rFromRaw = rData['validFrom'];
              if (rFromRaw is Timestamp) {
                rFrom = rFromRaw.toDate();
              } else if (rFromRaw is String) {
                rFrom = DateTime.tryParse(rFromRaw);
              }
              DateTime? rTo;
              final rToRaw = rData['validTo'];
              if (rToRaw is Timestamp) {
                rTo = rToRaw.toDate();
              } else if (rToRaw is String) {
                rTo = DateTime.tryParse(rToRaw);
              }
              if (rFrom == null || rTo == null) continue;

              final rFromDay = DateTime(rFrom.year, rFrom.month, rFrom.day);
              final rToDay = DateTime(rTo.year, rTo.month, rTo.day);

              final coversCurrentCycle =
                  !rFromDay.isAfter(targetStartDay.add(const Duration(days: 1))) &&
                  !rToDay.isBefore(targetEndDay.subtract(const Duration(days: 1)));

              if (coversCurrentCycle && mounted) {
                final recNum = (rData['receiptNumber'] ?? '').toString().trim();
                setState(() {
                  _currentCycleAlreadyPaid = true;
                  _paidCycleReceiptNumber = recNum.isNotEmpty ? recNum : null;
                  _paidCycleStart = rFromDay;
                  _paidCycleEnd = rToDay;
                  _extendValidity = true;
                  _customStartDate = null;
                  _customCustomExpiryDate = null;
                });
                break;
              }
            }
          } catch (_) {
            // Non-blocking best-effort overlap check
          }
        }

        if (sectionId != null && sectionId.isNotEmpty) {
          try {
            final secDoc = await FirebaseFirestore.instance
                .collection('libraries')
                .doc(libraryId)
                .collection('sections')
                .doc(sectionId)
                .get();
            if (secDoc.exists && mounted && secDoc.data() != null) {
              final mod = (secDoc.data()!['priceModifier'] as num?)?.toDouble() ?? 0.0;
              final secName = secDoc.data()!['name']?.toString() ?? 'Section';
              if (mod != 0) {
                setState(() {
                  _sectionPriceModifier = mod;
                  _sectionTierName = secName;
                });
              }
            }
          } catch (e) {
            if (kDebugMode) debugPrint('[RecordPayment] section modifier load note: $e');
          }
        }
      }
    } catch (_) {
      if (mounted) setState(() => _isLoadingStudent = false);
    }
  }

  void _showEditAppliedWalletDialog() {
    final maxAllowed = _effectiveTotalFee > 0
        ? _studentWalletBalance.clamp(0.0, _effectiveTotalFee)
        : _studentWalletBalance;
    final ctrl = TextEditingController(text: _appliedWalletCredit.toStringAsFixed(0));

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Adjust Wallet Credit to Use', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Available Wallet: ₹${_studentWalletBalance.toStringAsFixed(0)} • Max usable on this bill: ₹${maxAllowed.toStringAsFixed(0)}',
              style: TextStyle(fontSize: 12.5, color: Theme.of(ctx).colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: ctrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Wallet Credit to Apply (₹)',
                prefixText: '₹ ',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _appliedWalletCredit = 0.0;
                _amountController.text = _effectiveTotalFee.clamp(0.0, 99999.0).toStringAsFixed(0);
              });
              Navigator.pop(ctx);
            },
            child: const Text('Don\'t Use (₹0)'),
          ),
          FilledButton(
            onPressed: () {
              final raw = double.tryParse(ctrl.text.trim()) ?? 0.0;
              final clamped = raw.clamp(0.0, maxAllowed);
              setState(() {
                _appliedWalletCredit = clamped;
                final netPayable = (_effectiveTotalFee - _appliedWalletCredit).clamp(0.0, 99999.0);
                _amountController.text = netPayable.toStringAsFixed(0);
              });
              Navigator.pop(ctx);
            },
            child: const Text('Apply'),
          ),
        ],
      ),
    );
  }

  void _applyWalletCredit() {
    if (_studentWalletBalance <= 0) return;
    setState(() {
      final total = _effectiveTotalFee;
      if (total <= 0) return;
      _appliedWalletCredit = _studentWalletBalance.clamp(0.0, total);
      final netPayable = (total - _appliedWalletCredit).clamp(0.0, 99999.0);
      _amountController.text = netPayable.toStringAsFixed(0);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Applied ₹${_appliedWalletCredit.toStringAsFixed(0)} unused proration credit to this renewal.'),
          backgroundColor: const Color(0xFF16A34A),
          behavior: SnackBarBehavior.floating,
        ),
      );
    });
  }

  Future<void> _loadPaymentMethods() async {
    try {
      final libraryId = _effectiveLibraryId;
      if (libraryId.isEmpty) return;

      final doc = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('settings')
          .doc('payment_methods')
          .get();

      if (doc.exists && mounted) {
        final rawData = doc.data();
        final policies = rawData?['policies'] as Map<String, dynamic>?;
        final configuredFine = (policies?['lateFinePerDay'] as num?)?.toDouble() ?? 0.0;
        final configuredPower = (policies?['powerSurchargeAmount'] as num?)?.toDouble();
        final fallbackGrace = (policies?['gracePeriodDays'] as num?)?.toInt();

        int resolvedGrace = fallbackGrace ?? _gracePeriodDays;
        try {
          final graceDoc = await FirebaseFirestore.instance
              .collection('libraries')
              .doc(libraryId)
              .collection('settings')
              .doc('grace_period')
              .get();
          if (graceDoc.exists && graceDoc.data() != null) {
            resolvedGrace = AppDateUtils.resolveGraceDays(
              graceDoc.data(),
              fallback: resolvedGrace,
            );
          }
        } catch (e) {
          if (kDebugMode) debugPrint('[RecordPayment] payment method config note: $e');
        }

        final data = rawData?['methods'] as List<dynamic>?;
        if (mounted) {
          setState(() {
            _lateFinePerDay = configuredFine;
            _gracePeriodDays = resolvedGrace;
            if (configuredPower != null && configuredPower >= 0) {
              _powerSurchargeAmount = configuredPower;
            }
            if (data != null && data.isNotEmpty) {
              final methods = data
                  .cast<Map<String, dynamic>>()
                  .where((m) => m['active'] as bool? ?? true)
                  .map((m) => m['name'] as String? ?? '')
                  .where((name) => name.isNotEmpty)
                  .toList();
              if (methods.isNotEmpty) {
                _paymentMethods = methods;
                if (!_paymentMethods.contains(_paymentMethod)) {
                  _paymentMethod = methods.first;
                }
              }
            }
          });
        }
      }
    } catch (_) { /* intentionally silent */ }
  }

  Future<void> _scanUpiScreenshot() async {
    final picker = ImagePicker();
    final picked = await showModalBottomSheet<XFile?>(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Select UPI Payment Screenshot', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(Icons.photo_library_rounded, color: Colors.blue),
                title: const Text('Choose from Gallery'),
                subtitle: const Text('Pick screenshot sent by student on WhatsApp/Email'),
                onTap: () async {
                  InactivityLockService.setExternalDialogActive(true);
                  try {
                    final file = await picker.pickImage(source: ImageSource.gallery, maxWidth: 1600);
                    if (ctx.mounted) Navigator.pop(ctx, file);
                  } finally {
                    InactivityLockService.setExternalDialogActive(false);
                    InactivityLockService.recordInteraction();
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt_rounded, color: Colors.green),
                title: const Text('Take Photo with Camera'),
                subtitle: const Text('Photograph student phone screen at counter'),
                onTap: () async {
                  InactivityLockService.setExternalDialogActive(true);
                  try {
                    final file = await picker.pickImage(source: ImageSource.camera, maxWidth: 1600);
                    if (ctx.mounted) Navigator.pop(ctx, file);
                  } finally {
                    InactivityLockService.setExternalDialogActive(false);
                    InactivityLockService.recordInteraction();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );

    if (picked == null || !mounted) return;

    setState(() => _isScanningScreenshot = true);
    try {
      final bytes = await picked.readAsBytes();
      final ocrService = OcrService();
      final rawText = await ocrService.processImageBytes(bytes);
      final result = UpiPaymentOcrParser.parse(rawText);

      if (!mounted) return;

      if (result.hasValidData) {
        if (result.utr != null && result.utr!.isNotEmpty) {
          _referenceController.text = result.utr!;
        }
        if (result.amount != null && result.amount! > 0) {
          _amountController.text = result.amount!.toStringAsFixed(0);
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Extracted from ${result.appName ?? "Screenshot"}: '
                    '${result.utr != null ? "UTR ${result.utr} " : ""}'
                    '${result.amount != null ? "(₹${result.amount!.toStringAsFixed(0)})" : ""}',
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.green.shade700,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not find 12-digit UTR or amount in screenshot. Please verify or enter manually.'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'camera');
      }
    } finally {
      if (mounted) setState(() => _isScanningScreenshot = false);
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    _totalFeeController.dispose();
    _referenceController.dispose();
    _bankNameController.dispose();
    _notesController.dispose();
    _customPlanNameController.dispose();
    _dailyRateController.dispose();
    _discountReasonController.dispose();
    super.dispose();
  }

  DateTime _getEffectiveStartDate() {
    if (_customStartDate != null) {
      return _customStartDate!;
    }
    if (!_extendValidity && widget.initialStartDate != null) {
      return widget.initialStartDate!;
    }
    if (!_extendValidity && _studentPlanStartDate != null) {
      return _studentPlanStartDate!;
    }
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    if (_studentPlanEndDate == null) return today;

    // Model A: Strict Continuous Coverage / Fixed Calendar Cycle
    // When renewing an active plan, renewing during grace, or renewing within 30 days of expiry,
    // the new cycle strictly starts the day after previous plan expiry (_studentPlanEndDate + 1 day).
    // This ensures the desk occupied during grace is accounted for and the monthly cycle does not drift.
    final daysSinceExpiry = today.difference(DateTime(_studentPlanEndDate!.year, _studentPlanEndDate!.month, _studentPlanEndDate!.day)).inDays;
    final isContinuityEligible = _studentPlanEndDate!.isAfter(now) ||
        _studentMembershipStatus == 'grace' ||
        daysSinceExpiry <= 30;

    if (isContinuityEligible) {
      return DateTime(
        _studentPlanEndDate!.year,
        _studentPlanEndDate!.month,
        _studentPlanEndDate!.day + 1,
      );
    }

    // Long-lapsed (> 30 days) rejoin starts from today
    return today;
  }

  DateTime _calculateNewExpiryDate(List<PlanModel> plans) {
    if (_customCustomExpiryDate != null) {
      return _customCustomExpiryDate!;
    }
    if (!_extendValidity && widget.initialEndDate != null) {
      return widget.initialEndDate!;
    }
    if (!_extendValidity && _studentPlanEndDate != null) {
      return _studentPlanEndDate!;
    }

    final effectiveStart = _getEffectiveStartDate();

    if (_selectedPlanId != null && _selectedPlanId != 'custom') {
      final matching = plans.where((p) => p.id == _selectedPlanId);
      if (matching.isNotEmpty) {
        final plan = matching.first;
        final smartCalc = PlanCalculatorService.calculateSmartPlan(
          plan: plan,
          fromDate: effectiveStart,
        );
        return smartCalc.endDate;
      }
    }

    // Custom Plan Date Calculation: strictly capped at current month end
    final nextMonthFirst = DateTime(effectiveStart.year, effectiveStart.month + 1, 1);
    final monthEnd = DateTime(nextMonthFirst.year, nextMonthFirst.month, 0, 23, 59, 59, 999);

    if (_customDurationDays > 0) {
      final target = DateTime(
        effectiveStart.year,
        effectiveStart.month,
        effectiveStart.day + _customDurationDays - 1,
        23, 59, 59, 999,
      );
      return target.isBefore(monthEnd) ? target : monthEnd;
    }

    // Snap to current calendar month end if duration is 0
    return monthEnd;
  }

  int _calculateCustomDays(List<PlanModel> plans) {
    final start = _getEffectiveStartDate();
    final end = _calculateNewExpiryDate(plans);
    final startDay = DateTime(start.year, start.month, start.day);
    final endDay = DateTime(end.year, end.month, end.day);
    return (endDay.difference(startDay).inDays + 1).clamp(1, 1000);
  }

  void _recalculateCustomFeeFromDailyRate(List<PlanModel> plans) {
    double dailyRate = double.tryParse(_dailyRateController.text) ?? 0.0;
    if (_selectedPlanId != null && _selectedPlanId != 'custom') {
      final matching = plans.where((p) => p.id == _selectedPlanId);
      if (matching.isNotEmpty) {
        final plan = matching.first;
        final standardDays = PlanCalculatorService.getStandardCycleDays(plan);
        if (standardDays > 0) {
          dailyRate = plan.price / standardDays;
          _dailyRateController.text = dailyRate.toStringAsFixed(1);
        }
      }
    }
    final days = _calculateCustomDays(plans);
    if (dailyRate > 0 && days > 0) {
      final total = (days * dailyRate).roundToDouble();
      _totalFeeController.text = total.toStringAsFixed(0);
      if (!_isPartialPayment) {
        _amountController.text = total.toStringAsFixed(0);
      }
    }
  }

  void _recalculateDailyRateFromTotalFee(List<PlanModel> plans) {
    final total = double.tryParse(_totalFeeController.text) ?? 0.0;
    final days = _calculateCustomDays(plans);
    if (total > 0 && days > 0) {
      final dailyRate = total / days;
      _dailyRateController.text = dailyRate.toStringAsFixed(1);
    }
  }

  void _save(List<PlanModel> plans) async {
    if (_isLoading) return; // L2 FIX: Prevent concurrent/duplicate executions
    if (!_formKey.currentState!.validate()) return;
    final gateMsg = SaasQuotaGuard.checkWriteAllowed(
      license: ref.read(saasLicenseProvider),
      lib: ref.read(currentLibraryProvider).value,
    );
    if (gateMsg != null) {
      if (mounted) showSaasGateSnack(context, gateMsg);
      return;
    }

    setState(() => _isLoading = true);
    bool paymentSavedToLedger = false;
    String? savedReceiptId;
    String savedReceiptNumber = '';
    String activeStep = 'validate_and_check_duplicates';
    try {
      final amount = _payingAmount;
      // L5 FIX: Disallow zero, negative, or unreasonable payment amounts
      if (amount <= 0 || amount > 99999) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Payment amount must be between ₹1 and ₹99,999.')),
          );
        }
        setState(() => _isLoading = false);
        return;
      }
      final totalFee = _effectiveTotalFee;
      // Auto-detect partial payment: if paid amount < total fee, automatically preserve remaining due!
      final remainingDue = (_isPartialPayment || _calculatedRemainingDue > 0)
          ? _calculatedRemainingDue
          : 0.0;
      final bool isPartial = remainingDue > 0;

      final repo = ref.read(paymentRepositoryProvider);
      final libraryId = _effectiveLibraryId;

      // 1. Duplicate check (amount within 5 mins)
      final isDup = await repo
          .checkDuplicatePayment(libraryId, widget.studentId, amount)
          .timeout(const Duration(seconds: 15), onTimeout: () => false);
      if (!mounted) return;
      if (isDup) {
        final confirm = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Duplicate Payment Warning'),
            content: const Text('A similar payment was recorded recently. Continue anyway?'),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
              FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Continue')),
            ],
          ),
        );
        if (confirm != true) {
          setState(() => _isLoading = false);
          return;
        }
      }

      // 1b. Duplicate UTR / Transaction Reference check across library
      final refNum = _referenceController.text.trim();
      if (refNum.isNotEmpty && refNum.length >= 6) {
        final dupPayment = await repo
            .findDuplicateUtr(libraryId, refNum)
            .timeout(const Duration(seconds: 15), onTimeout: () => null);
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
                'Transaction reference "$refNum" was already recorded on $dateStr '
                'for another payment (${dupPayment.receiptNumber != null ? "Receipt #${dupPayment.receiptNumber}, " : ""}₹${dupPayment.amount.toStringAsFixed(0)}).\n\n'
                'Are you sure you want to proceed with this duplicate reference?',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: const Text('Cancel & Re-check'),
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
            setState(() => _isLoading = false);
            return;
          }
        }
      }

      // 2. Resolve validity dates (Continuous queueing if renewing in advance, like Jio)
      final now = DateTime.now();
      final isAdvance = _extendValidity && _studentPlanEndDate != null && _studentPlanEndDate!.isAfter(now);
      DateTime validFrom = _customStartDate ?? _studentPlanStartDate ?? now;
      DateTime validTo = _customCustomExpiryDate ?? _studentPlanEndDate ?? now;

      SmartPlanCalculation? activeSmartCalc;
      if (_extendValidity) {
        validFrom = _getEffectiveStartDate();
        validTo = _calculateNewExpiryDate(plans);

        if (_selectedPlanId != null && _selectedPlanId != 'custom' && _validityCycle == 'calendar_month') {
          final matching = plans.where((p) => p.id == _selectedPlanId);
          if (matching.isNotEmpty) {
            activeSmartCalc = PlanCalculatorService.calculateSmartPlan(
              plan: matching.first,
              fromDate: validFrom,
            );
          }
        }
      } else if (_customCustomExpiryDate != null &&
          _customStartDate == null &&
          _studentPlanEndDate != null &&
          _customCustomExpiryDate!.isAfter(_studentPlanEndDate!)) {
        // Prevent 2-month receipt span (e.g. 01 Dec -> 31 Jan) when admin picks
        // next month's expiry while _extendValidity was auto-disabled for dues.
        validFrom = DateTime(
          _studentPlanEndDate!.year,
          _studentPlanEndDate!.month,
          _studentPlanEndDate!.day + 1,
        );
      }

      // Compute clean, customer-facing plan name (custom or catalog)
      final effectivePlanName = (_selectedPlanId == 'custom')
          ? (_customPlanNameController.text.trim().isNotEmpty
              ? _customPlanNameController.text.trim()
              : 'Custom Plan')
          : (_selectedPlanName ?? 'Standard Plan');

      // 3. Atomically Generate Official Receipt (if enabled)
      activeStep = 'receipt_generation';
      String? createdReceiptId;
      final dynamicLibPrefix = ref.read(currentLibraryProvider).value?.membershipPrefix.trim() ?? '';
      final fallbackPrefix = dynamicLibPrefix.isNotEmpty ? dynamicLibPrefix.toUpperCase() : 'REC';
      String receiptNumber = '$fallbackPrefix-${DateTime.now().year}-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
      if (_generateReceipt) {
        final receiptRepo = ReceiptRepository();
        receiptNumber = await receiptRepo
            .getNextReceiptNumber(libraryId)
            .timeout(const Duration(seconds: 15));

        final currentLib = ref.read(currentLibraryProvider).value;
        final gst = ReceiptRepository.calculateGstBreakdown(
          amount: amount,
          isGstBilling: currentLib?.enableGstBilling == true,
          gstRate: currentLib?.effectiveGstRate ?? 18.0,
          sacCode: currentLib?.effectiveSacCode ?? '999293',
          gstin: currentLib?.effectiveGstin ?? '',
        );

        final newReceipt = ReceiptModel(
          id: '',
          libraryId: libraryId,
          receiptNumber: receiptNumber,
          studentId: widget.studentId,
          studentUserId: _studentUserId,
          planId: _selectedPlanId ?? 'custom',
          amount: amount,
          totalFee: totalFee,
          paidAmount: amount,
          remainingDue: remainingDue,
          installmentNumber: isPartial ? 1 : null,
          paymentMethod: _paymentMethod,
          validFrom: validFrom,
          validTo: validTo,
          isGstInvoice: gst.isGstInvoice,
          gstin: gst.gstin.isNotEmpty ? gst.gstin : null,
          sacCode: gst.isGstInvoice ? gst.sacCode : null,
          gstRate: gst.isGstInvoice ? gst.gstRate : null,
          taxableAmount: gst.taxableAmount,
          cgstAmount: gst.cgstAmount,
          sgstAmount: gst.sgstAmount,
          customFields: {
            if (_referenceController.text.trim().isNotEmpty) 'reference': _referenceController.text.trim(),
            if (_bankNameController.text.trim().isNotEmpty) 'bankName': _bankNameController.text.trim(),
            if (_notesController.text.trim().isNotEmpty) 'notes': _notesController.text.trim(),
            if (isPartial) 'isInstalment': true,
            if (_appliedWalletCredit > 0) 'walletCreditApplied': _appliedWalletCredit,
            'planName': effectivePlanName,
            if (gst.isGstInvoice) ...{
              'isGstInvoice': true,
              'gstin': gst.gstin,
              'sacCode': gst.sacCode,
              'taxableAmount': gst.taxableAmount,
              'cgstAmount': gst.cgstAmount,
              'sgstAmount': gst.sgstAmount,
              'gstRate': gst.gstRate,
            },
            if (_selectedPlanId == 'custom') ...{
              'isCustomPlan': true,
              'customDailyRate': double.tryParse(_dailyRateController.text) ?? 25.0,
              'customDurationDays': _calculateCustomDays(plans),
              'pricingFormula': '${_calculateCustomDays(plans)} days × ₹${_dailyRateController.text}/day',
            },
            if (isAdvance) 'isAdvanceRenewal': true,
            if (isAdvance) 'advanceCycle': '${DateFormat('dd MMM yyyy').format(validFrom)} to ${DateFormat('dd MMM yyyy').format(validTo)}',
            if (activeSmartCalc != null && activeSmartCalc.isProrated) ...{
              'isProrated': true,
              'proratedDays': activeSmartCalc.daysRemaining,
              'fullCatalogPrice': activeSmartCalc.fullPrice,
            },
            if (_hasPowerSurcharge) 'powerSurcharge': _powerSurchargeAmount,
          },
          status: ReceiptStatus.active,
          createdAt: DateTime.now(),
        );

        createdReceiptId = await receiptRepo
            .generateReceipt(
              libraryId,
              newReceipt,
              recordMatchingPayment: false,
            )
            .timeout(const Duration(seconds: 15));
        savedReceiptId = createdReceiptId;
        savedReceiptNumber = receiptNumber;
      }

      // 4. Save Payment Record linked to receipt
      activeStep = 'record_payment';
      String? paymentNotes;
      if (isAdvance) {
        paymentNotes = '${_notesController.text.trim().isNotEmpty ? "${_notesController.text.trim()} • " : ""}⚡ Advance Plan Renewal: ${DateFormat('dd MMM yyyy').format(validFrom)} – ${DateFormat('dd MMM yyyy').format(validTo)}';
      } else if (activeSmartCalc != null && activeSmartCalc.isProrated) {
        paymentNotes = '${_notesController.text.trim().isNotEmpty ? "${_notesController.text.trim()} • " : ""}⚡ Fair Mid-Cycle Prorated (${activeSmartCalc.daysRemaining}d rate to ${DateFormat('dd MMM yyyy').format(validTo)})';
      } else if (_selectedPlanId == 'custom') {
        paymentNotes = '${_notesController.text.trim().isNotEmpty ? "${_notesController.text.trim()} • " : ""}✨ $effectivePlanName (${_calculateCustomDays(plans)}d @ ₹${_dailyRateController.text}/day)';
      } else {
        paymentNotes = _notesController.text.trim().isNotEmpty ? _notesController.text.trim() : null;
      }

      if (_hasPowerSurcharge) {
        paymentNotes = '${paymentNotes != null ? "$paymentNotes • " : ""}⚡ AC Power Surcharge: ₹${_powerSurchargeAmount.toStringAsFixed(0)}';
      }

      final payment = PaymentModel(
        id: '',
        studentId: widget.studentId,
        studentUserId: _studentUserId,
        amount: amount,
        totalPlanFee: totalFee,
        powerSurchargeAmount: _hasPowerSurcharge ? _powerSurchargeAmount : null,
        remainingDue: remainingDue,
        installmentNumber: isPartial ? 1 : null,
        method: _paymentMethod,
        methodDetails: _bankNameController.text.trim().isNotEmpty ? _bankNameController.text.trim() : null,
        date: DateTime.now(),
        referenceNumber: _referenceController.text.trim().isNotEmpty ? _referenceController.text.trim() : null,
        notes: paymentNotes,
        receiptId: createdReceiptId,
        receiptNumber: _generateReceipt ? receiptNumber : null,
        status: isPartial ? PaymentStatus.partial : PaymentStatus.paid,
        aggregateSyncedByClient: amount > 0,
        createdAt: DateTime.now(),
      );

      await repo
          .recordPayment(libraryId, widget.studentId, payment)
          .timeout(const Duration(seconds: 15));
      paymentSavedToLedger = true;
      savedReceiptNumber = receiptNumber;

      // 5. Update Student in Firestore (Due balance, cycle attribution & validity)
      activeStep = 'student_profile_sync';
      final studentUpdates = <String, dynamic>{
        'pendingDueBalance': remainingDue,
        if (remainingDue > 0) ...{
          'dueCycleLabel': DateFormat('MMM yyyy').format(validFrom),
          'dueCycleStart': Timestamp.fromDate(validFrom),
          'dueCycleEnd': Timestamp.fromDate(validTo),
          'dueReason': isPartial ? 'partial_payment' : 'manual_adjust',
        } else ...{
          'dueCycleLabel': FieldValue.delete(),
          'dueCycleStart': FieldValue.delete(),
          'dueCycleEnd': FieldValue.delete(),
          'dueReason': FieldValue.delete(),
        },
        'membershipStatus': 'active',
        'graceEndDate': FieldValue.delete(), // Clear stale grace period from previous cycle
        'remindedStages': FieldValue.delete(), // Reset notification stages for new cycle
        'hasPowerSurcharge': _hasPowerSurcharge,
      };
      if (_hasPowerSurcharge) {
        studentUpdates['powerSurchargeAmount'] = _powerSurchargeAmount;
      } else {
        studentUpdates['powerSurchargeAmount'] = FieldValue.delete();
      }

      // Auto-clean stale pending fee notes & raw database IDs upon receiving payment
      final currentNotes = _studentNotes;
      if (remainingDue <= 0 && currentNotes != null && currentNotes.isNotEmpty) {
        var cleanedNotes = currentNotes;
        // Remove raw request ID if present, e.g. (Gjq8iLM9sZ7W1y2OlZ2S)
        cleanedNotes = cleanedNotes.replaceAll(RegExp(r'\s*\([A-Za-z0-9_-]{15,}\)'), '');
        // Strip out pending fee disclaimers
        cleanedNotes = cleanedNotes
            .replaceAll(RegExp(r'\s*—\s*Pending Fee Payment', caseSensitive: false), '')
            .replaceAll(RegExp(r'\s*Pending Fee Payment', caseSensitive: false), '')
            .replaceAll(RegExp(r'\s*—\s*Pay at Reception', caseSensitive: false), '')
            .replaceAll(RegExp(r'\s*Pay at Reception', caseSensitive: false), '')
            .replaceAll(RegExp(r'\s*—\s*Pending Desk Payment', caseSensitive: false), '')
            .replaceAll(RegExp(r'\s*Pending Desk Payment', caseSensitive: false), '')
            .replaceAll(RegExp(r'\s*—\s*Desk Payment Selected', caseSensitive: false), '')
            .replaceAll(RegExp(r'\s*Desk Payment Selected', caseSensitive: false), '')
            .trim();

        // Also clean up any trailing or leading dashes / bullet points left over
        cleanedNotes = cleanedNotes.replaceAll(RegExp(r'^[\s—•-]+|[\s—•-]+$'), '').trim();

        if (cleanedNotes != currentNotes) {
          studentUpdates['notes'] = cleanedNotes.isEmpty ? FieldValue.delete() : cleanedNotes;
        }
      }
      if (_selectedPlanId != null && _selectedPlanId != 'custom') {
        studentUpdates['planId'] = _selectedPlanId;
        studentUpdates['customPlanName'] = FieldValue.delete();
        studentUpdates['customPlanFee'] = FieldValue.delete();
        studentUpdates['isStickyCustomPrice'] = FieldValue.delete();
        studentUpdates['customDiscountReason'] = FieldValue.delete();
        studentUpdates['customDailyRate'] = FieldValue.delete();
      } else {
        studentUpdates['planId'] = 'custom';
        studentUpdates['customPlanName'] = effectivePlanName;
        studentUpdates['customPlanFee'] = totalFee;
        studentUpdates['isStickyCustomPrice'] = _isStickyCustomPrice;
        if (_discountReasonController.text.trim().isNotEmpty) {
          studentUpdates['customDiscountReason'] = _discountReasonController.text.trim();
        } else {
          studentUpdates['customDiscountReason'] = FieldValue.delete();
        }
        studentUpdates['customDailyRate'] = double.tryParse(_dailyRateController.text) ?? 25.0;
      }
      if (_appliedWalletCredit > 0) {
        final remainingWallet = _studentWalletBalance - _appliedWalletCredit;
        if (remainingWallet > 0) {
          studentUpdates['walletBalance'] = remainingWallet;
        } else {
          studentUpdates['walletBalance'] = FieldValue.delete();
        }
      }
      if (_extendValidity) {
        // Keep student profile validity strictly aligned with the paid 1-month
        // cycle (prevents 01 Dec -> 31 Jan 2-month span on profile).
        studentUpdates['planStartDate'] = Timestamp.fromDate(validFrom);
        studentUpdates['planEndDate'] = Timestamp.fromDate(validTo);
        if (isAdvance) {
          studentUpdates['advanceRenewalActive'] = true;
          studentUpdates['advanceStartDate'] = Timestamp.fromDate(validFrom);
          studentUpdates['advanceEndDate'] = Timestamp.fromDate(validTo);
        }

        // Auto-retain / reassign existing or previous desk if free
        final effectiveSeatId = _studentSeatId ?? _studentPreviousSeatId;
        var effectiveSecId = _studentSectionId ?? _studentPreviousSectionId;
        if (effectiveSeatId != null && effectiveSeatId.isNotEmpty) {
          if (effectiveSecId == null || effectiveSecId.isEmpty) {
            try {
              final secSnap = await FirebaseFirestore.instance
                  .collection('libraries').doc(libraryId)
                  .collection('sections').get();
              for (final sec in secSnap.docs) {
                final seatDoc = await sec.reference.collection('seats').doc(effectiveSeatId).get();
                if (seatDoc.exists) {
                  effectiveSecId = sec.id;
                  break;
                }
              }
            } catch (e) {
              if (kDebugMode) debugPrint('[RecordPayment] seat section lookup note: $e');
            }
          }

          if (effectiveSecId != null && effectiveSecId.isNotEmpty) {
            try {
              final seatRef = FirebaseFirestore.instance
                  .collection('libraries').doc(libraryId)
                  .collection('sections').doc(effectiveSecId)
                  .collection('seats').doc(effectiveSeatId);
              final seatSnap = await seatRef.get();
              if (seatSnap.exists) {
                final seatData = seatSnap.data() ?? {};
                final occupant = seatData['studentId'] as String?;
                final status = seatData['status'] as String? ?? 'available';
                if (occupant == null || occupant.isEmpty || occupant == widget.studentId || status == 'available') {
                  final seatRepo = ref.read(seatRepositoryProvider);
                  await seatRepo.assignStudent(
                    libraryId,
                    effectiveSecId,
                    effectiveSeatId,
                    widget.studentId,
                    studentUserId: _studentUserId,
                    overrideSoftLock: true,
                  );
                  studentUpdates['seatId'] = effectiveSeatId;
                  studentUpdates['sectionId'] = effectiveSecId;
                }
              }
            } catch (e) {
              debugPrint('Failed to auto-reassign seat on payment: $e');
            }
          }
        }
      }

      await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('students')
          .doc(widget.studentId)
          .set(studentUpdates, SetOptions(merge: true))
          .timeout(const Duration(seconds: 12));

      if (_appliedWalletCredit > 0) {
        final remainingWallet =
            (_studentWalletBalance - _appliedWalletCredit).clamp(0.0, double.infinity);
        try {
          await WalletLedgerService.recordTransaction(
            libraryId: libraryId,
            studentId: widget.studentId,
            type: WalletTxType.renewalApplied,
            amountDelta: -_appliedWalletCredit,
            balanceAfter: remainingWallet,
            title: 'Applied on Fee Payment ($effectivePlanName)',
            reason: receiptNumber.isNotEmpty ? 'Receipt #$receiptNumber' : null,
            sourceId: receiptNumber.isNotEmpty ? receiptNumber : null,
          ).timeout(const Duration(seconds: 8));
        } catch (e) {
          debugPrint('Wallet ledger sync timeout/note: $e');
        }
      }

      // 6. Update Monthly Revenue Aggregate only if ReceiptRepository did not already apply it
      if (!_generateReceipt && amount > 0) {
        ReceiptRepository.applyRevenueAggregateDelta(
          FirebaseFirestore.instance,
          libraryId,
          amountDelta: amount,
          paymentsDelta: 1,
          referenceDate: DateTime.now(),
        ).catchError((e) => debugPrint('Aggregate error: $e'));
      }

      // 6.5 Auto-fulfill any pending renewal requests for this student when validity is extended
      if (_extendValidity || widget.isRenewalMode) {
        try {
          final pendingReqs = await FirebaseFirestore.instance
              .collection('libraries')
              .doc(libraryId)
              .collection('requests')
              .where('studentId', isEqualTo: widget.studentId)
              .where('type', isEqualTo: 'renewal')
              .get()
              .timeout(const Duration(seconds: 10));
          for (final doc in pendingReqs.docs) {
            final st = (doc.data()['status'] ?? '').toString().toLowerCase();
            if (st == 'pending' || st == 'desk_payment_pending' || st == 'payment_pending') {
              await doc.reference.update({
                'status': 'approved',
                'paymentStatus': 'paid',
                'receiptId': ?createdReceiptId,
                'receiptNumber': receiptNumber,
                'fulfilledVia': 'record_payment',
                'resolvedAt': FieldValue.serverTimestamp(),
              });
            }
          }
        } catch (e) {
          debugPrint('Pending renewal sync note: $e');
        }
      }

      // 7. Dispatch Free Confirmation Notifications
      final library = ref.read(currentLibraryProvider).value;
      final libraryName = library?.name ?? 'Study Library';

      // Real-Time Notification (In-App Unread Dot + Android Heads-Up Notification)
      AppNotificationService.sendNotification(
        libraryId: libraryId,
        title: 'Payment Received • ₹${amount.toStringAsFixed(0)}',
        body: 'Receipt #$receiptNumber generated for ${widget.studentName}. Your membership is confirmed active!',
        type: 'payment',
        targetRole: 'student',
        targetUserId: widget.studentId,
        actionRoute: '/student/receipts',
      ).ignore();

      if (remainingDue > 0) {
        AppNotificationService.sendNotification(
          libraryId: libraryId,
          title: 'Pending Balance Reminder • ₹${remainingDue.toStringAsFixed(0)} ⚠️',
          body: 'Receipt #$receiptNumber generated with an outstanding balance of ₹${remainingDue.toStringAsFixed(0)}. Please clear dues to keep your desk reserved.',
          type: 'due',
          targetRole: 'student',
          targetUserId: widget.studentId,
          actionRoute: '/student/home',
        ).ignore();
      }

      final hub = ref.read(messagingHubServiceProvider);
      hub
          .dispatchPaymentConfirmation(
            libraryId: libraryId,
            studentName: widget.studentName,
            studentPhone: widget.studentPhone,
            libraryName: libraryName,
            amount: amount,
            receiptNumber: receiptNumber,
            paymentMethod: _paymentMethod,
            remainingDue: remainingDue,
          )
          .timeout(const Duration(seconds: 8))
          .catchError((e) {
            debugPrint('Payment confirmation dispatch note: $e');
            return <String, bool>{};
          });

      HapticFeedback.heavyImpact();

      // Soundbox Counter Melodic Chime & Spoken Announcement (non-blocking so TTS never fails payment save)
      try {
        ref.read(soundboxServiceProvider).announcePayment(
          amount: amount,
          studentName: widget.studentName,
          seatLabel: _studentSeatId != null ? SeatHelper.formatSeatLabel(seatId: _studentSeatId) : null,
          libraryName: libraryName,
        );
      } catch (e) {
        debugPrint('Soundbox announcement skipped: $e');
      }

      // Instantly refresh dashboard financial pulse and student balance badges
      ref.invalidate(unifiedFinancialLedgerProvider);
      ref.invalidate(studentsStreamProvider);

      if (mounted) {
        ScaffoldMessenger.of(context).clearSnackBars();

        // Show clean modal dialog to share via WhatsApp or proceed to receipt
        if (widget.studentPhone.isNotEmpty) {
          final shouldShare = await showDialog<bool>(
            context: context,
            barrierDismissible: false,
            builder: (dlgCtx) => AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              title: const Row(
                children: [
                  Icon(Icons.check_circle_rounded, color: Colors.green, size: 28),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Payment Recorded! 🎉',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.green.withValues(alpha: 0.25)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Receipt #$receiptNumber',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Student: ${widget.studentName}',
                          style: const TextStyle(fontSize: 13),
                        ),
                        Text(
                          'Amount: ₹${amount.toStringAsFixed(0)} ($_paymentMethod)',
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.green),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Would you like to share the official fee receipt with the student via WhatsApp?',
                    style: TextStyle(fontSize: 13.5),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dlgCtx, false),
                  child: const Text('Cancel / View Receipt'),
                ),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF25D366),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => Navigator.pop(dlgCtx, true),
                  icon: const Icon(Icons.chat_rounded, size: 18),
                  label: const Text('Share via WhatsApp'),
                ),
              ],
            ),
          );

          if (shouldShare == true && mounted) {
            final fromStr = DateFormat('dd MMM yyyy').format(validFrom);
            final toStr = DateFormat('dd MMM yyyy').format(validTo);

            // 1. Resolve readable seat label (assigned or general)
            final effectiveSeatId = _studentSeatId ?? _studentPreviousSeatId;
            final resolvedSeatLabel = (effectiveSeatId != null && effectiveSeatId.isNotEmpty)
                ? SeatHelper.formatSeatLabel(seatId: effectiveSeatId)
                : 'Assigned Desk Pending';

            // 2. Resolve informative plan name (clarifying advance cycle / prorated days)
            String displayPlanName = _selectedPlanName ?? 'Library Membership';
            if (isAdvance) {
              final cycleDays = validTo.difference(validFrom).inDays + 1;
              displayPlanName = '$displayPlanName (अ‍ॅडव्हान्स सायकल • $cycleDays दिवस)';
            } else if (activeSmartCalc != null && activeSmartCalc.isProrated) {
              displayPlanName = '$displayPlanName (प्रो-राटा • ${activeSmartCalc.daysRemaining} दिवस)';
            }

            // 3. Resolve direct official receipt link (public & student-safe)
            final receiptUrl = (createdReceiptId != null && createdReceiptId.isNotEmpty)
                ? TenantConfig.buildReceiptVerifyUrl(
                    receiptId: createdReceiptId,
                    receiptNumber: receiptNumber,
                    libraryId: libraryId,
                    amount: amount,
                    dateStr: DateFormat('dd MMM yyyy').format(DateTime.now()),
                  )
                : '';

            ref.read(whatsappServiceProvider).sendPaymentConfirmation(
              widget.studentPhone,
              widget.studentName,
              libraryName,
              amount,
              receiptNumber,
              planName: displayPlanName,
              seatLabel: resolvedSeatLabel,
              validFromDate: fromStr,
              expiryDate: toStr,
              paymentMethod: _paymentMethod,
              remainingDue: remainingDue,
              receiptUrl: receiptUrl,
              libraryHelpline: library?.phone,
              adminTemplate: library?.effectiveReceiptTemplate,
              context: context,
            );
          }
        }

        if (!mounted) return;

        if (createdReceiptId != null) {
          // P8: Track payment success in Analytics
          if (!kIsWeb) {
            FirebaseAnalytics.instance.logEvent(
              name: 'payment_recorded',
              parameters: {
                'amount': amount.toInt(),
                'student_id': widget.studentId,
              },
            ).ignore();
          }
          context.pushReplacement('/admin/receipts/$createdReceiptId');
        } else {
          if (context.canPop()) {
            context.pop(true);
          } else {
            context.go(Routes.adminHome);
          }
        }
      }
    } catch (e, stack) {
      HapticFeedback.heavyImpact();
      debugPrint(
        'Record payment failed at [$activeStep] (savedToLedger=$paymentSavedToLedger): $e\n$stack',
      );
      // S9: Report payment errors to Crashlytics
      if (!kIsWeb) {
        FirebaseCrashlytics.instance.recordError(
          e,
          stack,
          reason: 'record_payment_failed_$activeStep',
          fatal: false,
        );
      }
      if (mounted) {
        if (paymentSavedToLedger || (savedReceiptId != null && savedReceiptId.isNotEmpty)) {
          final refLabel = savedReceiptNumber.isNotEmpty
              ? 'Receipt #$savedReceiptNumber'
              : (savedReceiptId != null ? 'Receipt ID $savedReceiptId' : 'ledger');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.orange.shade800,
              duration: const Duration(seconds: 7),
              content: Text(
                'Payment was SAVED ($refLabel) — do NOT record again. '
                'Profile sync hit a minor issue ($activeStep). Please refresh student details.',
              ),
              action: savedReceiptId != null && savedReceiptId.isNotEmpty
                  ? SnackBarAction(
                      label: 'View Receipt',
                      textColor: Colors.white,
                      onPressed: () {
                        if (mounted) context.pushReplacement('/admin/receipts/$savedReceiptId');
                      },
                    )
                  : null,
            ),
          );
        } else {
          AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'payment');
        }
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final plansAsync = ref.watch(plansStreamProvider);
    final allPlans = plansAsync.value ?? [];
    final activePlans = allPlans.where((p) => p.deletedAt == null && p.isActive).toList();
    final plans = activePlans.isNotEmpty ? activePlans : allPlans.where((p) => p.deletedAt == null).toList();

    // Authoritative plan selection & fee sync (single source of truth)
    PlanModel? resolvePlan(String? planId) {
      if (planId == null || planId.isEmpty || planId == 'custom') return null;
      final inActive = plans.where((p) => p.id == planId);
      if (inActive.isNotEmpty) return inActive.first;
      final inAll = allPlans.where((p) => p.id == planId);
      if (inAll.isNotEmpty) return inAll.first;
      return null;
    }

    final isCollectingPendingDue = !_extendValidity && (widget.pendingDue ?? 0) > 0;
    PlanModel? matchedPlan = resolvePlan(_selectedPlanId);

    if (!_isLoadingStudent) {
      if (_selectedPlanId == null || (_selectedPlanId != 'custom' && matchedPlan == null)) {
        if (plans.isNotEmpty) {
          final fallbackPlan = plans.first;
          _selectedPlanId = fallbackPlan.id;
          _selectedPlanName = fallbackPlan.name;
          matchedPlan = fallbackPlan;
        } else {
          _selectedPlanId = 'custom';
          _selectedPlanName = _customPlanNameController.text.trim().isNotEmpty
              ? _customPlanNameController.text.trim()
              : 'Custom Plan';
        }
      }
    }

    if (matchedPlan != null) {
      _selectedPlanName = matchedPlan.name;
      if (!isCollectingPendingDue && (_totalFeeController.text.isEmpty || _totalFeeController.text == '0')) {
        final baseFee = (_isStickyCustomPrice && _customPlanFee > 0)
            ? _customPlanFee
            : matchedPlan.price;
        final totalWithSurcharge = baseFee + (_hasPowerSurcharge ? _powerSurchargeAmount : 0.0);
        if (totalWithSurcharge > 0) {
          _totalFeeController.text = totalWithSurcharge.toStringAsFixed(0);
          if (!_isPartialPayment) {
            final net = (totalWithSurcharge - _appliedWalletCredit).clamp(0.0, 99999.0);
            _amountController.text = net.round().toString();
          }
        }
      }
    }

    final double resolvedHeaderBaseFee = isCollectingPendingDue
        ? widget.pendingDue!
        : (matchedPlan != null
            ? ((_isStickyCustomPrice && _customPlanFee > 0) ? _customPlanFee : matchedPlan.price)
            : (_selectedPlanId == 'custom' && _customPlanFee > 0
                ? _customPlanFee
                : (widget.planPrice > 0 ? widget.planPrice : _effectiveTotalFee)));
    final String resolvedHeaderPlanLabel = isCollectingPendingDue
        ? 'Pending Due'
        : (matchedPlan != null
            ? matchedPlan.name
            : (_selectedPlanName?.isNotEmpty == true ? _selectedPlanName! : 'Plan'));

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
        title: Text(AppLocalizations.of(context)?.recordPaymentTitle ?? 'Record Payment'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(Routes.adminHome);
            }
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_suggest_rounded),
            tooltip: 'Payment Settings',
            onPressed: _isLoading ? null : () => _openSettingsSheet(context),
          ),
        ],
      ),
      body: Stack(
        children: [
          AbsorbPointer(
            absorbing: _isLoading,
            child: Opacity(
              opacity: _isLoading ? 0.65 : 1.0,
              child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                16,
                48 + MediaQuery.of(context).viewPadding.bottom,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Student Info & Expiry Banner Card
                    Card(
                      elevation: 0,
                      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: Padding(
                        padding: const EdgeInsets.all(14.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: theme.brightness == Brightness.dark
                                      ? theme.colorScheme.primaryContainer
                                      : theme.colorScheme.primary.withValues(alpha: 0.15),
                                  child: Text(
                                    widget.studentName.isNotEmpty ? widget.studentName[0].toUpperCase() : 'S',
                                    style: TextStyle(
                                      color: theme.brightness == Brightness.dark
                                          ? theme.colorScheme.onPrimaryContainer
                                          : (theme.colorScheme.primary.computeLuminance() < 0.2
                                              ? theme.colorScheme.primary
                                              : theme.colorScheme.onSurface),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(widget.studentName, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                                      if (widget.studentPhone.isNotEmpty)
                                        Text('📞 ${widget.studentPhone}', style: theme.textTheme.bodySmall),
                                      Text(
                                        '$resolvedHeaderPlanLabel • Base Fee: ₹${resolvedHeaderBaseFee.toStringAsFixed(0)}',
                                        style: theme.textTheme.bodySmall?.copyWith(
                                          color: theme.colorScheme.onSurfaceVariant,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (widget.pendingDue != null && widget.pendingDue! > 0)
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: Colors.amber.shade100,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(color: Colors.amber.shade700),
                                    ),
                                    child: Text(
                                      'Due: ₹${widget.pendingDue!.toStringAsFixed(0)}',
                                      style: TextStyle(color: Colors.amber.shade900, fontWeight: FontWeight.bold, fontSize: 12),
                                    ),
                                  ),
                              ],
                            ),

                            // Unused Proration Credit / Wallet Balance Banner
                            if (_studentWalletBalance > 0) ...[
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: _appliedWalletCredit > 0 ? const Color(0xFFDCFCE7) : const Color(0xFFFEF3C7),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: _appliedWalletCredit > 0 ? const Color(0xFF16A34A) : const Color(0xFFD97706),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      _appliedWalletCredit > 0 ? Icons.check_circle_rounded : Icons.account_balance_wallet_rounded,
                                      color: _appliedWalletCredit > 0 ? const Color(0xFF16A34A) : const Color(0xFFD97706),
                                      size: 20,
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            _appliedWalletCredit > 0
                                                ? 'Credit Applied: ₹${_appliedWalletCredit.toStringAsFixed(0)} Discount'
                                                : 'Unused Proration Balance: ₹${_studentWalletBalance.toStringAsFixed(0)}',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12.5,
                                              color: _appliedWalletCredit > 0 ? const Color(0xFF15803D) : const Color(0xFFB45309),
                                            ),
                                          ),
                                          Text(
                                            _appliedWalletCredit > 0
                                                ? 'Net payable: ₹${_netPayableAfterWallet.toStringAsFixed(0)} • Remaining wallet: ₹${(_studentWalletBalance - _appliedWalletCredit).clamp(0.0, 999999.0).toStringAsFixed(0)}'
                                                : 'Previous cycle surplus available. Tap to apply as discount on this renewal.',
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: _appliedWalletCredit > 0 ? const Color(0xFF166534) : const Color(0xFF92400E),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (_appliedWalletCredit <= 0)
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: const Color(0xFFD97706),
                                          foregroundColor: Colors.white,
                                          visualDensity: VisualDensity.compact,
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                        ),
                                        onPressed: _applyWalletCredit,
                                        child: const Text('Apply Credit', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold)),
                                      )
                                    else
                                      TextButton.icon(
                                        style: TextButton.styleFrom(
                                          foregroundColor: const Color(0xFF15803D),
                                          visualDensity: VisualDensity.compact,
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        ),
                                        onPressed: _showEditAppliedWalletDialog,
                                        icon: const Icon(Icons.edit_rounded, size: 14),
                                        label: const Text('Adjust', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold)),
                                      ),
                                  ],
                                ),
                              ),
                            ],

                            // Prominently Highlighted Expiry Date Status Banner
                            if (_studentPlanEndDate != null)
                              Builder(builder: (context) {
                                final now = DateTime.now();
                                final days = _studentPlanEndDate!.difference(now).inDays;
                                final isInGrace = _studentMembershipStatus == 'grace';
                                final isExpired = !isInGrace && (days < 0 || _studentMembershipStatus == 'expired');
                                final isExpiringSoon = !isExpired && !isInGrace && days <= 7;
                                final bannerBg = isInGrace
                                    ? Colors.purple.shade900.withValues(alpha: 0.15)
                                    : (isExpired
                                        ? Colors.red.shade900.withValues(alpha: 0.15)
                                        : (isExpiringSoon ? Colors.orange.shade900.withValues(alpha: 0.15) : Colors.green.shade900.withValues(alpha: 0.15)));
                                final bannerBorder = isInGrace
                                    ? Colors.purple.shade400
                                    : (isExpired
                                        ? Colors.red.shade400
                                        : (isExpiringSoon ? Colors.orange.shade400 : Colors.green.shade400));
                                final bannerTextColor = isInGrace
                                    ? Colors.purple.shade300
                                    : (isExpired
                                        ? Colors.red.shade400
                                        : (isExpiringSoon ? Colors.orange.shade400 : Colors.green.shade500));
                                final icon = isInGrace
                                    ? Icons.hourglass_top_rounded
                                    : (isExpired ? Icons.warning_rounded : (isExpiringSoon ? Icons.alarm_rounded : Icons.verified_user_rounded));

                                return Container(
                                  margin: const EdgeInsets.only(top: 12),
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                  decoration: BoxDecoration(
                                    color: bannerBg,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: bannerBorder, width: 1.5),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(icon, color: bannerTextColor, size: 20),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              isInGrace
                                                  ? 'IN GRACE PERIOD • SEAT HELD'
                                                  : (isExpired ? 'MEMBERSHIP EXPIRED' : (isExpiringSoon ? 'EXPIRING SOON' : 'ACTIVE MEMBERSHIP')),
                                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: bannerTextColor, letterSpacing: 0.8),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                            decoration: BoxDecoration(
                                              color: bannerTextColor.withValues(alpha: 0.15),
                                              borderRadius: BorderRadius.circular(6),
                                            ),
                                            child: Text(
                                              isInGrace
                                                  ? 'Grace Active'
                                                  : (isExpired ? "Expired ${-days}d ago" : (days == 1 ? "1 day remaining" : "$days days remaining")),
                                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: bannerTextColor),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        'Plan End Date: ${DateFormat('dd MMMM yyyy').format(_studentPlanEndDate!)}',
                                        style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                                      ),
                                      if (_extendValidity && _studentPlanEndDate != null) ...[
                                        const SizedBox(height: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                                          decoration: BoxDecoration(
                                            color: Colors.blue.withValues(alpha: 0.15),
                                            borderRadius: BorderRadius.circular(8),
                                            border: Border.all(color: Colors.blue.shade400, width: 0.8),
                                          ),
                                          child: Row(
                                            children: [
                                              const Icon(Icons.bolt_rounded, color: Colors.blue, size: 16),
                                              const SizedBox(width: 6),
                                              Expanded(
                                                child: Text(
                                                  'Continuous Coverage: Queued from ${DateFormat('dd MMM yyyy').format(_getEffectiveStartDate())} → ${DateFormat('dd MMM yyyy').format(_calculateNewExpiryDate(plans))} (Covers grace days • Fixed billing cycle)',
                                                  style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: Colors.blue),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                );
                              })
                            else if (!_isLoadingStudent)
                              Container(
                                margin: const EdgeInsets.only(top: 12),
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                decoration: BoxDecoration(
                                  color: Colors.amber.shade900.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: Colors.amber.shade500, width: 1.5),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(Icons.info_outline_rounded, color: Colors.amber, size: 20),
                                    SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text('MEMBERSHIP VALIDITY NOT ACTIVE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.amber, letterSpacing: 0.8)),
                                          SizedBox(height: 2),
                                          Text('Recording payment will automatically activate membership from today.', style: TextStyle(fontSize: 12)),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Quick Intent Switcher when student has a pending due
                    if (_currentCycleAlreadyPaid && _paidCycleStart != null && _paidCycleEnd != null) ...[
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDBEAFE),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFF2563EB).withValues(alpha: 0.45)),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.verified_rounded, color: Color(0xFF1D4ED8), size: 20),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Already Paid: ${DateFormat('dd MMM yyyy').format(_paidCycleStart!)} → ${DateFormat('dd MMM yyyy').format(_paidCycleEnd!)}'
                                '${_paidCycleReceiptNumber != null ? " (Receipt #$_paidCycleReceiptNumber)" : ""}. '
                                'Pending due appears to be for the next cycle — auto-switched to Renew Plan so you don\'t duplicate this period.',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1E3A8A),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                    if ((widget.pendingDue ?? 0) > 0) ...[
                      Builder(builder: (_) {
                        final dueVal = widget.pendingDue!;
                        final renewFee = matchedPlan != null
                            ? (((_isStickyCustomPrice && _customPlanFee > 0) ? _customPlanFee : matchedPlan.price) +
                                (_hasPowerSurcharge ? _powerSurchargeAmount : 0.0))
                            : (_customPlanFee > 0 ? _customPlanFee : widget.planPrice);
                        final isClearDueSelected = !_extendValidity;
                        return Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6)),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(9),
                                  onTap: () async {
                                    if (_currentCycleAlreadyPaid && _paidCycleStart != null && _paidCycleEnd != null) {
                                      final proceed = await showDialog<bool>(
                                        context: context,
                                        builder: (dlgCtx) => AlertDialog(
                                          title: const Text('Cycle Already Paid'),
                                          content: Text(
                                            '${DateFormat('dd MMM yyyy').format(_paidCycleStart!)} → ${DateFormat('dd MMM yyyy').format(_paidCycleEnd!)}'
                                            '${_paidCycleReceiptNumber != null ? " (Receipt #$_paidCycleReceiptNumber)" : ""} is already settled.\n\n'
                                            'Switch to Clear Due for this same period anyway?',
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.pop(dlgCtx, false),
                                              child: const Text('Keep Renew Plan'),
                                            ),
                                            FilledButton(
                                              onPressed: () => Navigator.pop(dlgCtx, true),
                                              child: const Text('Switch Anyway'),
                                            ),
                                          ],
                                        ),
                                      );
                                      if (proceed != true) return;
                                    }
                                    if (!mounted) return;
                                    setState(() {
                                      _extendValidity = false;
                                      _customStartDate = _studentPlanStartDate;
                                      _customCustomExpiryDate = _studentPlanEndDate;
                                      _totalFeeController.text = dueVal.round().toString();
                                      _syncAmountForTotal(dueVal);
                                    });
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 10),
                                    decoration: BoxDecoration(
                                      color: isClearDueSelected ? Colors.amber.shade700 : Colors.transparent,
                                      borderRadius: BorderRadius.circular(9),
                                    ),
                                    child: Text(
                                      'Clear Due • ₹${dueVal.toStringAsFixed(0)}',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w700,
                                        color: isClearDueSelected ? Colors.white : theme.colorScheme.onSurfaceVariant,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(9),
                                  onTap: () {
                                    setState(() {
                                      _extendValidity = true;
                                      _customStartDate = null;
                                      _customCustomExpiryDate = null;
                                      if (renewFee > 0) {
                                        _totalFeeController.text = renewFee.round().toString();
                                        _syncAmountForTotal(renewFee);
                                      }
                                    });
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 10),
                                    decoration: BoxDecoration(
                                      color: !isClearDueSelected ? Colors.green.shade700 : Colors.transparent,
                                      borderRadius: BorderRadius.circular(9),
                                    ),
                                    child: Text(
                                      renewFee > 0
                                          ? 'Renew Plan • ₹${renewFee.toStringAsFixed(0)}'
                                          : 'Renew Plan',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w700,
                                        color: !isClearDueSelected ? Colors.white : theme.colorScheme.onSurfaceVariant,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],

                    // Front-Desk Mode Switcher: Express 10-Second Cash vs Advanced Custom Billing
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(top: 2, bottom: 16),
                      child: SegmentedButton<PaymentEntryMode>(
                        segments: const [
                          ButtonSegment<PaymentEntryMode>(
                            value: PaymentEntryMode.expressCash,
                            icon: Icon(Icons.flash_on_rounded, color: Colors.green),
                            label: Text('Quick Pay', style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                          ButtonSegment<PaymentEntryMode>(
                            value: PaymentEntryMode.advancedBilling,
                            icon: Icon(Icons.tune_rounded),
                            label: Text('Customize'),
                          ),
                        ],
                        selected: {_entryMode},
                        onSelectionChanged: (newSelection) {
                          setState(() {
                            _entryMode = newSelection.first;
                            if (_entryMode == PaymentEntryMode.expressCash) {
                              _isPartialPayment = false;
                              _generateReceipt = true;
                              final isDueOnly = (widget.pendingDue ?? 0) > 0 && !_extendValidity;
                              if (!isDueOnly) {
                                _extendValidity = true;
                                _customStartDate = null;
                                _customCustomExpiryDate = null;
                              }
                              final fee = _effectiveTotalFee > 0 ? _effectiveTotalFee : resolvedHeaderBaseFee;
                              if (fee > 0) {
                                _totalFeeController.text = fee.toStringAsFixed(0);
                                _syncAmountForTotal(fee);
                              }
                            }
                          });
                        },
                      ),
                    ),

                    if (_entryMode == PaymentEntryMode.expressCash)
                      _buildExpressCashTerminal(context, theme, plans)
                    else ...[
                    // Plan Selector Dropdown
                    Builder(
                      builder: (ctx) {
                        final bool isKnownPlan = plans.any((p) => p.id == _selectedPlanId);
                        final String? dropdownValue = isKnownPlan
                            ? _selectedPlanId
                            : (_selectedPlanId == 'custom' ? 'custom' : (plans.isNotEmpty ? plans.first.id : 'custom'));

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            DropdownButtonFormField<String>(
                              key: ValueKey('plan_dropdown_${dropdownValue ?? "none"}'),
                              initialValue: dropdownValue,
                              decoration: const InputDecoration(
                                labelText: 'Membership Plan *',
                                prefixIcon: Icon(Icons.card_membership_rounded),
                                border: OutlineInputBorder(),
                                helperText: 'Select plan from catalog or configure custom plan',
                              ),
                              items: [
                                ...plans.map((p) {
                                  final rawUnit = p.durationUnit.name;
                                  final unitLabel = (p.duration == 1 && rawUnit.endsWith('s'))
                                      ? rawUnit.substring(0, rawUnit.length - 1)
                                      : rawUnit;
                                  return DropdownMenuItem(
                                    value: p.id,
                                    child: Text('${p.name} — ₹${p.price.toStringAsFixed(0)} (${p.duration} $unitLabel)'),
                                  );
                                }),
                                const DropdownMenuItem(
                                  value: 'custom',
                                  child: Row(
                                    children: [
                                      Icon(Icons.tune_rounded, size: 18, color: Colors.indigo),
                                      SizedBox(width: 8),
                                      Text('Custom Plan (Custom Pricing & Duration)', style: TextStyle(fontWeight: FontWeight.w600)),
                                    ],
                                  ),
                                ),
                              ],
                              onChanged: (val) {
                                if (val == null) return;
                                setState(() {
                                  final isPlanChanged = val != _selectedPlanId;
                                  _selectedPlanId = val;
                                  // Switching to a new plan extends validity from current expiry + 1d
                                  if (isPlanChanged || (widget.pendingDue ?? 0) <= 0) {
                                    _extendValidity = true;
                                    _customStartDate = null;
                                    _customCustomExpiryDate = null;
                                  }
                                  if (val != 'custom') {
                                    final matching = plans.where((p) => p.id == val);
                                    if (matching.isNotEmpty) {
                                      final p = matching.first;
                                      _selectedPlanName = p.name;
                                      final totalWithSurcharge = p.price + (_hasPowerSurcharge ? _powerSurchargeAmount : 0.0);
                                      _totalFeeController.text = totalWithSurcharge.toStringAsFixed(0);
                                      _syncAmountForTotal(totalWithSurcharge);
                                    }
                                  } else {
                                    _selectedPlanName = _customPlanNameController.text.trim().isNotEmpty
                                        ? _customPlanNameController.text.trim()
                                        : 'Custom Plan';
                                    _recalculateCustomFeeFromDailyRate(plans);
                                  }
                                });
                              },
                            ),
                            if (!_extendValidity && _hasUnpaidCurrentCycle && _studentPlanStartDate != null && _studentPlanEndDate != null) ...[
                              const SizedBox(height: 8),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                decoration: BoxDecoration(
                                  color: Colors.amber.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: Colors.amber.shade700.withValues(alpha: 0.5)),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(Icons.info_outline_rounded, size: 16, color: Colors.amber.shade900),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Text(
                                            'Current Unpaid Cycle: ${DateFormat('dd MMM yyyy').format(_studentPlanStartDate!)} → ${DateFormat('dd MMM yyyy').format(_studentPlanEndDate!)}',
                                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.amber.shade900),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      'No payment/receipt found for this period yet. Recording now covers these exact dates instead of advancing to next month.',
                                      style: TextStyle(fontSize: 11, color: Colors.amber.shade900.withValues(alpha: 0.85)),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            if (_extendValidity) ...[
                              const SizedBox(height: 8),
                              Builder(builder: (_) {
                                final previewStart = _getEffectiveStartDate();
                                final previewEnd = _calculateNewExpiryDate(plans);
                                final previewDays = DateTime(previewEnd.year, previewEnd.month, previewEnd.day)
                                        .difference(DateTime(previewStart.year, previewStart.month, previewStart.day))
                                        .inDays +
                                    1;
                                return Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.withValues(alpha: 0.08),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: Colors.blue.withValues(alpha: 0.3)),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.date_range_rounded, size: 15, color: Colors.blue),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          'New Validity: ${DateFormat('dd MMM yyyy').format(previewStart)} → ${DateFormat('dd MMM yyyy').format(previewEnd)} ($previewDays days)',
                                          style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: Colors.blue),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ],
                          ],
                        );
                      },
                    ),

                    // Smart Proration Banner for Catalog Plans
                    if (_selectedPlanId != null && _selectedPlanId != 'custom')
                      Builder(
                        builder: (ctx) {
                          final matching = plans.where((p) => p.id == _selectedPlanId);
                          if (matching.isEmpty) return const SizedBox.shrink();
                          final plan = matching.first;
                          final now = DateTime.now();
                          final today = DateTime(now.year, now.month, now.day);
                          final isGapReAdmission = _studentPlanEndDate != null &&
                              today.difference(DateTime(_studentPlanEndDate!.year, _studentPlanEndDate!.month, _studentPlanEndDate!.day)).inDays > 30;
                          if (_studentPlanEndDate != null && !isGapReAdmission) {
                            // Active / expiring-today / grace renewal: never show "Returning After Gap" proration
                            return const SizedBox.shrink();
                          }
                          final start = _getEffectiveStartDate();
                          final smartCalc = PlanCalculatorService.calculateSmartPlan(
                            plan: plan,
                            fromDate: start,
                          );

                          if (!smartCalc.isProrated) return const SizedBox.shrink();

                          final proratedStr = smartCalc.proratedPrice.toStringAsFixed(0);
                          final isApplied = _totalFeeController.text == proratedStr;

                          return Container(
                            margin: const EdgeInsets.only(top: 10),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.green.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.auto_awesome_rounded, size: 20, color: Colors.green),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _studentPlanEndDate == null
                                            ? '⚡ New Admission: ${smartCalc.daysRemaining} days in ${DateFormat('MMMM').format(smartCalc.endDate)}'
                                            : '⚡ Re-Admission Fresh Start: ${smartCalc.daysRemaining} days in ${DateFormat('MMMM').format(smartCalc.endDate)}',
                                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12.5, color: Colors.green),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        _studentPlanEndDate == null
                                            ? 'First-Time Joiner • Full: ₹${plan.price.toStringAsFixed(0)} • Fair Prorated: ₹$proratedStr (${smartCalc.formattedDailyRate})'
                                            : 'Returning After Gap • Full: ₹${plan.price.toStringAsFixed(0)} • Fair Prorated: ₹$proratedStr (${smartCalc.formattedDailyRate})',
                                        style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                OutlinedButton.icon(
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.green.shade800,
                                    side: BorderSide(color: isApplied ? Colors.green : Colors.green.shade400),
                                    backgroundColor: isApplied ? Colors.green.withValues(alpha: 0.15) : null,
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                  ),
                                  icon: Icon(isApplied ? Icons.check_circle_rounded : Icons.check_rounded, size: 14),
                                  label: Text(
                                    isApplied ? 'Applied' : 'Use ₹$proratedStr',
                                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                                  ),
                                  onPressed: () {
                                    HapticFeedback.selectionClick();
                                    setState(() {
                                      _totalFeeController.text = proratedStr;
                                      _syncAmountForTotal(smartCalc.proratedPrice);
                                    });
                                  },
                                ),
                              ],
                            ),
                          );
                        },
                      ),

                    // Custom Plan Configuration Studio (Inspired by leading SaaS membership apps)
                    if (_selectedPlanId == 'custom') ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: theme.colorScheme.primary.withValues(alpha: 0.35),
                            width: 1.2,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 1. Studio Header Banner
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.primary,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(Icons.tune_rounded, color: Colors.white, size: 16),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Custom Plan Studio',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                          color: theme.colorScheme.primary,
                                        ),
                                      ),
                                      Text(
                                        'Flexible validity, per-day rate & dynamic fee calculation',
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: theme.colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.primary.withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Text(
                                    'Dynamic Pricing',
                                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),

                            // 2. Custom Plan Name with Quick Presets
                            ValidatedTextField(
                              label: 'Custom Plan Name *',
                              controller: _customPlanNameController,
                              hint: 'e.g. 15-Day Exam Pass, Weekend Study Pass, Custom Monthly',
                              prefixIcon: const Icon(Icons.label_outline_rounded),
                              onChanged: (val) {
                                setState(() {
                                  _selectedPlanName = val.trim().isNotEmpty ? val.trim() : 'Custom Plan';
                                });
                              },
                              validator: (val) => (val == null || val.trim().isEmpty)
                                  ? 'Please enter a name for this custom plan'
                                  : null,
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              children: [
                                '15-Day Revision Pass',
                                '30-Day Flex Pass',
                                'Exam Sprint',
                                'Weekend Pass',
                              ].map((preset) {
                                final isSelected = _customPlanNameController.text == preset;
                                return ActionChip(
                                  visualDensity: VisualDensity.compact,
                                  label: Text(
                                    preset,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: isSelected ? theme.colorScheme.primary : null,
                                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                    ),
                                  ),
                                  backgroundColor: isSelected ? theme.colorScheme.primary.withValues(alpha: 0.15) : null,
                                  onPressed: () {
                                    setState(() {
                                      _customPlanNameController.text = preset;
                                      _selectedPlanName = preset;
                                    });
                                  },
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 14),

                            // 3. Start Date Selection & Queue Row
                            Builder(
                              builder: (ctx) {
                                final effectiveStart = _getEffectiveStartDate();
                                final now = DateTime.now();
                                final isAdvance = _studentPlanEndDate != null && _studentPlanEndDate!.isAfter(now);
                                final isOverridden = _customStartDate != null;

                                return Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.surface,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.7)),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(Icons.calendar_month_rounded, size: 18, color: theme.colorScheme.primary),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                const Text(
                                                  'Start Date (Active From)',
                                                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey),
                                                ),
                                                Text(
                                                  DateFormat('dd MMMM yyyy (EEEE)').format(effectiveStart),
                                                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                                                ),
                                              ],
                                            ),
                                          ),
                                          OutlinedButton.icon(
                                            style: OutlinedButton.styleFrom(
                                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                              visualDensity: VisualDensity.compact,
                                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                            ),
                                            icon: const Icon(Icons.edit_calendar_rounded, size: 14),
                                            label: const Text('Change', style: TextStyle(fontSize: 11)),
                                            onPressed: () async {
                                              final picked = await showDatePicker(
                                                context: context,
                                                initialDate: effectiveStart,
                                                firstDate: DateTime(2024, 1, 1),
                                                lastDate: DateTime(2030, 12, 31),
                                              );
                                              if (picked != null) {
                                                setState(() {
                                                  _customStartDate = picked;
                                                  _recalculateCustomFeeFromDailyRate(plans);
                                                });
                                              }
                                            },
                                          ),
                                          if (isOverridden) ...[
                                            const SizedBox(width: 4),
                                            IconButton(
                                              tooltip: 'Reset to automatic start date',
                                              icon: const Icon(Icons.restart_alt_rounded, size: 18, color: Colors.redAccent),
                                              visualDensity: VisualDensity.compact,
                                              onPressed: () {
                                                setState(() {
                                                  _customStartDate = null;
                                                  _recalculateCustomFeeFromDailyRate(plans);
                                                });
                                              },
                                            ),
                                          ],
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        isOverridden
                                            ? '⚡ Manual start date override active'
                                            : (isAdvance
                                                ? '🔄 Continuous Queue: Auto-starts after active plan ends (${DateFormat('dd MMM yyyy').format(_studentPlanEndDate!)})'
                                                : '🟢 Immediate Activation: Starts today (${DateFormat('dd MMM yyyy').format(now)})'),
                                        style: TextStyle(
                                          fontSize: 10.5,
                                          color: isOverridden ? Colors.deepOrange : (isAdvance ? Colors.blue.shade700 : Colors.green.shade700),
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                            const SizedBox(height: 14),

                            // 4. Validity Duration Presets (User Requested: Today, Till Month End, or Capped Specific Date)
                            Text(
                              'Validity Duration (Max: Current Month End)',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Builder(
                              builder: (ctx) {
                                final effectiveStart = _getEffectiveStartDate();
                                final nextMonthFirst = DateTime(effectiveStart.year, effectiveStart.month + 1, 1);
                                final monthEnd = DateTime(nextMonthFirst.year, nextMonthFirst.month, 0);
                                final remainingDaysInMonth = monthEnd.difference(effectiveStart).inDays + 1;

                                return Wrap(
                                  spacing: 8,
                                  runSpacing: 6,
                                  children: [
                                    // 1. Today Only (1 Day Pass)
                                    ChoiceChip(
                                      avatar: const Icon(Icons.wb_sunny_rounded, size: 16),
                                      label: const Text('Today Only (1 Day)'),
                                      selected: _customDurationDays == 1 && _customCustomExpiryDate == null,
                                      onSelected: (selected) {
                                        if (selected) {
                                          setState(() {
                                            _customDurationDays = 1;
                                            _customCustomExpiryDate = null;
                                            _recalculateCustomFeeFromDailyRate(plans);
                                          });
                                        }
                                      },
                                    ),
                                    // 2. Till Month End (Snap to last calendar day of current month)
                                    ChoiceChip(
                                      avatar: const Icon(Icons.event_available_rounded, size: 16),
                                      label: Text('Till Month End ($remainingDaysInMonth Days)'),
                                      selected: _customDurationDays == 0 && _customCustomExpiryDate == null,
                                      onSelected: (selected) {
                                        if (selected) {
                                          setState(() {
                                            _customDurationDays = 0;
                                            _customCustomExpiryDate = null;
                                            _recalculateCustomFeeFromDailyRate(plans);
                                          });
                                        }
                                      },
                                    ),
                                    // 3. Intermediate chips if they fit within current month
                                    if (remainingDaysInMonth >= 7 && remainingDaysInMonth != 7)
                                      ChoiceChip(
                                        label: const Text('7 Days'),
                                        selected: _customDurationDays == 7 && _customCustomExpiryDate == null,
                                        onSelected: (selected) {
                                          if (selected) {
                                            setState(() {
                                              _customDurationDays = 7;
                                              _customCustomExpiryDate = null;
                                              _recalculateCustomFeeFromDailyRate(plans);
                                            });
                                          }
                                        },
                                      ),
                                    if (remainingDaysInMonth >= 15 && remainingDaysInMonth != 15)
                                      ChoiceChip(
                                        label: const Text('15 Days'),
                                        selected: _customDurationDays == 15 && _customCustomExpiryDate == null,
                                        onSelected: (selected) {
                                          if (selected) {
                                            setState(() {
                                              _customDurationDays = 15;
                                              _customCustomExpiryDate = null;
                                              _recalculateCustomFeeFromDailyRate(plans);
                                            });
                                          }
                                        },
                                      ),
                                    // 4. Pick Specific Date... (Strictly capped at current month end)
                                    ChoiceChip(
                                      avatar: const Icon(Icons.event_rounded, size: 16),
                                      label: Text(
                                        _customCustomExpiryDate != null
                                            ? DateFormat('dd MMM yyyy').format(_customCustomExpiryDate!)
                                            : 'Pick Specific Date...',
                                      ),
                                      selected: _customCustomExpiryDate != null,
                                      onSelected: (_) async {
                                        final picked = await showDatePicker(
                                          context: context,
                                          initialDate: _customCustomExpiryDate ?? monthEnd,
                                          firstDate: effectiveStart,
                                          lastDate: monthEnd,
                                          helpText: 'VALIDITY CAPPED TILL MONTH END',
                                        );
                                        if (picked != null) {
                                          setState(() {
                                            _customCustomExpiryDate = picked;
                                            _customDurationDays = picked.difference(effectiveStart).inDays + 1;
                                            _recalculateCustomFeeFromDailyRate(plans);
                                          });
                                        }
                                      },
                                    ),
                                  ],
                                );
                              },
                            ),
                            const SizedBox(height: 14),

                            // Sticky Concession / Recurring Override Container
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.surface,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.7)),
                              ),
                              child: Column(
                                children: [
                                  SwitchListTile.adaptive(
                                    contentPadding: EdgeInsets.zero,
                                    value: _isStickyCustomPrice,
                                    title: const Text('Recurring Concession for Monthly Renewals', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                                    subtitle: Text(
                                      _isStickyCustomPrice
                                          ? 'Student will be allowed to renew each month at this pre-approved ₹${_totalFeeController.text.isEmpty ? "0" : _totalFeeController.text} rate.'
                                          : 'One-time ad-hoc validity. After this custom plan ends, student renews on standard catalog plans.',
                                      style: const TextStyle(fontSize: 11),
                                    ),
                                    onChanged: (v) => setState(() => _isStickyCustomPrice = v),
                                  ),
                                  if (_isStickyCustomPrice) ...[
                                    const SizedBox(height: 8),
                                    ValidatedTextField(
                                      label: 'Concession / Approval Reason (Optional)',
                                      controller: _discountReasonController,
                                      hint: 'e.g. Scholarship, Hardship, Staff Ward',
                                      prefixIcon: const Icon(Icons.verified_user_outlined),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            const SizedBox(height: 14),

                            // 5. Intelligent Per-Day Rate & Total Fee Studio
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Per Day Rate Field
                                Expanded(
                                  flex: 5,
                                  child: ValidatedTextField(
                                    label: 'Per-Day Rate (₹/day) *',
                                    controller: _dailyRateController,
                                    hint: '25',
                                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                    prefixIcon: const Icon(Icons.speed_rounded),
                                    suffixText: '/ day',
                                    onChanged: (_) {
                                      setState(() {
                                        _recalculateCustomFeeFromDailyRate(plans);
                                      });
                                    },
                                    validator: (val) {
                                      final parsed = double.tryParse(val ?? '');
                                      if (parsed == null || parsed <= 0) return 'Invalid rate';
                                      if (parsed > 5000) return 'Max ₹5000/d';
                                      return null;
                                    },
                                  ),
                                ),
                                const SizedBox(width: 12),
                                // Total Plan Fee Field (Bidirectional sync)
                                Expanded(
                                  flex: 6,
                                  child: ValidatedTextField(
                                    label: 'Total Plan Fee (₹) *',
                                    controller: _totalFeeController,
                                    hint: 'Auto-calculated fee',
                                    keyboardType: TextInputType.number,
                                    inputFormatters: AppValidators.amountFormatters,
                                    prefixIcon: const Icon(Icons.currency_rupee_rounded),
                                    onChanged: (val) {
                                      setState(() {
                                        _recalculateDailyRateFromTotalFee(plans);
                                        if (!_isPartialPayment) {
                                          _amountController.text = val;
                                        }
                                      });
                                    },
                                    validator: (val) => AppValidators.amount(
                                      val,
                                      required: true,
                                      min: 1.0,
                                      max: 99999.0,
                                      label: 'Total fee',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),

                            // Preset Rate Chips
                            Builder(
                              builder: (ctx) {
                                double? catalogMonthlyDailyRate;
                                for (final p in plans) {
                                  if (p.durationUnit == DurationUnit.months && p.duration == 1 ||
                                      p.name.toLowerCase().contains('month')) {
                                    if (p.price > 0) {
                                      catalogMonthlyDailyRate = p.price / 30.0;
                                      break;
                                    }
                                  }
                                }

                                final currentRate = double.tryParse(_dailyRateController.text) ?? 0.0;

                                return Wrap(
                                  spacing: 6,
                                  runSpacing: 4,
                                  children: [
                                    if (catalogMonthlyDailyRate != null)
                                      ActionChip(
                                        visualDensity: VisualDensity.compact,
                                        avatar: const Icon(Icons.storefront_rounded, size: 14),
                                        label: Text(
                                          'Base (₹${catalogMonthlyDailyRate.toStringAsFixed(1)}/d)',
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                            color: (currentRate - catalogMonthlyDailyRate).abs() < 0.2 ? theme.colorScheme.primary : null,
                                          ),
                                        ),
                                        backgroundColor: (currentRate - catalogMonthlyDailyRate).abs() < 0.2
                                            ? theme.colorScheme.primary.withValues(alpha: 0.15)
                                            : null,
                                        onPressed: () {
                                          setState(() {
                                            _dailyRateController.text = catalogMonthlyDailyRate!.toStringAsFixed(1);
                                            _recalculateCustomFeeFromDailyRate(plans);
                                          });
                                        },
                                      ),
                                    ...[20.0, 25.0, 30.0, 50.0].map((rate) {
                                      final isSelected = (currentRate - rate).abs() < 0.1;
                                      return ActionChip(
                                        visualDensity: VisualDensity.compact,
                                        label: Text(
                                          '₹${rate.toStringAsFixed(0)}/d${rate == 25.0 ? " (Standard)" : ""}',
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                            color: isSelected ? theme.colorScheme.primary : null,
                                          ),
                                        ),
                                        backgroundColor: isSelected ? theme.colorScheme.primary.withValues(alpha: 0.15) : null,
                                        onPressed: () {
                                          setState(() {
                                            _dailyRateController.text = rate.toStringAsFixed(0);
                                            _recalculateCustomFeeFromDailyRate(plans);
                                          });
                                        },
                                      );
                                    }),
                                  ],
                                );
                              },
                            ),
                            const SizedBox(height: 12),

                            // 6. Live Validity & Pricing Formula Breakdown Banner
                            Builder(
                              builder: (ctx) {
                                final start = _getEffectiveStartDate();
                                final exp = _calculateNewExpiryDate(plans);
                                final diffDays = _calculateCustomDays(plans);
                                final dailyRate = double.tryParse(_dailyRateController.text) ?? 0.0;
                                final totalFee = _effectiveTotalFee;

                                return Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.surface,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: theme.colorScheme.outlineVariant),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(Icons.auto_awesome_rounded, size: 16, color: Colors.orange),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              'Calculated Validity: ${DateFormat('dd MMM yyyy').format(start)} → ${DateFormat('dd MMM yyyy').format(exp)} ($diffDays days)',
                                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Colors.green.withValues(alpha: 0.08),
                                          borderRadius: BorderRadius.circular(6),
                                          border: Border.all(color: Colors.green.withValues(alpha: 0.2)),
                                        ),
                                        child: Text(
                                          'Formula: $diffDays days × ₹${dailyRate.toStringAsFixed(1)}/day = ₹${totalFee.toStringAsFixed(0)} total fee',
                                          style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: Colors.green),
                                        ),
                                      ),
                                      if (_isPartialPayment) ...[
                                        const SizedBox(height: 6),
                                        Text(
                                          'Partial Deposit: Paying ₹${_payingAmount.toStringAsFixed(0)} • Remaining Due: ₹${_calculatedRemainingDue.toStringAsFixed(0)}',
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: _calculatedRemainingDue > 0 ? Colors.deepOrange : Colors.green,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ] else ...[
                      // Catalog Plan Summary Banner
                      Builder(
                        builder: (ctx) {
                          final matching = plans.where((p) => p.id == _selectedPlanId);
                          if (matching.isEmpty) return const SizedBox.shrink();
                          final p = matching.first;
                          final exp = _calculateNewExpiryDate(plans);
                          return Container(
                            margin: const EdgeInsets.only(top: 8),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: theme.dividerColor.withValues(alpha: 0.15)),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.verified_rounded, size: 18, color: Color(0xFF059669)),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    '${p.name} • Standard Fee: ₹${p.price.toStringAsFixed(0)} • Expiry: ${DateFormat('dd MMM yyyy').format(exp)}',
                                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                    const SizedBox(height: 16),

                    // High-Wattage Laptop / AC Power Surcharge Add-on (Blueprint Section 4)
                    Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: _hasPowerSurcharge
                            ? Colors.amber.withValues(alpha: 0.08)
                            : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _hasPowerSurcharge
                              ? Colors.amber.shade700
                              : theme.dividerColor.withValues(alpha: 0.4),
                          width: _hasPowerSurcharge ? 1.5 : 1,
                        ),
                      ),
                      child: SwitchListTile.adaptive(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                        secondary: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: _hasPowerSurcharge ? Colors.amber.shade100 : theme.colorScheme.surface,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.bolt_rounded,
                            color: _hasPowerSurcharge ? Colors.amber.shade900 : theme.colorScheme.onSurfaceVariant,
                            size: 20,
                          ),
                        ),
                        title: Row(
                          children: [
                            const Text('High-Wattage Power / AC Surcharge', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.amber.shade800,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                '+₹${_powerSurchargeAmount.toStringAsFixed(0)}',
                                style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                        subtitle: const Text(
                          'Dedicated socket amenity for gaming laptops, monitors, or personal cooling/heating appliances.',
                          style: TextStyle(fontSize: 11.5),
                        ),
                        value: _hasPowerSurcharge,
                        onChanged: (val) => _togglePowerSurcharge(val),
                      ),
                    ),

                    if (_sectionPriceModifier != 0) ...[
                      Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: _sectionModifierApplied
                              ? Colors.indigo.withValues(alpha: 0.12)
                              : Colors.indigo.withValues(alpha: 0.06),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.indigo.withValues(alpha: _sectionModifierApplied ? 0.45 : 0.25),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.layers_outlined, color: Colors.indigo, size: 20),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '$_sectionTierName Tier Modifier (${_sectionPriceModifier > 0 ? '+' : ''}₹${_sectionPriceModifier.toStringAsFixed(0)}/mo)',
                                    style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    _sectionModifierApplied ? 'Applied to total fee' : 'Optional section-tier fee adjustment',
                                    style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            ActionChip(
                              label: Text(
                                _sectionModifierApplied
                                    ? 'Remove'
                                    : '${_sectionPriceModifier > 0 ? '+' : ''}₹${_sectionPriceModifier.toStringAsFixed(0)}',
                              ),
                              onPressed: () {
                                setState(() {
                                  final applying = !_sectionModifierApplied;
                                  _sectionModifierApplied = applying;
                                  final cur = double.tryParse(_totalFeeController.text) ?? _effectiveTotalFee;
                                  final next = (applying ? cur + _sectionPriceModifier : cur - _sectionPriceModifier)
                                      .clamp(0.0, double.infinity);
                                  _totalFeeController.text = next.round().toString();
                                  if (!_isPartialPayment) {
                                    _amountController.text = next.round().toString();
                                  }
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    ],

                    if (_suggestedLateFine > 0 || _lateFineApplied) ...[
                      Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: _lateFineApplied
                              ? Colors.orange.withValues(alpha: 0.12)
                              : Colors.amber.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: _lateFineApplied
                                ? Colors.orange.withValues(alpha: 0.45)
                                : Colors.amber.withValues(alpha: 0.4),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              _lateFineApplied ? Icons.check_circle_rounded : Icons.warning_amber_rounded,
                              color: Colors.orange.shade700,
                              size: 20,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _lateFineApplied
                                        ? 'Late Fine Applied (+₹${_appliedLateFineAmount.toStringAsFixed(0)})'
                                        : 'Overdue by $_overdueDaysBeyondGrace day(s) past grace period',
                                    style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    'Policy: ₹${_lateFinePerDay.toStringAsFixed(0)}/day • Suggested: ₹${_suggestedLateFine.toStringAsFixed(0)}',
                                    style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            ActionChip(
                              label: Text(_lateFineApplied ? 'Remove' : '+ Apply ₹${_suggestedLateFine.toStringAsFixed(0)}'),
                              backgroundColor: _lateFineApplied
                                  ? Colors.red.withValues(alpha: 0.1)
                                  : Colors.orange.withValues(alpha: 0.18),
                              onPressed: () => _toggleLateFine(!_lateFineApplied),
                            ),
                          ],
                        ),
                      ),
                    ],

                    // Partial Payment Toggle
                    SwitchListTile.adaptive(
                      title: const Text('Partial Payment / Instalment'),
                      subtitle: const Text('Record initial deposit and carry forward pending due'),
                      value: _isPartialPayment,
                      contentPadding: EdgeInsets.zero,
                      onChanged: (val) {
                        setState(() {
                          _isPartialPayment = val;
                          if (!val) {
                            _amountController.text = _netPayableAfterWallet.round().toString();
                          }
                        });
                      },
                    ),
                    const SizedBox(height: 8),

                    if (_isPartialPayment && _selectedPlanId != 'custom') ...[
                      ValidatedTextField(
                        label: 'Total Plan Fee (₹) *',
                        controller: _totalFeeController,
                        keyboardType: TextInputType.number,
                        inputFormatters: AppValidators.amountFormatters,
                        prefixIcon: const Icon(Icons.receipt_outlined),
                        onChanged: (val) {
                        final num = double.tryParse(val) ?? 0.0;
                        setState(() {
                          if (num > 0 && num < _effectiveTotalFee) {
                            _isPartialPayment = true;
                          }
                        });
                      },
                        validator: (val) => AppValidators.amount(
                          val,
                          required: true,
                          min: 1.0,
                          max: 99999.0,
                          label: 'Total fee',
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],

                    ValidatedTextField(
                      label: _isPartialPayment ? 'Paying Now (₹) *' : 'Amount Paid (₹) *',
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      inputFormatters: AppValidators.amountFormatters,
                      prefixIcon: const Icon(Icons.currency_rupee_rounded),
                      onChanged: (val) {
                        final num = double.tryParse(val) ?? 0.0;
                        setState(() {
                          if (num > 0 && num < _netPayableAfterWallet) {
                            _isPartialPayment = true;
                          }
                        });
                      },
                      validator: (val) {
                        final isWalletFull = _appliedWalletCredit >= _effectiveTotalFee && _effectiveTotalFee > 0;
                        final err = AppValidators.amount(
                          val,
                          required: true,
                          min: isWalletFull ? 0.0 : 1.0,
                          max: 99999.0,
                          label: 'Paying amount',
                        );
                        if (err != null) return err;
                        final num = double.tryParse(val!);
                        if (_isPartialPayment && num != null && num > _netPayableAfterWallet) {
                          return 'Paying amount cannot exceed net payable (₹${_netPayableAfterWallet.toStringAsFixed(0)})';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 6),

                    // 1-Tap Quick Amount Chips (Wallet-aware whole-rupee rounding)
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        ActionChip(
                          avatar: const Icon(Icons.done_all_rounded, size: 16),
                          label: Text('Full: ₹${_netPayableAfterWallet.toStringAsFixed(0)}'),
                          onPressed: () {
                            setState(() {
                              _isPartialPayment = false;
                              _amountController.text = _netPayableAfterWallet.round().toString();
                            });
                          },
                        ),
                        ActionChip(
                          avatar: const Icon(Icons.pie_chart_outline_rounded, size: 16),
                          label: Text('50%: ₹${(_netPayableAfterWallet * 0.5).round()}'),
                          onPressed: () {
                            setState(() {
                              _isPartialPayment = true;
                              _amountController.text = (_netPayableAfterWallet * 0.5).round().toString();
                            });
                          },
                        ),
                        ActionChip(
                          avatar: const Icon(Icons.calendar_today_rounded, size: 16),
                          label: Text('25%: ₹${(_netPayableAfterWallet * 0.25).round()}'),
                          onPressed: () {
                            setState(() {
                              _isPartialPayment = true;
                              _amountController.text = (_netPayableAfterWallet * 0.25).round().toString();
                            });
                          },
                        ),
                        ActionChip(
                          avatar: const Icon(Icons.hourglass_top_rounded, size: 16),
                          label: Text('75%: ₹${(_netPayableAfterWallet * 0.75).round()}'),
                          onPressed: () {
                            setState(() {
                              _isPartialPayment = true;
                              _amountController.text = (_netPayableAfterWallet * 0.75).round().toString();
                            });
                          },
                        ),
                      ],
                    ),

                    if (_isPartialPayment || _calculatedRemainingDue > 0) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.amber.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.amber.shade400),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Pending Due Carried Forward:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                const SizedBox(height: 2),
                                Text(
                                  'Total Fee: ₹${_effectiveTotalFee.toStringAsFixed(0)} • Paid: ₹${_payingAmount.toStringAsFixed(0)}',
                                  style: TextStyle(fontSize: 11, color: Colors.amber.shade900),
                                ),
                              ],
                            ),
                            Text(
                              '₹${_calculatedRemainingDue.toStringAsFixed(0)}',
                              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amber.shade900, fontSize: 18),
                            ),
                          ],
                        ),
                      ),
                    ],

                    const SizedBox(height: 16),

                    // Dynamic Payment Method Dropdown
                    DropdownButtonFormField<String>(
                      initialValue: _paymentMethods.contains(_paymentMethod) ? _paymentMethod : (_paymentMethods.isNotEmpty ? _paymentMethods.first : null),
                      decoration: const InputDecoration(
                        labelText: 'Payment Method *',
                        prefixIcon: Icon(Icons.payment_rounded),
                        border: OutlineInputBorder(),
                      ),
                      items: _paymentMethods.map((m) {
                        return DropdownMenuItem(value: m, child: Text(m));
                      }).toList(),
                      onChanged: (val) => setState(() => _paymentMethod = val!),
                      validator: (val) => val == null || val.isEmpty ? 'Select a payment method' : null,
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: () async {
                          await context.push(Routes.adminPaymentMethods);
                          _loadPaymentMethods();
                        },
                        icon: const Icon(Icons.settings_outlined, size: 14),
                        label: const Text('Manage Payment Modes', style: TextStyle(fontSize: 12)),
                      ),
                    ),
                    const SizedBox(height: 6),

                    // Dynamic Reference Details Based On Payment Method
                    if (_paymentMethod.toLowerCase() == 'cash')
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.green.shade400),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.payments_outlined, color: Colors.green.shade700),
                            const SizedBox(width: 10),
                            const Expanded(
                              child: Text(
                                '💵 Cash Payment: Verified & collected in person at reception.',
                                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                              ),
                            ),
                          ],
                        ),
                      )
                    else if (_paymentMethod.toLowerCase().contains('upi') || _paymentMethod.toLowerCase().contains('qr'))
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ValidatedTextField(
                            label: 'UPI Reference / 12-Digit UTR Number *',
                            hint: 'e.g. 429182910281 or Txn Reference ID',
                            controller: _referenceController,
                            prefixIcon: const Icon(Icons.qr_code_2_rounded),
                            inputFormatters: AppValidators.utrFormatters,
                            validator: (v) => AppValidators.utr(v, required: true, label: 'UPI Reference / UTR'),
                          ),
                          const SizedBox(height: 8),
                          OutlinedButton.icon(
                            onPressed: _isScanningScreenshot ? null : _scanUpiScreenshot,
                            icon: _isScanningScreenshot
                                ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                                : const Icon(Icons.document_scanner_rounded, size: 18),
                            label: Text(_isScanningScreenshot ? 'Scanning Screenshot with OCR...' : 'Auto-Fill from UPI Screenshot (OCR)'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Theme.of(context).colorScheme.primary,
                              side: BorderSide(color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4)),
                              padding: const EdgeInsets.symmetric(vertical: 10),
                            ),
                          ),
                        ],
                      )
                    else if (_paymentMethod.toLowerCase().contains('card'))
                      ValidatedTextField(
                        label: 'Card Last 4 Digits / POS Auth Code',
                        hint: 'e.g. 4821 or TXN-9821',
                        controller: _referenceController,
                        prefixIcon: const Icon(Icons.credit_card_rounded),
                        inputFormatters: AppValidators.utrFormatters,
                      )
                    else if (_paymentMethod.toLowerCase().contains('cheque') || _paymentMethod.toLowerCase().contains('dd'))
                      Column(
                        children: [
                          ValidatedTextField(
                            label: 'Cheque / DD Number *',
                            hint: 'e.g. 000492',
                            controller: _referenceController,
                            prefixIcon: const Icon(Icons.receipt_rounded),
                            keyboardType: TextInputType.number,
                            inputFormatters: AppValidators.chequeFormatters,
                            validator: (v) => AppValidators.chequeNumber(v, required: true),
                          ),
                          const SizedBox(height: 12),
                          ValidatedTextField(
                            label: 'Bank Name & Branch *',
                            hint: 'e.g. SBI Main Branch',
                            controller: _bankNameController,
                            prefixIcon: const Icon(Icons.account_balance_rounded),
                            textCapitalization: TextCapitalization.words,
                            validator: (v) => AppValidators.name(v, required: true, label: 'Bank Name'),
                          ),
                        ],
                      )
                    else
                      ValidatedTextField(
                        label: 'Transaction Reference / UTR Number',
                        hint: 'e.g. IMPS/NEFT Ref #',
                        controller: _referenceController,
                        inputFormatters: AppValidators.utrFormatters,
                        prefixIcon: const Icon(Icons.tag_rounded),
                      ),

                    const SizedBox(height: 16),

                    // Extend Validity Switch & Calendar Month Option
                    Builder(builder: (context) {
                      final isAdvance = _studentPlanEndDate != null && _studentPlanEndDate!.isAfter(DateTime.now());

                      return Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SwitchListTile.adaptive(
                              title: const Text('Update & Extend Membership Validity', style: TextStyle(fontWeight: FontWeight.w600)),
                              subtitle: Text(
                                _extendValidity
                                    ? 'New expiry date: ${DateFormat('dd MMMM yyyy').format(_calculateNewExpiryDate(plans))}${isAdvance ? " (⚡ Continuous queue from ${DateFormat('dd MMM yyyy').format((_studentPlanEndDate ?? widget.initialEndDate)!.add(const Duration(days: 1)))})" : ""}'
                                    : (_hasUnpaidCurrentCycle && _studentPlanStartDate != null && _studentPlanEndDate != null
                                        ? 'Covering unpaid current cycle: ${DateFormat('dd MMM yyyy').format(_studentPlanStartDate!)} → ${DateFormat('dd MMM yyyy').format(_studentPlanEndDate!)}. (Turn ON to bill next cycle instead)'
                                        : 'Paying current plan due — current cycle remains active till ${(_studentPlanEndDate ?? widget.initialEndDate) != null ? DateFormat('dd MMM yyyy').format((_studentPlanEndDate ?? widget.initialEndDate)!) : "current end date"}. (Turn ON to extend validity)'),
                              ),
                              value: _extendValidity,
                              contentPadding: EdgeInsets.zero,
                              onChanged: (val) => setState(() {
                                _extendValidity = val;
                                if (val) {
                                  _customStartDate = null;
                                  _customCustomExpiryDate = null;
                                }
                              }),
                            ),
                            if (!_extendValidity && _hasUnpaidCurrentCycle && _studentPlanStartDate != null && _studentPlanEndDate != null) ...[
                              const SizedBox(height: 8),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                decoration: BoxDecoration(
                                  color: Colors.amber.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: Colors.amber.shade700.withValues(alpha: 0.5)),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(Icons.info_outline_rounded, size: 16, color: Colors.amber.shade900),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Text(
                                            'Current Unpaid Cycle: ${DateFormat('dd MMM yyyy').format(_studentPlanStartDate!)} → ${DateFormat('dd MMM yyyy').format(_studentPlanEndDate!)}',
                                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.amber.shade900),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      'No payment/receipt found for this period yet. Recording now covers these exact dates instead of advancing to next month.',
                                      style: TextStyle(fontSize: 11, color: Colors.amber.shade900.withValues(alpha: 0.85)),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            if (_extendValidity) ...[
                              Builder(builder: (context) {
                                final effectiveDesk = _studentSeatId ?? _studentPreviousSeatId;
                                if (effectiveDesk == null || effectiveDesk.isEmpty) return const SizedBox.shrink();
                                return Column(
                                  children: [
                                    const Divider(height: 16),
                                    Row(
                                      children: [
                                        Icon(Icons.chair_rounded, size: 16, color: theme.colorScheme.primary),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            _studentSeatId != null
                                                ? 'Seat Continuity: Retains Seat ${SeatHelper.formatSeatLabel(seatId: _studentSeatId)} ✓'
                                                : 'Seat Recovery: Will auto-reclaim previous Seat ${SeatHelper.formatSeatLabel(seatId: _studentPreviousSeatId)} if free ✓',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: theme.colorScheme.primary,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                );
                              }),
                            ],
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 16),

                    ValidatedTextField(
                      label: 'Admin Notes (Optional)',
                      controller: _notesController,
                      prefixIcon: const Icon(Icons.note_alt_outlined),
                      maxLines: 2,
                    ),
                    const SizedBox(height: 16),

                    // Receipt Generation Toggle
                    SwitchListTile.adaptive(
                      title: const Text('Generate Official Receipt'),
                      subtitle: const Text('Issues sequential receipt number and PDF record'),
                      value: _generateReceipt,
                      contentPadding: EdgeInsets.zero,
                      onChanged: (val) => setState(() => _generateReceipt = val),
                    ),
                    const SizedBox(height: 12),

                    // Itemized Fee & Validity Summary Card
                    Builder(builder: (context) {
                      final newStart = _getEffectiveStartDate();
                      final newEnd = _calculateNewExpiryDate(plans);
                      return Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.7)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Payment & Validity Summary',
                              style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Total Plan Fee:', style: TextStyle(fontSize: 12.5, color: Colors.grey)),
                                Text('₹${_effectiveTotalFee.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12.5)),
                              ],
                            ),
                            if (_appliedWalletCredit > 0) ...[
                              const SizedBox(height: 4),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text('Wallet Credit Applied:', style: TextStyle(fontSize: 12.5, color: Color(0xFF15803D))),
                                  Text('-₹${_appliedWalletCredit.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12.5, color: Color(0xFF15803D))),
                                ],
                              ),
                            ],
                            const Divider(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Net Payable:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
                                Text('₹${_netPayableAfterWallet.toStringAsFixed(0)}', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: theme.colorScheme.primary)),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Validity Period:', style: TextStyle(fontSize: 12, color: Colors.grey)),
                                Text(
                                  _extendValidity
                                      ? '${DateFormat('dd MMM yy').format(newStart)} → ${DateFormat('dd MMM yy').format(newEnd)}'
                                      : 'Remains till ${DateFormat('dd MMM yy').format(_studentPlanEndDate ?? newEnd)}',
                                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 18),

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: FilledButton.icon(
                        onPressed: _isLoading ? null : () => _save(plans),
                        icon: _isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                              )
                            : const Icon(Icons.receipt_long_rounded),
                        label: Text(
                          _isLoading
                              ? 'Recording Payment...'
                              : (_generateReceipt
                                  ? (_isPartialPayment
                                      ? 'Record Instalment & Receipt'
                                      : 'Record Payment & Receipt')
                                  : (_isPartialPayment
                                      ? 'Record Instalment (No Receipt)'
                                      : 'Record Payment (No Receipt)')),
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          ),
          if (_isLoading)
            const Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: LinearProgressIndicator(minHeight: 3),
            ),
          if (_isLoading)
            Positioned(
              top: 12,
              left: 0,
              right: 0,
              child: Center(
                child: Material(
                  elevation: 4,
                  borderRadius: BorderRadius.circular(20),
                  color: theme.colorScheme.inverseSurface,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: theme.colorScheme.onInverseSurface,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Recording payment...',
                          style: TextStyle(
                            color: theme.colorScheme.onInverseSurface,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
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
    );
  }

  Widget _buildExpressCashTerminal(
    BuildContext context,
    ThemeData theme,
    List<PlanModel> plans,
  ) {
    final effectiveStart = _getEffectiveStartDate();
    final effectiveEnd = _calculateNewExpiryDate(plans);
    final isDark = theme.brightness == Brightness.dark;
    final allSeats = ref.watch(allSeatsProvider);
    final matchedSeat = (_studentSeatId != null && _studentSeatId!.isNotEmpty)
        ? allSeats.where((seat) => seat.id == _studentSeatId).firstOrNull
        : null;
    final seatLabel = (_studentSeatId != null && _studentSeatId!.isNotEmpty)
        ? SeatHelper.formatSeatLabel(
            seatId: _studentSeatId,
            rawLabel: matchedSeat?.label,
          )
        : 'Unassigned';
    final matchedPlan = (_selectedPlanId != null && _selectedPlanId != 'custom')
        ? plans.where((p) => p.id == _selectedPlanId).firstOrNull
        : null;
    final isDueOnly = !_extendValidity && (widget.pendingDue ?? 0) > 0;
    final lockedFee = isDueOnly
        ? widget.pendingDue!
        : (_effectiveTotalFee > 0
            ? _effectiveTotalFee
            : (matchedPlan?.price ?? 0.0));
    final netCollectAmount = (lockedFee - _appliedWalletCredit).clamp(0.0, 99999.0);
    final isZeroBlocked = netCollectAmount <= 0 && _appliedWalletCredit <= 0;
    final planChipLabel = isDueOnly
        ? 'PENDING DUE'
        : (matchedPlan != null
            ? '${matchedPlan.name.toUpperCase()} • ${matchedPlan.duration} ${(matchedPlan.duration == 1 && matchedPlan.durationUnit.name.endsWith('s')) ? matchedPlan.durationUnit.name.substring(0, matchedPlan.durationUnit.name.length - 1).toUpperCase() : matchedPlan.durationUnit.name.toUpperCase()}'
            : (_selectedPlanName?.isNotEmpty == true ? _selectedPlanName!.toUpperCase() : 'SELECT PLAN'));

    return Card(
      elevation: 0,
      color: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.green.withValues(alpha: 0.4), width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Mode Header Badge
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.flash_on_rounded, size: 14, color: Colors.green),
                      SizedBox(width: 4),
                      Text(
                        '10-SECOND CHECKOUT',
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.w800,
                          fontSize: 11,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Text(
                  _paymentMethod.toLowerCase().contains('cash')
                      ? 'Cash at Reception'
                      : '$_paymentMethod Checkout',
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Locked Plan Amount Display (Read-Only in Quick Mode)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF132E23) : const Color(0xFFF0FDF4),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.green.shade400.withValues(alpha: 0.5)),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: (isZeroBlocked ? Colors.orange : Colors.green).withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      planChipLabel,
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.6,
                        color: isZeroBlocked
                            ? (isDark ? Colors.orange.shade300 : Colors.orange.shade900)
                            : (isDark ? Colors.green.shade300 : Colors.green.shade900),
                      ),
                    ),
                  ),
                  Text(
                    'AMOUNT TO COLLECT (LOCKED)',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                      color: isDark ? Colors.green.shade300 : Colors.green.shade800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '₹',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.green.shade300 : Colors.green.shade800,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        netCollectAmount.toStringAsFixed(0),
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.w900,
                          color: isDark ? Colors.green.shade300 : Colors.green.shade800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    isZeroBlocked
                        ? 'No plan price resolved yet — tap Customize to select a plan'
                        : 'Exact plan fee • Tap Customize for partial payment or discount',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: isZeroBlocked
                          ? (isDark ? Colors.orange.shade200 : Colors.orange.shade900)
                          : (isDark ? Colors.green.shade200 : Colors.green.shade900.withValues(alpha: 0.75)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Dynamic Payment Method Selector for Quick Terminal
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.25),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.payment_rounded, size: 16, color: theme.colorScheme.primary),
                      const SizedBox(width: 6),
                      Text(
                        'Payment Method',
                        style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _paymentMethods.map((m) {
                      final isSelected = _paymentMethod.toLowerCase() == m.toLowerCase();
                      IconData iconData = Icons.payments_outlined;
                      if (m.toLowerCase().contains('upi') || m.toLowerCase().contains('qr')) {
                        iconData = Icons.qr_code_2_rounded;
                      } else if (m.toLowerCase().contains('card')) {
                        iconData = Icons.credit_card_rounded;
                      } else if (m.toLowerCase().contains('bank')) {
                        iconData = Icons.account_balance_rounded;
                      }
                      return ChoiceChip(
                        avatar: Icon(iconData, size: 15),
                        label: Text(m, style: const TextStyle(fontSize: 12)),
                        selected: isSelected,
                        onSelected: (selected) {
                          if (selected) setState(() => _paymentMethod = m);
                        },
                      );
                    }).toList(),
                  ),
                  if (!_paymentMethod.toLowerCase().contains('cash')) ...[
                    const SizedBox(height: 12),
                    ValidatedTextField(
                      label: _paymentMethod.toLowerCase().contains('upi')
                          ? 'UPI Reference / 12-Digit UTR Number *'
                          : 'Transaction Reference / Auth Code',
                      hint: _paymentMethod.toLowerCase().contains('upi')
                          ? 'e.g. 429182910281 or Txn Reference ID'
                          : 'e.g. TXN-1029384',
                      controller: _referenceController,
                      prefixIcon: Icon(_paymentMethod.toLowerCase().contains('upi') ? Icons.qr_code_2_rounded : Icons.tag_rounded),
                      inputFormatters: _paymentMethod.toLowerCase().contains('upi') ? AppValidators.utrFormatters : null,
                      validator: (v) => _paymentMethod.toLowerCase().contains('upi')
                          ? AppValidators.utr(v, required: true, label: 'UPI Reference / UTR')
                          : null,
                    ),
                    if (_paymentMethod.toLowerCase().contains('upi')) ...[
                      const SizedBox(height: 6),
                      OutlinedButton.icon(
                        onPressed: _isScanningScreenshot ? null : _scanUpiScreenshot,
                        icon: _isScanningScreenshot
                            ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2))
                            : const Icon(Icons.document_scanner_rounded, size: 16),
                        label: Text(_isScanningScreenshot ? 'Scanning Screenshot...' : 'Auto-Fill from UPI Screenshot (OCR)'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: theme.colorScheme.primary,
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          textStyle: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Breakdown / Execution Summary
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _expressRow(
                    Icons.chair_rounded,
                    'Desk Allocation',
                    seatLabel,
                    Colors.teal,
                  ),
                  const Divider(height: 16),
                  _expressRow(
                    Icons.date_range_rounded,
                    'Continuous Pass Validity',
                    '${DateFormat('dd MMM').format(effectiveStart)} → ${DateFormat('dd MMM yyyy').format(effectiveEnd)}',
                    Colors.blue,
                  ),
                  const Divider(height: 16),
                  _expressRow(
                    Icons.receipt_long_rounded,
                    'Official GST / PDF Receipt',
                    'Auto-Generated with QR',
                    Colors.orange,
                  ),
                  const Divider(height: 16),
                  _expressRow(
                    Icons.chat_bubble_outline_rounded,
                    'Instant WhatsApp Dispatch',
                    widget.studentPhone.isNotEmpty ? widget.studentPhone : 'On Record',
                    Colors.green,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Instant 1-Tap Action Button
            SizedBox(
              height: 54,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  elevation: 2,
                ),
                onPressed: (_isLoading || isZeroBlocked) ? null : () => _save(plans),
                icon: _isLoading
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : const Icon(Icons.flash_on_rounded, size: 22),
                label: Text(
                  _isLoading
                      ? 'Issuing Official Receipt...'
                      : (isZeroBlocked
                          ? 'Select Plan in Customize to Collect'
                          : (_paymentMethod.toLowerCase() == 'cash'
                              ? 'Collect ₹${netCollectAmount.toStringAsFixed(0)} Cash & Issue Receipt'
                              : 'Record ₹${netCollectAmount.toStringAsFixed(0)} $_paymentMethod & Issue Receipt')),
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Switch to Advanced Mode text button
            Center(
              child: TextButton.icon(
                onPressed: () {
                  setState(() => _entryMode = PaymentEntryMode.advancedBilling);
                },
                icon: const Icon(Icons.tune_rounded, size: 16),
                label: const Text('Need UPI screenshot, partial dues or custom dates? Open Advanced Billing Studio'),
                style: TextButton.styleFrom(
                  foregroundColor: theme.colorScheme.primary,
                  textStyle: const TextStyle(fontSize: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _expressRow(IconData icon, String label, String value, Color iconColor) {
    return Row(
      children: [
        Icon(icon, size: 17, color: iconColor),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
          ),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  void _openSettingsSheet(BuildContext context) {
    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                child: Row(
                  children: [
                    const Icon(Icons.settings_suggest_rounded),
                    const SizedBox(width: 8),
                    Text('Payment & Receipt Settings', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.receipt_long_rounded, color: Colors.indigo),
                title: const Text('Customize Receipt Template'),
                subtitle: const Text('Configure official stamp, watermark, custom terms & footer'),
                onTap: () {
                  Navigator.pop(ctx);
                  context.push(Routes.adminReceiptTemplate);
                },
              ),
              ListTile(
                leading: const Icon(Icons.payment_rounded, color: Colors.teal),
                title: const Text('Manage Payment Modes'),
                subtitle: const Text('Enable / disable payment modes or add custom payment types'),
                onTap: () async {
                  Navigator.pop(ctx);
                  await context.push(Routes.adminPaymentMethods);
                  _loadPaymentMethods();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

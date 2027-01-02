import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:study_library/services/biometric_service.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/features/dashboard/presentation/widgets/in_app_alert_thread_sheet.dart';

import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/features/seats/presentation/providers/seat_providers.dart';
import 'package:study_library/features/plans/presentation/providers/plan_providers.dart';
import 'package:study_library/features/students/presentation/providers/student_providers.dart';
import 'package:study_library/features/payments/presentation/screens/record_payment_screen.dart';
import 'package:study_library/features/payments/presentation/screens/edit_payment_screen.dart';
import 'package:study_library/services/image_service.dart';
import 'package:study_library/core/widgets/styled_document_image.dart';
import 'package:study_library/services/form_config_service.dart';
import 'package:study_library/services/message_template_service.dart';
import 'package:study_library/services/student_intelligence_service.dart';
import 'package:study_library/features/id_cards/presentation/screens/id_card_preview_screen.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/models/plan_model.dart';
import 'package:study_library/models/payment_model.dart';
import 'package:study_library/services/plan_calculator_service.dart';
import 'package:study_library/models/seat_model.dart';
import 'package:study_library/models/receipt_model.dart';
import 'package:flutter/services.dart';
import 'package:study_library/core/security/encryption_service.dart';
import 'package:study_library/core/security/audit_logger.dart';
import 'package:study_library/models/wallet_transaction_model.dart';
import 'package:study_library/services/wallet_ledger_service.dart';
import 'package:study_library/core/widgets/wallet_passbook_card.dart';
import 'package:study_library/features/students/presentation/widgets/student_detail_primitives.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:study_library/services/whatsapp_service.dart';
import 'package:study_library/services/soundbox_service.dart';
import 'package:study_library/core/utils/app_date_utils.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:study_library/features/settings/presentation/providers/settings_provider.dart';
import 'package:study_library/services/sms_service.dart';
import 'package:study_library/services/telegram_service.dart';
import 'package:study_library/core/utils/error_formatter.dart';
import 'package:study_library/services/messaging_hub_service.dart';
import 'package:study_library/services/app_notification_service.dart';
import 'package:study_library/features/receipts/presentation/screens/receipt_preview_screen.dart';
import 'package:study_library/features/receipts/data/repositories/receipt_repository.dart';
import 'package:study_library/core/widgets/cozy_pressable.dart';
import 'package:study_library/features/seats/presentation/widgets/seat_assignment_map_sheet.dart';
import 'package:study_library/features/staff/presentation/providers/staff_providers.dart';
import 'package:study_library/features/requests/presentation/widgets/admin_document_studio_dialog.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:study_library/services/waiting_list_promotion_service.dart';
import 'package:study_library/models/waiting_list_model.dart';
part 'student_detail_membership_dialogs.dart';
part 'student_detail_plan_dialogs.dart';


class StudentDetailScreen extends ConsumerStatefulWidget {
  final String studentId;
  final bool isEmbeddedInSplitView;
  final StudentModel? preloadedStudent;

  const StudentDetailScreen({
    super.key,
    required this.studentId,
    this.isEmbeddedInSplitView = false,
    this.preloadedStudent,
  });

  @override
  ConsumerState<StudentDetailScreen> createState() => _StudentDetailScreenState();
}

class _StudentDetailScreenState extends ConsumerState<StudentDetailScreen> {
  StudentModel? student;
  bool isLoading = true;
  bool _isGovIdVisible = false;
  String seatLabel = '';
  String sectionName = '';
  String previousSeatLabel = '';
  bool? previousSeatAvailable;
  String previousSectionName = '';
  int? sectionCols;
  String planName = '';
  double planPrice = 0;
  double lastPaidAmount = 0.0;
  String lastPaymentMethod = 'Cash';
  double totalPaidAmount = 0.0;
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _studentSub;

  @override
  void initState() {
    super.initState();
    if (widget.preloadedStudent != null) {
      student = widget.preloadedStudent;
      isLoading = false;
      if (student!.seatId != null && student!.seatId!.isNotEmpty) {
        seatLabel = SeatHelper.formatSeatNumberOnly(seatId: student!.seatId);
      }
      if (student!.previousSeatId != null && student!.previousSeatId!.isNotEmpty) {
        previousSeatLabel = SeatHelper.formatSeatNumberOnly(seatId: student!.previousSeatId);
      }
    }
    final initialLibId = ref.read(currentLibraryIdProvider) ?? CurrentLibraryNotifier.defaultLibraryId;
    _attachLiveStudentStream(initialLibId);
    _loadStudent(overrideLibId: initialLibId);
  }

  void _attachLiveStudentStream(String libraryId) {
    if (libraryId.isEmpty || widget.studentId.isEmpty) return;
    _studentSub?.cancel();
    _studentSub = FirebaseFirestore.instance
        .collection('libraries')
        .doc(libraryId)
        .collection('students')
        .doc(widget.studentId)
        .snapshots()
        .handleError((_) {})
        .listen((doc) {
      if (!mounted || !doc.exists || doc.data() == null) return;
      final live = StudentModel.fromJson({...doc.data()!, 'id': doc.id});
      setState(() {
        student = live;
        isLoading = false;
      });
    });
  }

  @override
  void dispose() {
    _studentSub?.cancel();
    super.dispose();
  }

  Future<void> _loadStudent({String? overrideLibId}) async {
    final libraryId = overrideLibId ?? ref.read(currentLibraryIdProvider) ?? CurrentLibraryNotifier.defaultLibraryId;
    if (libraryId.isEmpty || widget.studentId.isEmpty) {
      if (mounted) setState(() => isLoading = false);
      return;
    }

    try {
      DocumentSnapshot<Map<String, dynamic>>? doc;
      try {
        doc = await FirebaseFirestore.instance
            .collection('libraries')
            .doc(libraryId)
            .collection('students')
            .doc(widget.studentId)
            .get()
            .timeout(const Duration(seconds: 6));
      } catch (_) {}

      // Fallback 1: Check defaultLibraryId if different
      if ((doc == null || !doc.exists || doc.data() == null) &&
          libraryId != CurrentLibraryNotifier.defaultLibraryId) {
        try {
          final fallbackDoc = await FirebaseFirestore.instance
              .collection('libraries')
              .doc(CurrentLibraryNotifier.defaultLibraryId)
              .collection('students')
              .doc(widget.studentId)
              .get()
              .timeout(const Duration(seconds: 4));
          if (fallbackDoc.exists && fallbackDoc.data() != null) {
            doc = fallbackDoc;
          }
        } catch (_) {}
      }

      // Fallback 2: Check collectionGroup('students')
      if (doc == null || !doc.exists || doc.data() == null) {
        try {
          final groupSnap = await FirebaseFirestore.instance
              .collectionGroup('students')
              .where(FieldPath.documentId, isEqualTo: widget.studentId)
              .limit(1)
              .get();
          if (groupSnap.docs.isNotEmpty) {
            doc = groupSnap.docs.first as DocumentSnapshot<Map<String, dynamic>>;
          }
        } catch (_) {}
      }
      final studentDoc = doc;
      if (studentDoc != null && studentDoc.exists && studentDoc.data() != null) {
        final data = studentDoc.data()!;
        final rawGovId = data['govIdNumber']?.toString() ?? '';
        final decryptedGovId = EncryptionService.safeDecryptGovId(rawGovId, libraryId);
        final s = StudentModel.fromJson({
          ...data,
          'id': studentDoc.id,
          'govIdNumber': decryptedGovId,
        });
        
        // Load seat + section names safely
        String loadedSeatLabel = (s.seatId != null && s.seatId!.isNotEmpty) ? (data['seatLabel']?.toString() ?? '') : '';
        String loadedSectionName = (s.seatId != null && s.seatId!.isNotEmpty) ? (data['sectionName']?.toString() ?? '') : '';
        int? loadedSectionCols;
        if (s.seatId != null && s.seatId!.isNotEmpty) {
          String? effectiveSectionId = s.sectionId;
          if (effectiveSectionId == null || effectiveSectionId.isEmpty) {
            try {
              final secSnap = await FirebaseFirestore.instance
                  .collection('libraries').doc(libraryId)
                  .collection('sections').get();
              for (final sec in secSnap.docs) {
                final seatDoc = await sec.reference.collection('seats').doc(s.seatId).get();
                if (seatDoc.exists) {
                  effectiveSectionId = sec.id;
                  loadedSectionName = sec.data()['name'] ?? 'Section';
                  loadedSeatLabel = seatDoc.data()?['label'] ?? 'Seat';
                  loadedSectionCols = (sec.data()['cols'] ?? sec.data()['columns']) as int?;
                  studentDoc.reference.update({
                    'sectionId': effectiveSectionId,
                    'seatLabel': loadedSeatLabel,
                    'sectionName': loadedSectionName,
                  }).ignore();
                  break;
                }
              }
            } catch (_) {}
          } else {
            try {
              final sectionDoc = await FirebaseFirestore.instance
                  .collection('libraries').doc(libraryId)
                  .collection('sections').doc(effectiveSectionId)
                  .get();
              if (sectionDoc.exists) {
                loadedSectionName = sectionDoc.data()?['name'] ?? 'Unknown Section';
                loadedSectionCols = (sectionDoc.data()?['cols'] ?? sectionDoc.data()?['columns']) as int?;
              }
            } catch (_) {}
            
            try {
              final seatDoc = await FirebaseFirestore.instance
                  .collection('libraries').doc(libraryId)
                  .collection('sections').doc(effectiveSectionId)
                  .collection('seats').doc(s.seatId)
                  .get();
              if (seatDoc.exists) {
                loadedSeatLabel = seatDoc.data()?['label'] ?? 'Unknown Seat';
              }
            } catch (_) {}
          }
        } else {
          // Resilient Lookup: Check if any seat in the library is bound to this student
          try {
            final secSnap = await FirebaseFirestore.instance
                .collection('libraries').doc(libraryId)
                .collection('sections').get();
            for (final sec in secSnap.docs) {
              final occupiedSeatsSnap = await sec.reference
                  .collection('seats')
                  .where('studentId', isEqualTo: s.id)
                  .get();
              if (occupiedSeatsSnap.docs.isNotEmpty) {
                final seatDoc = occupiedSeatsSnap.docs.first;
                final seatData = seatDoc.data();
                loadedSeatLabel = seatData['label']?.toString() ?? seatData['seatNumber']?.toString() ?? seatDoc.id;
                loadedSectionName = sec.data()['name'] ?? 'Section';
                loadedSectionCols = (sec.data()['cols'] ?? sec.data()['columns']) as int?;
                studentDoc.reference.update({
                  'seatId': seatDoc.id,
                  'sectionId': sec.id,
                  'seatLabel': loadedSeatLabel,
                  'sectionName': loadedSectionName,
                  'previousSeatId': seatDoc.id,
                  'previousSectionId': sec.id,
                  'updatedAt': FieldValue.serverTimestamp(),
                }).ignore();
                break;
              }
            }
          } catch (_) {}
        }

        // Load previous seat + section names safely (for Restore Desk accuracy)
        String loadedPreviousSeatLabel = data['previousSeatLabel']?.toString() ?? '';
        String loadedPreviousSectionName = data['previousSectionName']?.toString() ?? '';
        bool? loadedPreviousSeatAvailable;
        if (s.previousSeatId != null && s.previousSeatId!.isNotEmpty) {
          final prevSecId = s.previousSectionId;
          if (prevSecId != null && prevSecId.isNotEmpty) {
            try {
              final prevSecDoc = await FirebaseFirestore.instance
                  .collection('libraries').doc(libraryId)
                  .collection('sections').doc(prevSecId)
                  .get();
              if (prevSecDoc.exists) {
                loadedPreviousSectionName = prevSecDoc.data()?['name'] ?? '';
                final prevCols = (prevSecDoc.data()?['cols'] ?? prevSecDoc.data()?['columns']) as int?;
                final prevSeatDoc = await prevSecDoc.reference.collection('seats').doc(s.previousSeatId).get();
                if (prevSeatDoc.exists) {
                  final prevData = prevSeatDoc.data() ?? {};
                  loadedPreviousSeatLabel = prevData['label']?.toString() ?? '';
                  final prevOccupant = prevData['studentId']?.toString() ?? '';
                  final prevStatus = (prevData['status']?.toString() ?? 'available').toLowerCase();
                  loadedPreviousSeatAvailable = prevStatus == 'available' && prevOccupant.isEmpty;
                } else if (prevCols != null && prevCols > 0) {
                  loadedPreviousSeatLabel = SeatHelper.formatSeatNumberOnly(seatId: s.previousSeatId, cols: prevCols);
                }
              }
            } catch (_) {}
          }
        }

        // Load plan name safely
        String loadedPlanName = '';
        double loadedPlanPrice = 0;
        if (s.planId != null && s.planId!.isNotEmpty) {
          if (s.planId == 'custom') {
            loadedPlanName = s.customPlanName?.isNotEmpty == true ? s.customPlanName! : 'Custom Plan';
            loadedPlanPrice = s.customPlanFee ?? 0;
          } else {
            try {
              final planDoc = await FirebaseFirestore.instance
                  .collection('libraries').doc(libraryId)
                  .collection('plans').doc(s.planId)
                  .get();
              if (planDoc.exists) {
                loadedPlanName = planDoc.data()?['name'] ?? 'Unknown Plan';
                loadedPlanPrice = (planDoc.data()?['price'] ?? 0).toDouble();
              }
            } catch (_) {}
          }
        }

        // Safely query payment ledger for accurate last paid amount & method
        double loadedLastPaid = 0.0;
        String loadedLastMethod = 'Cash';
        double loadedTotalPaid = 0.0;
        try {
          final paymentsSnap = await FirebaseFirestore.instance
              .collection('libraries')
              .doc(libraryId)
              .collection('payments')
              .where('studentId', isEqualTo: widget.studentId)
              .get()
              .timeout(const Duration(seconds: 4));

          DateTime? latestDate;
          for (final pDoc in paymentsSnap.docs) {
            final pData = pDoc.data();
            final pStatus = pData['status']?.toString();
            if (pStatus == 'refunded' || pStatus == 'voided' || pStatus == 'cancelled') continue;
            final amt = (pData['amount'] as num?)?.toDouble() ?? 0.0;
            loadedTotalPaid += amt;
            final pDate = (pData['date'] as Timestamp?)?.toDate() ?? DateTime.fromMillisecondsSinceEpoch(0);
            if (latestDate == null || pDate.isAfter(latestDate)) {
              latestDate = pDate;
              loadedLastPaid = amt;
              loadedLastMethod = pData['method']?.toString() ?? pData['paymentMethod']?.toString() ?? 'Cash';
            }
          }
        } catch (_) {}

        if (mounted) {
          final effectivePrice = loadedPlanPrice > 0
              ? loadedPlanPrice
              : (loadedTotalPaid > 0 ? (loadedTotalPaid + (s.pendingDueBalance ?? 0.0)) : 0.0);
          setState(() {
            student = s;
            seatLabel = loadedSeatLabel;
            sectionName = loadedSectionName;
            previousSeatLabel = loadedPreviousSeatLabel;
          previousSeatAvailable = loadedPreviousSeatAvailable;
            previousSectionName = loadedPreviousSectionName;
            sectionCols = loadedSectionCols;
            planName = loadedPlanName;
            planPrice = effectivePrice;
            lastPaidAmount = loadedLastPaid;
            lastPaymentMethod = loadedLastMethod;
            totalPaidAmount = loadedTotalPaid;
            isLoading = false;
          });

          _startLiveStudentSubscription(libraryId);
        }
      } else {
        if (mounted) setState(() => isLoading = false);
      }
    } catch (e) {
      debugPrint('Error loading student: $e');
      if (mounted) setState(() => isLoading = false);
    }
  }

  void _startLiveStudentSubscription(String libraryId) {
    if (_studentSub != null) return;
    _studentSub = FirebaseFirestore.instance
        .collection('libraries')
        .doc(libraryId)
        .collection('students')
        .doc(widget.studentId)
        .snapshots()
        .listen((snap) {
      if (!snap.exists || snap.data() == null || !mounted) return;
      final data = snap.data()!;
      final rawGovId = data['govIdNumber']?.toString() ?? '';
      final decryptedGovId = EncryptionService.safeDecryptGovId(rawGovId, libraryId);
      final s = StudentModel.fromJson({
        ...data,
        'id': snap.id,
        'govIdNumber': decryptedGovId,
      });
      if (mounted) {
        setState(() {
          student = s;
          if (data['seatLabel'] != null && data['seatLabel'].toString().isNotEmpty) {
            seatLabel = data['seatLabel'].toString();
          }
          if (data['sectionName'] != null && data['sectionName'].toString().isNotEmpty) {
            sectionName = data['sectionName'].toString();
          }
          if (data['previousSeatLabel'] != null && data['previousSeatLabel'].toString().isNotEmpty) {
            previousSeatLabel = data['previousSeatLabel'].toString();
          }
          if (data['previousSectionName'] != null && data['previousSectionName'].toString().isNotEmpty) {
            previousSectionName = data['previousSectionName'].toString();
          }
        });
      }
    }, onError: (_) {});
  }

  Color _getStatusColor(MembershipStatus status) {
    switch (status) {
      case MembershipStatus.active:
        return Colors.green;
      case MembershipStatus.expired:
      case MembershipStatus.blocked:
        return Colors.red;
      case MembershipStatus.grace:
        return Colors.orange;
      case MembershipStatus.pending:
        return Colors.blue;
      case MembershipStatus.inactive:
      case MembershipStatus.archived:
        return Colors.grey;
    }
  }

  void _showWhatsAppSheet(BuildContext context, StudentModel s) {
    final library = ref.read(currentLibraryProvider).value;
    final libraryName = library?.name ?? '';
    final upiId = library?.upiId.trim() ?? '';
    final helplinePhone = library?.phone.trim() ?? '';
    final whatsapp = ref.read(whatsappServiceProvider);

    final graceSettings = ref.watch(gracePeriodSettingsStreamProvider).value;
    final graceDays = AppDateUtils.resolveGraceDays(graceSettings, planId: s.planId);
    final effStatus = s.effectiveStatusWithGrace(graceDays);
    final isStatusActive = effStatus == MembershipStatus.active;
    final isStatusGrace = effStatus == MembershipStatus.grace;
    final isStatusExpired = effStatus == MembershipStatus.expired;
    final isStatusPending = effStatus == MembershipStatus.pending;
    final isStatusInactive = effStatus == MembershipStatus.inactive;
    final isStatusArchived = effStatus == MembershipStatus.archived;
    final isStatusBlocked = effStatus == MembershipStatus.blocked;

    final daysLeft = s.daysRemaining;
    final storedDue = s.pendingDueBalance ?? 0.0;
    final bool isUnpaidCurrentCycle = storedDue <= 0 &&
        totalPaidAmount <= 0 &&
        s.planStartDate != null &&
        s.planEndDate != null &&
        !isStatusPending &&
        !isStatusArchived &&
        !isStatusBlocked;
    final bool isAutoRenewalDue = storedDue <= 0 &&
        (isStatusGrace || isStatusExpired || isUnpaidCurrentCycle) &&
        s.planEndDate != null;
    final double autoRenewalFee =
        ((s.planId == 'custom' || s.isStickyCustomPrice) && (s.customPlanFee ?? 0) > 0)
            ? s.customPlanFee!
            : (planPrice + (s.hasPowerSurcharge ? (s.powerSurchargeAmount ?? 0.0) : 0.0));
    final due = storedDue > 0 ? storedDue : (isAutoRenewalDue ? autoRenewalFee : 0.0);
    final hasDue = due > 0;
    final isExpiringSoon = isStatusActive && (daysLeft != null && daysLeft <= 7);
    final isMarathi = (library?.templateLanguage ?? 'mr') == 'mr';

    // 1. Resolve Human-Friendly Admission / Member ID (never raw 20-char Firestore UIDs)
    final rawMemberId = s.membershipNumber?.trim() ?? '';
    final friendlyMemberId = rawMemberId.isNotEmpty
        ? rawMemberId
        : (s.rollNumber?.trim().isNotEmpty == true
            ? s.rollNumber!.trim()
            : (s.customFields['admissionNo']?.toString().trim().isNotEmpty == true
                ? s.customFields['admissionNo'].toString().trim()
                : (s.customFields['admissionId']?.toString().trim().isNotEmpty == true
                    ? s.customFields['admissionId'].toString().trim()
                    : (s.customFields['membershipNo']?.toString().trim().isNotEmpty == true
                        ? s.customFields['membershipNo'].toString().trim()
                        : (s.id.length > 10 ? 'CC-${s.id.substring(0, 6).toUpperCase()}' : s.id)))));

    // 2. Resolve Human-Friendly Plan Name (never raw 20-char Firestore Plan doc IDs)
    String resolvedPlan = planName.trim();
    if (resolvedPlan.isEmpty && s.planId != null && s.planId!.isNotEmpty) {
      if (s.customPlanName?.trim().isNotEmpty == true) {
        resolvedPlan = s.customPlanName!.trim();
      } else {
        final plans = ref.read(plansStreamProvider).value ?? [];
        final matched = plans.where((p) => p.id == s.planId).firstOrNull;
        if (matched != null) {
          resolvedPlan = matched.name;
        }
      }
    }
    final friendlyPlanName = (resolvedPlan.isNotEmpty && resolvedPlan.length < 25 && !RegExp(r'^[a-zA-Z0-9]{18,}$').hasMatch(resolvedPlan))
        ? resolvedPlan
        : (s.customPlanName?.trim().isNotEmpty == true && !RegExp(r'^[a-zA-Z0-9]{18,}$').hasMatch(s.customPlanName!)
            ? s.customPlanName!.trim()
            : (planPrice > 0 ? '₹${planPrice.toStringAsFixed(0)} Plan' : 'Quarterly'));

    // 3. Resolve Human-Friendly Seat & Section Label
    final hasDesk = s.seatId != null && s.seatId!.trim().isNotEmpty;
    final friendlySeat = hasDesk
        ? SeatHelper.formatDeskLabel(seatId: s.seatId, rawLabel: seatLabel)
        : (isMarathi ? 'फ्लेक्सिबल / जनरल सीट (रिसेप्शनवर संपर्क साधा)' : 'Flexible / General Access');
    String resolvedSectionName = sectionName.trim();
    if (hasDesk && resolvedSectionName.isEmpty) {
      final allSeats = ref.read(allSeatsProvider);
      final matchedSeat = allSeats.where((seat) => seat.id == s.seatId).firstOrNull;
      if (matchedSeat != null && matchedSeat.sectionId.isNotEmpty) {
        final sections = ref.read(sectionsProvider).value ?? [];
        final matchedSec = sections.where((sec) => sec.id == matchedSeat.sectionId).firstOrNull;
        if (matchedSec != null && matchedSec.name.trim().isNotEmpty) {
          resolvedSectionName = matchedSec.name.trim();
        }
      }
    }

    final customPaid = double.tryParse(s.customFields['paidAmount']?.toString() ?? '') ?? 0.0;
    final double paidCalc = lastPaidAmount > 0
        ? lastPaidAmount
        : (totalPaidAmount > 0 ? totalPaidAmount : customPaid);
    final hasRecordedPayment = paidCalc > 0;
    final friendlyAmount = paidCalc.toStringAsFixed(0);

    final String statusBadgeLabel;
    final Color statusBadgeColor;
    if (s.isFrozen && isStatusActive) {
      statusBadgeLabel = 'FROZEN';
      statusBadgeColor = Colors.blue;
    } else {
      switch (effStatus) {
        case MembershipStatus.active:
          statusBadgeLabel = 'ACTIVE';
          statusBadgeColor = Colors.green;
          break;
        case MembershipStatus.grace:
          statusBadgeLabel = 'GRACE';
          statusBadgeColor = Colors.orange;
          break;
        case MembershipStatus.expired:
          statusBadgeLabel = 'EXPIRED';
          statusBadgeColor = Colors.red;
          break;
        case MembershipStatus.pending:
          statusBadgeLabel = 'PENDING';
          statusBadgeColor = Colors.blue;
          break;
        case MembershipStatus.inactive:
          statusBadgeLabel = 'INACTIVE';
          statusBadgeColor = Colors.grey;
          break;
        case MembershipStatus.archived:
          statusBadgeLabel = 'ARCHIVED';
          statusBadgeColor = Colors.blueGrey;
          break;
        case MembershipStatus.blocked:
          statusBadgeLabel = 'BLOCKED';
          statusBadgeColor = Colors.red;
          break;
      }
    }

    final friendlyPaymentMethod = lastPaymentMethod.isNotEmpty
        ? lastPaymentMethod
        : (s.customFields['paymentMethod']?.toString().isNotEmpty == true
            ? s.customFields['paymentMethod'].toString()
            : (s.customFields['paymentMode']?.toString().isNotEmpty == true
                ? s.customFields['paymentMode'].toString()
                : (isMarathi ? 'रोख / रिसेप्शनवर जमा' : 'Cash / Pay at Reception')));

    final expiryFormatted = s.planEndDate != null ? DateFormat('dd MMM yyyy').format(s.planEndDate!) : '';
    final validFromFormatted = s.planStartDate != null ? DateFormat('dd MMM yyyy').format(s.planStartDate!) : '';

    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF25D366).withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.chat_rounded, color: Color(0xFF25D366), size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            s.name,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            'WhatsApp · +91 ${s.phone.replaceAll(RegExp(r"^91"), "")}',
                            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              // Dynamic Status Chips Row
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      // Membership Status Badge
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: statusBadgeColor.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: statusBadgeColor.withValues(alpha: 0.45),
                          ),
                        ),
                        child: Text(
                          statusBadgeLabel,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.bold,
                            color: statusBadgeColor is MaterialColor
                                ? statusBadgeColor.shade800
                                : statusBadgeColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      // Payment Status Badge
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: hasDue
                              ? Colors.amber.shade100
                              : (hasRecordedPayment ? const Color(0xFFD1FAE5) : Colors.grey.shade100),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: hasDue
                                ? Colors.amber.shade400
                                : (hasRecordedPayment ? const Color(0xFF34D399) : Colors.grey.shade300),
                          ),
                        ),
                        child: Text(
                          hasDue
                              ? (isUnpaidCurrentCycle
                                  ? '⚠️ Cycle Due: ₹${due.toStringAsFixed(0)}'
                                  : (isAutoRenewalDue
                                      ? '⚠️ Renewal Due: ₹${due.toStringAsFixed(0)}'
                                      : '⚠️ Due: ₹${due.toStringAsFixed(0)}'))
                              : (hasRecordedPayment ? '✅ ₹$friendlyAmount Paid' : '₹0 Recorded (Unpaid)'),
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.bold,
                            color: hasDue
                                ? Colors.amber.shade900
                                : (hasRecordedPayment ? const Color(0xFF065F46) : Colors.grey.shade700),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      // Desk Badge
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Text(
                          hasDesk ? '💺 $friendlySeat' : '💺 No Desk Assigned',
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Divider(height: 1),

              // OPTION A: Outstanding Fee Due Reminder (Highlighted if student has dues & not blocked)
              if (hasDue && !isStatusBlocked)
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFFEF3C7),
                    child: Icon(Icons.account_balance_wallet_rounded, color: Color(0xFFD97706)),
                  ),
                  title: Row(
                    children: [
                      Flexible(
                        child: Text('Send Fee Due Reminder (₹${due.toStringAsFixed(0)} Due)',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.amber.shade700,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text('RECOMMENDED',
                            style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  subtitle: Text(
                    upiId.isNotEmpty
                        ? 'Itemized due reminder with UPI payment link ($upiId)'
                        : 'Itemized due reminder for reception / online settlement',
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    whatsapp.sendDueReminder(
                      phone: s.phone,
                      studentName: s.name,
                      libraryName: libraryName,
                      dueAmount: due,
                      planName: friendlyPlanName,
                      seatLabel: friendlySeat,
                      membershipId: friendlyMemberId,
                      libraryHelpline: library?.phone,
                      libraryUpiId: library?.upiId,
                      adminTemplate: library?.effectiveDueReminderTemplate,
                      context: context,
                    );
                  },
                ),

              // OPTION B1: Inactive (with past membership) / Archived Re-Join & Reactivation Offer
              if ((isStatusInactive && s.planEndDate != null) || isStatusArchived)
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFE0F2FE),
                    child: Icon(Icons.restart_alt_rounded, color: Color(0xFF0284C7)),
                  ),
                  title: Row(
                    children: [
                      const Flexible(
                        child: Text('Send Re-Join / Reactivation Offer',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      ),
                      if (!hasDue) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0284C7),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text('RECOMMENDED',
                              style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ],
                  ),
                  subtitle: Text(
                    'Invite ${s.name} to reactivate membership ($friendlyPlanName)',
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    final resolvedFee = planPrice > 0 ? planPrice : (s.customPlanFee ?? 0);
                    final amtStr = resolvedFee > 0 ? resolvedFee.toStringAsFixed(0) : '0';
                    final multi = MessageTemplateService.buildMultilingualMessages(
                      type: 'rejoin_offer',
                      studentName: s.name,
                      libraryName: libraryName,
                      planName: friendlyPlanName,
                      amount: amtStr,
                      seatLabel: friendlySeat,
                      membershipId: friendlyMemberId,
                      libraryUpiId: upiId,
                      libraryHelpline: helplinePhone,
                      customTemplate: library?.whatsappRejoinOfferTemplate,
                    );
                    whatsapp.sendMessage(
                      s.phone,
                      multi['en'] ?? '',
                      context: context,
                      recipientName: s.name,
                      title: 'Re-Join & Reactivation Offer',
                      multilingualMessages: multi,
                    );
                  },
                ),

              // OPTION B2: Pending or Newly Approved Unpaid Inactive Admission Payment Link
              if (isStatusPending || (isStatusInactive && s.planEndDate == null)) ...[
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFDBEAFE),
                    child: Icon(Icons.payments_rounded, color: Color(0xFF2563EB)),
                  ),
                  title: Row(
                    children: [
                      const Flexible(
                        child: Text('Send Admission Fee / UPI Payment Link',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      ),
                      if (!hasDue) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFF2563EB),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text('RECOMMENDED',
                              style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ],
                  ),
                  subtitle: Text('Request admission fee payment for $friendlyPlanName to activate pass'),
                  onTap: () {
                    Navigator.pop(ctx);
                    final resolvedFee = planPrice > 0 ? planPrice : (s.customPlanFee ?? 0);
                    final amtStr = resolvedFee > 0 ? resolvedFee.toStringAsFixed(0) : '0';
                    final multi = MessageTemplateService.buildMultilingualMessages(
                      type: 'pending_admission_payment',
                      studentName: s.name,
                      libraryName: libraryName,
                      planName: friendlyPlanName,
                      amount: amtStr,
                      seatLabel: friendlySeat,
                      membershipId: friendlyMemberId,
                      libraryUpiId: upiId,
                      libraryHelpline: helplinePhone,
                      customTemplate: library?.whatsappPendingAdmissionTemplate,
                    );
                    whatsapp.sendMessage(
                      s.phone,
                      multi['en'] ?? '',
                      context: context,
                      recipientName: s.name,
                      title: 'Pending Admission Payment',
                      multilingualMessages: multi,
                    );
                  },
                ),
                if (isStatusPending)
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFEDE9FE),
                    child: Icon(Icons.fact_check_rounded, color: Color(0xFF7C3AED)),
                  ),
                  title: const Text('Send Approval / Document Pending Notice',
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  subtitle: const Text('Notify student that application & ID verification is under review'),
                  onTap: () {
                    Navigator.pop(ctx);
                    final helpline = (library?.phone.trim().isNotEmpty == true)
                        ? '\n📞 Reception: ${library!.phone}'
                        : '';
                    final msg = 'Hello ${s.name},\n\n'
                        'Your registration ($friendlyMemberId) at *$libraryName* is currently under verification. '
                        'Please ensure your ID proof and admission details are complete so we can activate your pass.$helpline';
                    whatsapp.sendMessage(
                      s.phone,
                      msg,
                      context: context,
                      recipientName: s.name,
                      title: 'Document / Approval Pending Notice',
                    );
                  },
                ),
              ],

              // OPTION 0: Today's Birthday Wish (Highlighted when DOB matches today)
              if (s.dob != null &&
                  s.dob!.month == DateTime.now().month &&
                  s.dob!.day == DateTime.now().day)
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFFEF3C7),
                    child: Icon(Icons.cake_rounded, color: Color(0xFFD97706)),
                  ),
                  title: const Text(
                    '🎂 Send Birthday Wish',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  subtitle: const Text('Send bilingual birthday greetings via WhatsApp'),
                  onTap: () {
                    Navigator.pop(ctx);
                    whatsapp.sendBirthdayWish(
                      phone: s.phone,
                      studentName: s.name,
                      libraryName: libraryName,
                      seatLabel: (s.seatId != null && s.seatId!.isNotEmpty)
                          ? SeatHelper.formatDeskLabel(seatId: s.seatId)
                          : '',
                      language: isMarathi ? 'mr' : 'en',
                      customTemplate: ref.read(currentLibraryProvider).value?.whatsappBirthdayTemplate,
                      context: context,
                    );
                  },
                ),

              // OPTION B3: Blocked Account Notice
              if (isStatusBlocked)
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFFEE2E2),
                    child: Icon(Icons.block_rounded, color: Colors.red),
                  ),
                  title: const Text('Send Account Hold / Contact Reception Notice',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  subtitle: const Text('Ask student to contact reception regarding account hold'),
                  onTap: () {
                    Navigator.pop(ctx);
                    final helpline = (library?.phone.trim().isNotEmpty == true)
                        ? '\n📞 Reception: ${library!.phone}'
                        : '';
                    final msg = 'Hello ${s.name},\n\n'
                        'Your membership ($friendlyMemberId) at *$libraryName* is currently on hold. '
                        'Please contact reception at your earliest convenience to resolve this.$helpline';
                    whatsapp.sendMessage(
                      s.phone,
                      msg,
                      context: context,
                      recipientName: s.name,
                      title: 'Account Hold Notice',
                    );
                  },
                ),

              // OPTION B: Grace / Expired / Expiring Soon Renewal Notice
              if (isStatusGrace || isStatusExpired || isExpiringSoon)
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: (isStatusExpired || isStatusGrace)
                        ? const Color(0xFFFEE2E2)
                        : const Color(0xFFFFF3CD),
                    child: Icon(
                      isStatusExpired ? Icons.timer_off_rounded : Icons.schedule_rounded,
                      color: isStatusExpired
                          ? Colors.red
                          : (isStatusGrace ? Colors.deepOrange : Colors.orange.shade800),
                    ),
                  ),
                  title: Row(
                    children: [
                      Flexible(
                        child: Text(
                          isStatusExpired
                              ? 'Send Membership Expired Notice'
                              : (isStatusGrace
                                  ? 'Send Grace Period Renewal Alert'
                                  : 'Send Renewal Reminder ($daysLeft days left)'),
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: isStatusExpired
                              ? Colors.red
                              : (isStatusGrace ? Colors.deepOrange : Colors.orange),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          isStatusExpired
                              ? 'EXPIRED'
                              : (isStatusGrace ? 'GRACE' : 'EXPIRING'),
                          style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  subtitle: Text(
                    isStatusExpired
                        ? 'Expired on $expiryFormatted. Remind student to renew or vacate desk.'
                        : (isStatusGrace
                            ? 'In grace period (ended $expiryFormatted). Renew now to keep seat.'
                            : 'Expiring on $expiryFormatted. Invite student to renew and retain seat.'),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    whatsapp.sendExpiryReminder(
                      s.phone,
                      s.name,
                      daysLeft ?? 0,
                      libraryName: libraryName,
                      seatLabel: friendlySeat,
                      expiryDate: expiryFormatted.isNotEmpty ? expiryFormatted : null,
                      libraryHelpline: library?.phone,
                      libraryUpiId: library?.upiId,
                      adminTemplate: library?.effectiveExpiryReminderTemplate,
                      context: context,
                    );
                  },
                ),

              // OPTION C: Welcome & Admission Fee Receipt (Only for Active students with recorded payment)
              if (isStatusActive && hasRecordedPayment)
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFDCF8C6),
                    child: Icon(Icons.waving_hand_rounded, color: Color(0xFF25D366)),
                  ),
                  title: Text(
                    hasDue ? 'Send Admission & Payment Summary' : 'Send Welcome Message & Receipt',
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                  subtitle: Text(
                    '₹$friendlyAmount Paid${hasDue ? " • ₹${due.toStringAsFixed(0)} Due" : " • Fully Paid"} · Plan: $friendlyPlanName',
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    whatsapp.sendWelcomeMessage(
                      s.phone,
                      s.name,
                      libraryName,
                      adminTemplate: library?.effectiveWelcomeTemplate ?? '',
                      membershipId: friendlyMemberId,
                      planName: friendlyPlanName,
                      seatLabel: friendlySeat,
                      expiryDate: expiryFormatted,
                      validFromDate: validFromFormatted,
                      amount: friendlyAmount,
                      dueAmount: hasDue ? due.toStringAsFixed(0) : '0',
                      libraryUpiId: library?.upiId ?? '',
                      paymentMethod: friendlyPaymentMethod,
                      libraryAddress: library?.address ?? '',
                      libraryHelpline: library?.phone ?? '',
                      context: context,
                    );
                  },
                ),

              // OPTION D: Verified Fee Statement & Payment Ledger (Only if payment or due exists, and not blocked)
              if (!isStatusBlocked && (hasRecordedPayment || hasDue))
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFE0F2FE),
                    child: Icon(Icons.receipt_long_rounded, color: Color(0xFF0284C7)),
                  ),
                  title: const Text('Send Payment Ledger & Statement',
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  subtitle: const Text('Itemized history of all recorded payments & balance status'),
                  onTap: () {
                    Navigator.pop(ctx);
                    _sendWhatsAppPaymentLedger(s, library?.id ?? '');
                  },
                ),

              // OPTION E: Digital Smart ID Card Ready Notice (Only for Active students)
              if (isStatusActive)
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFF3E8FF),
                    child: Icon(Icons.badge_rounded, color: Color(0xFF9333EA)),
                  ),
                  title: const Text('Send Digital ID Card Ready Notice',
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  subtitle: const Text('Notify student that official digital pass is ready in app'),
                  onTap: () {
                    Navigator.pop(ctx);
                    final cardTemplate = MessageTemplateService.getTemplate(
                      type: 'id_card_ready',
                      language: library?.templateLanguage ?? 'mr',
                    );
                    final cardMsg = MessageTemplateService.substitute(
                      cardTemplate,
                      studentName: s.name,
                      libraryName: libraryName,
                      membershipId: friendlyMemberId,
                      seatLabel: friendlySeat,
                      expiryDate: expiryFormatted,
                      libraryHelpline: library?.phone ?? '',
                    );
                    whatsapp.sendMessage(
                      s.phone,
                      cardMsg,
                      context: context,
                      recipientName: s.name,
                      title: 'Digital ID Pass Notification',
                    );
                  },
                ),

              // OPTION F: Seat Assignment Details (Only for Active students with allocated desk)
              if (isStatusActive && hasDesk)
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFE8F5E9),
                    child: Icon(Icons.chair_rounded, color: Colors.green),
                  ),
                  title: const Text('Send Seat Assignment Info',
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  subtitle: Text(
                    resolvedSectionName.isNotEmpty
                        ? 'Section: $resolvedSectionName · Seat: $friendlySeat'
                        : 'Seat: $friendlySeat',
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    whatsapp.sendSeatAssigned(
                      s.phone,
                      s.name,
                      friendlySeat,
                      resolvedSectionName,
                      libraryName: libraryName,
                      context: context,
                    );
                  },
                ),

              // OPTION G: Direct 1-on-1 WhatsApp Chat
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.grey.shade100,
                  child: Icon(Icons.chat_bubble_outline_rounded, color: Colors.grey.shade700),
                ),
                title: const Text('Open Direct WhatsApp Chat',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                subtitle: Text('Open 1-on-1 chat with ${s.name}'),
                onTap: () async {
                  Navigator.pop(ctx);
                  final phoneClean = s.phone.replaceAll(RegExp(r'\D'), '');
                  final phoneWithCountry = phoneClean.length == 10 ? '91$phoneClean' : phoneClean;
                  final uri = Uri.parse('https://wa.me/$phoneWithCountry');
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  }
                },
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _assignSequentialId(StudentModel s) async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || libraryId.isEmpty) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Assign Membership ID'),
        content: Text('Generate and assign the next sequential membership ID to ${s.name}?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Assign')),
        ],
      ),
    );
    if (confirm != true || !mounted) return;

    try {
      final nextId = await ref.read(studentRepositoryProvider).assignSequentialId(libraryId, s.id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Assigned ID: $nextId'), backgroundColor: Colors.green),
      );
      _loadStudent();
    } catch (e) {
      if (!mounted) return;
      AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'student');
    }
  }

  void _showAssignSeatSheet() {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || libraryId.isEmpty) return;
    final s = student ?? widget.preloadedStudent;
    final studentName = MessageTemplateService.toTitleCase(s?.name ?? 'Student');

    SeatAssignmentMapSheet.show(
      context,
      libraryId: libraryId,
      studentId: widget.studentId,
      studentName: studentName,
      currentSeatId: s?.seatId,
      currentSectionId: s?.sectionId,
      onSeatAssigned: () {
        _loadStudent();
      },
    );
  }

  void _openRenewalFlow(BuildContext context, StudentModel s, double passedPlanPrice) {
    final due = s.pendingDueBalance ?? 0.0;
    double resolvedPrice = passedPlanPrice;
    if (resolvedPrice <= 0) {
      if (s.planId == 'custom' && (s.customPlanFee ?? 0) > 0) {
        resolvedPrice = s.customPlanFee!;
      } else if (s.planId != null && s.planId!.isNotEmpty) {
        final plans = ref.read(plansStreamProvider).value ?? [];
        final matched = plans.where((p) => p.id == s.planId);
        if (matched.isNotEmpty) {
          resolvedPrice = matched.first.price;
        }
      }
    }
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute(
        builder: (context) => RecordPaymentScreen(
          studentId: widget.studentId,
          studentName: s.name,
          studentPhone: s.phone,
          planPrice: resolvedPrice > 0 ? resolvedPrice : (due > 0 ? due : 0.0),
          pendingDue: 0.0,
          isRenewalMode: true,
          // Do NOT pin initialStartDate/initialEndDate on renewal so RecordPaymentScreen
          // defaults to extendValidity=true and queues right after current planEndDate.
        ),
      ),
    ).then((_) {
      if (mounted) {
        _loadStudent();
      }
    });
  }

  Future<void> _showCustomPlanDialog(BuildContext context, String libraryId, StudentModel? s) async {
    final now = DateTime.now();
    final nextMonthFirst = DateTime(now.year, now.month + 1, 1);
    final monthEnd = DateTime(nextMonthFirst.year, nextMonthFirst.month, 0, 23, 59, 59, 999);
    final remainingDays = monthEnd.difference(now).inDays + 1;

    final nameCtrl = TextEditingController(text: s?.customPlanName ?? 'Custom Plan');
    final feeCtrl = TextEditingController(text: (s?.customPlanFee ?? 500).toStringAsFixed(0));
    final reasonCtrl = TextEditingController(text: s?.customDiscountReason ?? '');
    int durationDays = 0; // 0 = Till Month End
    DateTime? pickedExpiry;
    bool isSticky = s?.isStickyCustomPrice ?? false;

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDlgState) {
          final theme = Theme.of(context);
          return AlertDialog(
            title: Row(
              children: [
                Icon(Icons.tune_rounded, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                const Text('Assign Custom Plan'),
              ],
            ),
            content: SingleChildScrollView(
              child: SizedBox(
                width: math.min(MediaQuery.of(context).size.width - 32, 440),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: nameCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Custom Plan Name *',
                        hintText: 'e.g. 15-Day Exam Pass, Daily Trial, Scholarship',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: feeCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Custom Plan Fee (₹) *',
                        prefixText: '₹ ',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Validity Duration (Max: Month End)',
                      style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        ChoiceChip(
                          label: const Text('Today Only (1 Day)'),
                          selected: durationDays == 1 && pickedExpiry == null,
                          onSelected: (val) {
                            if (val) {
                              setDlgState(() {
                                durationDays = 1;
                                pickedExpiry = null;
                              });
                            }
                          },
                        ),
                        ChoiceChip(
                          label: Text('Till Month End ($remainingDays Days)'),
                          selected: durationDays == 0 && pickedExpiry == null,
                          onSelected: (val) {
                            if (val) {
                              setDlgState(() {
                                durationDays = 0;
                                pickedExpiry = null;
                              });
                            }
                          },
                        ),
                        ChoiceChip(
                          avatar: const Icon(Icons.event_rounded, size: 14),
                          label: Text(
                            pickedExpiry != null
                                ? DateFormat('dd MMM yyyy').format(pickedExpiry!)
                                : 'Specific Date...',
                          ),
                          selected: pickedExpiry != null,
                          onSelected: (_) async {
                            final p = await showDatePicker(
                              context: context,
                              initialDate: pickedExpiry ?? monthEnd,
                              firstDate: now,
                              lastDate: monthEnd,
                              helpText: 'SELECT EXPIRY (MAX MONTH END)',
                            );
                            if (p != null) {
                              setDlgState(() {
                                pickedExpiry = p;
                                durationDays = p.difference(now).inDays + 1;
                              });
                            }
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      value: isSticky,
                      title: const Text('Recurring Concession for Monthly Renewals', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      subtitle: const Text('Allow renewing each month at this custom rate', style: TextStyle(fontSize: 10.5)),
                      onChanged: (v) => setDlgState(() => isSticky = v),
                    ),
                    if (isSticky) ...[
                      const SizedBox(height: 6),
                      TextField(
                        controller: reasonCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Concession Reason (Optional)',
                          hintText: 'e.g. Scholarship, Hardship, Staff Ward',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
              FilledButton(
                onPressed: () async {
                  final name = nameCtrl.text.trim().isNotEmpty ? nameCtrl.text.trim() : 'Custom Plan';
                  final fee = double.tryParse(feeCtrl.text.trim()) ?? 500.0;
                  final effectiveEnd = pickedExpiry != null
                      ? DateTime(pickedExpiry!.year, pickedExpiry!.month, pickedExpiry!.day, 23, 59, 59, 999)
                      : (durationDays > 0
                          ? DateTime(now.year, now.month, now.day + durationDays - 1, 23, 59, 59, 999)
                          : monthEnd);

                  await FirebaseFirestore.instance
                      .collection('libraries')
                      .doc(libraryId)
                      .collection('students')
                      .doc(widget.studentId)
                      .update({
                    'planId': 'custom',
                    'customPlanName': name,
                    'customPlanFee': fee,
                    'isStickyCustomPrice': isSticky,
                    if (reasonCtrl.text.trim().isNotEmpty) 'customDiscountReason': reasonCtrl.text.trim(),
                    'planStartDate': Timestamp.fromDate(now),
                    'planEndDate': Timestamp.fromDate(effectiveEnd),
                    'membershipStatus': MembershipStatus.active.name,
                    if (s?.membershipStatus != MembershipStatus.active && fee > 0)
                      'pendingDueBalance': (s?.pendingDueBalance ?? 0.0) + fee,
                  });

                  AuditLogger().log(
                    action: AuditAction.updated,
                    entityType: AuditEntity.student,
                    libraryId: libraryId,
                    entityId: widget.studentId,
                    entityName: s?.name,
                    details: {'planChanged': true, 'planId': 'custom', 'planName': name, 'fee': fee},
                  ).ignore();

                  if (context.mounted) {
                    Navigator.pop(ctx);
                    Navigator.pop(context); // Close assign plan sheet
                    _loadStudent();
                  }
                },
                child: const Text('Assign Custom Plan'),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showAdjustDueDialog(StudentModel s) {
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    final dueController = TextEditingController(
      text: (s.pendingDueBalance ?? 0.0) > 0 ? (s.pendingDueBalance ?? 0.0).toStringAsFixed(0) : '',
    );
    final reasonController = TextEditingController();
    String selectedDueMonth = s.dueCycleLabel ?? DateFormat('MMM yyyy').format(DateTime.now());
    final monthOptions = List.generate(
      4,
      (i) => DateFormat('MMM yyyy').format(DateTime(DateTime.now().year, DateTime.now().month - i, 1)),
    );
    if (!monthOptions.contains(selectedDueMonth)) {
      monthOptions.insert(0, selectedDueMonth);
    }
    const reasonOptions = ['partial_payment', 'manual_adjust', 'next_cycle', 'power_surcharge'];
    String selectedDueReason = (s.dueReason != null && s.dueReason!.isNotEmpty)
        ? s.dueReason!
        : 'manual_adjust';
    bool isSaving = false;

    showDialog<void>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          final theme = Theme.of(ctx);

          return AlertDialog(
            insetPadding: MediaQuery.of(ctx).size.width < 600
                ? const EdgeInsets.symmetric(horizontal: 10, vertical: 12)
                : const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            contentPadding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            actionsPadding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF3C7),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.account_balance_wallet_rounded, color: Color(0xFFD97706), size: 22),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Adjust Pending Due Balance',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Set or correct the outstanding fee balance for ${s.name} (ID: ${s.membershipNumber ?? s.id}).',
                    style: TextStyle(fontSize: 13, color: theme.colorScheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: dueController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Pending Due Balance (₹) *',
                      hintText: 'e.g. 200',
                      prefixText: '₹ ',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Due Month / Cycle',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: monthOptions.map((m) => ChoiceChip(
                      label: Text(m, style: const TextStyle(fontSize: 11)),
                      selected: selectedDueMonth == m,
                      visualDensity: VisualDensity.compact,
                      onSelected: (_) => setDialogState(() => selectedDueMonth = m),
                    )).toList(),
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Reason Tag',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: reasonOptions.map((r) => ChoiceChip(
                      label: Text(r.replaceAll('_', ' '), style: const TextStyle(fontSize: 11)),
                      selected: selectedDueReason == r,
                      visualDensity: VisualDensity.compact,
                      onSelected: (_) => setDialogState(() => selectedDueReason = r),
                    )).toList(),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: reasonController,
                    decoration: const InputDecoration(
                      labelText: 'Reason / Note (Optional)',
                      hintText: 'e.g. November prorated admission balance',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline_rounded, size: 16, color: Colors.grey),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Entering 0 will mark all dues as fully settled. Entering an amount (e.g. ₹200) will show the Pay Due button and send reminders.',
                            style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: isSaving ? null : () => Navigator.pop(dialogCtx),
                child: const Text('Cancel'),
              ),
              FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: const Color(0xFFD97706)),
                onPressed: isSaving
                    ? null
                    : () async {
                        final parsed = double.tryParse(dueController.text.trim()) ?? 0.0;
                        setDialogState(() => isSaving = true);

                        try {
                          await FirebaseFirestore.instance
                              .collection('libraries')
                              .doc(libraryId)
                              .collection('students')
                              .doc(s.id)
                              .update({
                            'pendingDueBalance': parsed > 0 ? parsed : 0.0,
                            if (parsed > 0) ...{
                              'dueCycleLabel': selectedDueMonth,
                              'dueReason': reasonController.text.trim().isNotEmpty
                                  ? reasonController.text.trim()
                                  : selectedDueReason,
                            } else ...{
                              'dueCycleLabel': FieldValue.delete(),
                              'dueCycleStart': FieldValue.delete(),
                              'dueCycleEnd': FieldValue.delete(),
                              'dueReason': FieldValue.delete(),
                            },
                            'updatedAt': FieldValue.serverTimestamp(),
                          });

                          AuditLogger().log(
                            action: AuditAction.updated,
                            entityType: AuditEntity.student,
                            libraryId: libraryId,
                            entityId: s.id,
                            entityName: s.name,
                            details: {
                              'action': 'adjust_pending_due_balance',
                              'previousDue': s.pendingDueBalance ?? 0.0,
                              'newDue': parsed,
                              'reason': reasonController.text.trim(),
                            },
                          ).ignore();

                          if (parsed > 0) {
                            AppNotificationService.sendNotification(
                              libraryId: libraryId,
                              title: 'Pending Fee Balance • ₹${parsed.toStringAsFixed(0)} ⚠️',
                              body: 'An outstanding fee balance of ₹${parsed.toStringAsFixed(0)} has been updated on your account. Tap to view and clear dues.',
                              type: 'due',
                              targetRole: 'student',
                              targetUserId: s.id,
                              actionRoute: '/student/home',
                            ).ignore();
                          }

                          ref.invalidate(studentsStreamProvider);

                          if (dialogCtx.mounted) {
                            Navigator.pop(dialogCtx);
                          }
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(parsed > 0
                                    ? 'Pending due balance updated to ₹${parsed.toStringAsFixed(0)} successfully! ✅'
                                    : 'Pending dues marked fully settled (₹0)! ✅'),
                                backgroundColor: Colors.green,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                            _loadStudent();
                          }
                        } catch (e) {
                          setDialogState(() => isSaving = false);
                          if (dialogCtx.mounted) {
                            AppErrorFormatter.showErrorSnackBar(dialogCtx, e, actionContext: 'due');
                          }
                        }
                      },
                icon: isSaving
                    ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Icon(Icons.save_rounded, size: 16),
                label: const Text('Save Due Balance'),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showAdjustWalletDialog(StudentModel s) {
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    final currentWallet = s.walletBalance ?? 0.0;
    final walletController = TextEditingController(
      text: currentWallet > 0 ? currentWallet.toStringAsFixed(0) : '0',
    );
    final reasonController = TextEditingController();
    String selectedDueMonth = s.dueCycleLabel ?? DateFormat('MMM yyyy').format(DateTime.now());
    final monthOptions = List.generate(
      4,
      (i) => DateFormat('MMM yyyy').format(DateTime(DateTime.now().year, DateTime.now().month - i, 1)),
    );
    if (!monthOptions.contains(selectedDueMonth)) {
      monthOptions.insert(0, selectedDueMonth);
    }
    const reasonOptions = ['partial_payment', 'manual_adjust', 'next_cycle', 'power_surcharge'];
    String selectedDueReason = (s.dueReason != null && s.dueReason!.isNotEmpty)
        ? s.dueReason!
        : 'manual_adjust';
    bool isSaving = false;

    showDialog<void>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          final theme = Theme.of(ctx);

          return AlertDialog(
            insetPadding: MediaQuery.of(ctx).size.width < 600
                ? const EdgeInsets.symmetric(horizontal: 10, vertical: 12)
                : const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            contentPadding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            actionsPadding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD1FAE5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.account_balance_wallet_rounded, color: Color(0xFF059669), size: 22),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Adjust Wallet Credit Balance',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Modify or clear the advance wallet credit for ${s.name} (Current: ₹${currentWallet.toStringAsFixed(0)}).',
                    style: TextStyle(fontSize: 13, color: theme.colorScheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      ActionChip(
                        label: const Text('+ ₹100'),
                        onPressed: () {
                          final cur = double.tryParse(walletController.text.trim()) ?? 0.0;
                          walletController.text = (cur + 100).toStringAsFixed(0);
                        },
                      ),
                      ActionChip(
                        label: const Text('+ ₹500'),
                        onPressed: () {
                          final cur = double.tryParse(walletController.text.trim()) ?? 0.0;
                          walletController.text = (cur + 500).toStringAsFixed(0);
                        },
                      ),
                      ActionChip(
                        label: const Text('Clear (₹0)'),
                        onPressed: () {
                          walletController.text = '0';
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: walletController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Wallet Credit Balance (₹) *',
                      hintText: 'e.g. 350 or 0',
                      prefixText: '₹ ',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Due Month / Cycle',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: monthOptions.map((m) => ChoiceChip(
                      label: Text(m, style: const TextStyle(fontSize: 11)),
                      selected: selectedDueMonth == m,
                      visualDensity: VisualDensity.compact,
                      onSelected: (_) => setDialogState(() => selectedDueMonth = m),
                    )).toList(),
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Reason Tag',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: reasonOptions.map((r) => ChoiceChip(
                      label: Text(r.replaceAll('_', ' '), style: const TextStyle(fontSize: 11)),
                      selected: selectedDueReason == r,
                      visualDensity: VisualDensity.compact,
                      onSelected: (_) => setDialogState(() => selectedDueReason = r),
                    )).toList(),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: reasonController,
                    decoration: const InputDecoration(
                      labelText: 'Reason / Note (Optional)',
                      hintText: 'e.g. Refund adjusted / manual correction',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline_rounded, size: 16, color: Colors.grey),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Wallet credit automatically reduces the payable fee on the student\'s next renewal. Enter 0 to clear it.',
                            style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: isSaving ? null : () => Navigator.pop(dialogCtx),
                child: const Text('Cancel'),
              ),
              FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: const Color(0xFF059669)),
                onPressed: isSaving
                    ? null
                    : () async {
                        final parsed = double.tryParse(walletController.text.trim()) ?? 0.0;
                        final newWallet = parsed > 0 ? parsed : 0.0;
                        setDialogState(() => isSaving = true);

                        try {
                          final walletDelta = newWallet - currentWallet;
                          await FirebaseFirestore.instance
                              .collection('libraries')
                              .doc(libraryId)
                              .collection('students')
                              .doc(s.id)
                              .update({
                            'walletBalance': newWallet > 0 ? newWallet : FieldValue.delete(),
                            'updatedAt': FieldValue.serverTimestamp(),
                          });

                          if (walletDelta != 0) {
                            await WalletLedgerService.recordTransaction(
                              libraryId: libraryId,
                              studentId: s.id,
                              type: WalletTxType.adminAdjustment,
                              amountDelta: walletDelta,
                              balanceAfter: newWallet,
                              title: 'Admin Adjusted Wallet',
                              reason: reasonController.text.trim().isNotEmpty
                                  ? reasonController.text.trim()
                                  : 'Manual balance update (₹${currentWallet.toStringAsFixed(0)} → ₹${newWallet.toStringAsFixed(0)})',
                            );
                          }

                          AuditLogger().log(
                            action: AuditAction.updated,
                            entityType: AuditEntity.student,
                            libraryId: libraryId,
                            entityId: s.id,
                            entityName: s.name,
                            summary: 'Admin adjusted wallet for ${s.name}: ₹${currentWallet.toStringAsFixed(0)} → ₹${newWallet.toStringAsFixed(0)}',
                            changes: {
                              'walletBalance': {'from': currentWallet, 'to': newWallet},
                            },
                            reason: reasonController.text.trim(),
                            details: {
                              'action': 'adjust_wallet_credit_balance',
                              'studentName': s.name,
                              'previousWallet': currentWallet,
                              'newWallet': newWallet,
                            },
                          ).ignore();

                          ref.invalidate(studentsStreamProvider);
                          _loadStudent();

                          if (dialogCtx.mounted) {
                            Navigator.pop(dialogCtx);
                          }
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  newWallet > 0
                                      ? 'Wallet credit balance updated to ₹${newWallet.toStringAsFixed(0)}! ✅'
                                      : 'Wallet credit balance cleared (₹0)! ✅',
                                ),
                                backgroundColor: const Color(0xFF059669),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                            _loadStudent();
                          }
                        } catch (e) {
                          setDialogState(() => isSaving = false);
                          if (dialogCtx.mounted) {
                            AppErrorFormatter.showErrorSnackBar(dialogCtx, e, actionContext: 'wallet');
                          }
                        }
                      },
                icon: isSaving
                    ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Icon(Icons.save_rounded, size: 16),
                label: const Text('Save Wallet'),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showAssignPlanSheet() {
    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.6,
          builder: (context, scrollController) {
            return Consumer(
              builder: (context, ref, child) {
                final plansAsync = ref.watch(plansStreamProvider);
                return plansAsync.when(
                  data: (plans) {
                    final activePlans = plans.where((p) => p.isActive).toList();
                    if (activePlans.isEmpty) {
                      return const Center(child: Text('No active plans available'));
                    }
                    return ListView.builder(
                      controller: scrollController,
                      itemCount: activePlans.length + 1,
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4)),
                            ),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: Theme.of(context).colorScheme.primary,
                                child: Icon(Icons.tune_rounded, color: Theme.of(context).colorScheme.onPrimary, size: 20),
                              ),
                              title: const Text('Custom Plan / Fee Override', style: TextStyle(fontWeight: FontWeight.bold)),
                              subtitle: const Text('Set custom pricing, daily pass, or validity till month end', style: TextStyle(fontSize: 12)),
                              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
                              onTap: () {
                                final libraryId = ref.read(currentLibraryIdProvider);
                                if (libraryId != null) {
                                  _showCustomPlanDialog(context, libraryId, student);
                                }
                              },
                            ),
                          );
                        }

                        final plan = activePlans[index - 1];
                        final isCurrent = student?.planId == plan.id;
                        final dailyRate = PlanCalculatorService.getDailyRate(plan);
                        final hasDiscount = plan.originalPrice != null && plan.originalPrice! > plan.price;
                        final discountPct = hasDiscount
                            ? (((plan.originalPrice! - plan.price) / plan.originalPrice!) * 100).round()
                            : 0;
                        return InkWell(
                          onTap: () async {
                            final libraryId = ref.read(currentLibraryIdProvider);
                            if (libraryId == null) return;

                            // Mid-Cycle Plan Change Wizard (Upgrade / Downgrade / Switch) if student already has an active paid plan
                            if (student != null &&
                                student!.planId != null &&
                                student!.planEndDate != null &&
                                student!.membershipStatus == MembershipStatus.active) {
                              await _showPlanChangeDialog(context, student!, plan, libraryId, plans);
                              return;
                            }

                            // Unpaid / inactive student: only assign/change the plan without activating or issuing a receipt.
                            await FirebaseFirestore.instance
                                .collection('libraries')
                                .doc(libraryId)
                                .collection('students')
                                .doc(widget.studentId)
                                .update({
                              'planId': plan.id,
                              'customPlanName': FieldValue.delete(),
                              'customPlanFee': FieldValue.delete(),
                              'updatedAt': FieldValue.serverTimestamp(),
                            });

                            AuditLogger().log(
                              action: AuditAction.updated,
                              entityType: AuditEntity.student,
                              libraryId: libraryId,
                              entityId: widget.studentId,
                              entityName: student?.name,
                              summary: 'Assigned plan ${plan.name} to ${student?.name ?? "student"}',
                              details: {'planChanged': true, 'planId': plan.id, 'planName': plan.name},
                            ).ignore();

                            if (context.mounted) {
                              final messenger = ScaffoldMessenger.of(context);
                              Navigator.pop(context);
                              messenger.showSnackBar(
                                SnackBar(
                                  content: Text('Plan updated to ${plan.name}. Record payment when fee is collected.'),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                              _loadStudent();
                            }
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isCurrent
                                  ? Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.22)
                                  : Theme.of(context).colorScheme.surfaceContainerLowest,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isCurrent
                                    ? Theme.of(context).colorScheme.primary
                                    : Theme.of(context).dividerColor.withValues(alpha: 0.5),
                                width: isCurrent ? 1.5 : 1.0,
                              ),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Wrap(
                                        spacing: 6,
                                        runSpacing: 4,
                                        crossAxisAlignment: WrapCrossAlignment.center,
                                        children: [
                                          Text(
                                            plan.name,
                                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                          ),
                                          if (isCurrent)
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                              decoration: BoxDecoration(
                                                color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.14),
                                                borderRadius: BorderRadius.circular(6),
                                              ),
                                              child: Text(
                                                'CURRENT',
                                                style: TextStyle(
                                                  fontSize: 9.5,
                                                  fontWeight: FontWeight.bold,
                                                  color: Theme.of(context).colorScheme.primary,
                                                ),
                                              ),
                                            ),
                                          if (plan.isFeatured)
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                              decoration: BoxDecoration(
                                                color: Colors.amber.withValues(alpha: 0.18),
                                                borderRadius: BorderRadius.circular(6),
                                              ),
                                              child: const Text(
                                                'POPULAR',
                                                style: TextStyle(
                                                  fontSize: 9.5,
                                                  fontWeight: FontWeight.bold,
                                                  color: Color(0xFFB45309),
                                                ),
                                              ),
                                            ),
                                          if (discountPct > 0)
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                              decoration: BoxDecoration(
                                                color: Colors.green.withValues(alpha: 0.14),
                                                borderRadius: BorderRadius.circular(6),
                                              ),
                                              child: Text(
                                                '$discountPct% OFF',
                                                style: const TextStyle(
                                                  fontSize: 9.5,
                                                  fontWeight: FontWeight.bold,
                                                  color: Color(0xFF15803D),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Duration: ${plan.duration} ${plan.durationUnit.name} • ~₹${dailyRate.toStringAsFixed(0)}/day'
                                        '${plan.gracePeriodDays > 0 ? ' • ${plan.gracePeriodDays}d grace' : ''}'
                                        '${plan.hasSecurityDeposit && (plan.securityDepositAmount ?? 0) > 0 ? ' • +₹${plan.securityDepositAmount!.toStringAsFixed(0)} deposit' : ''}',
                                        style: TextStyle(fontSize: 11.5, color: Colors.grey.shade600),
                                      ),
                                      if (plan.description.trim().isNotEmpty) ...[
                                        const SizedBox(height: 4),
                                        Text(
                                          plan.description.trim(),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(fontSize: 11.5, color: Colors.grey.shade700),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      '₹${plan.price.toStringAsFixed(0)}',
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                    ),
                                    if (hasDiscount)
                                      Text(
                                        '₹${plan.originalPrice!.toStringAsFixed(0)}',
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          color: Colors.grey.shade500,
                                          decoration: TextDecoration.lineThrough,
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (err, stack) => Center(child: Text(AppErrorFormatter.toUserFriendly(err), textAlign: TextAlign.center)),
                );
              },
            );
          },
        );
      },
    );
  }

  Future<void> _revertStudentToWaitingListDialog(StudentModel s) async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || libraryId.isEmpty) return;

    int? origPos;
    try {
      final doc = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('students')
          .doc(s.id)
          .get();
      origPos = (doc.data()?['originalWaitingListPosition'] as num?)?.toInt();
    } catch (_) {}

    if (!mounted) return;
    final posController = TextEditingController(text: (origPos ?? 1).toString());
    final notesController = TextEditingController(
      text: 'Sent back to waiting list (seat unavailable)',
    );

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.undo_rounded, color: Color(0xFFD97706)),
            SizedBox(width: 8),
            Expanded(child: Text('Send Back to Waiting List', style: TextStyle(fontSize: 16))),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                origPos != null
                    ? 'Original waiting list position (#$origPos) found! This will free ${s.name}\'s desk (if assigned) and restore them at their original queue spot.'
                    : 'No previous waiting list position was saved for ${s.name}. This will free their desk (if assigned) and place them at the position below.',
                style: const TextStyle(fontSize: 13),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: posController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Waiting List Position',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: notesController,
                decoration: const InputDecoration(
                  labelText: 'Note (Optional)',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: const Color(0xFFD97706)),
            onPressed: () => Navigator.pop(ctx, true),
            icon: const Icon(Icons.undo_rounded, size: 16),
            label: const Text('Move to Waiting List'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) {
      posController.dispose();
      notesController.dispose();
      return;
    }

    final targetPos = int.tryParse(posController.text.trim()) ?? (origPos ?? 1);
    final noteText = notesController.text.trim();
    posController.dispose();
    notesController.dispose();

    try {
      await ref.read(waitingListPromotionServiceProvider).revertStudentToWaitingList(
            libraryId: libraryId,
            studentId: s.id,
            studentName: s.name,
            studentPhone: s.phone,
            currentSeatId: s.seatId,
            currentSectionId: s.sectionId,
            manualPosition: targetPos < 1 ? 1 : targetPos,
            notes: noteText,
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${s.name} moved back to Waiting List (Position #$targetPos).'),
            backgroundColor: Colors.green.shade700,
          ),
        );
        ref.invalidate(studentsStreamProvider);
        _loadStudent();
      }
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'student');
      }
    }
  }

  Future<void> _toggleArchiveStudent(StudentModel s) async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null) return;
    final isArchived = s.membershipStatus == MembershipStatus.archived;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        insetPadding: MediaQuery.of(ctx).size.width < 600
            ? const EdgeInsets.symmetric(horizontal: 10, vertical: 12)
            : const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        title: Text(isArchived ? 'Restore from Archive' : 'Archive Student'),
        content: Text(
          isArchived
              ? 'Restore ${s.name} from the archive? You can assign a desk or renew their plan afterward.'
              : 'Move ${s.name} to Archived? Any assigned desk will be released immediately, while payment and receipt history remain preserved.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(isArchived ? 'Restore' : 'Archive'),
          ),
        ],
      ),
    );
    if (confirm != true || !mounted) return;

    try {
      if (isArchived) {
        final now = DateTime.now();
        final hasFuturePlan = s.planEndDate != null && s.planEndDate!.isAfter(now);
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(libraryId)
            .collection('students')
            .doc(s.id)
            .update({
          'membershipStatus': hasFuturePlan ? 'active' : 'inactive',
          'updatedAt': FieldValue.serverTimestamp(),
        });
      } else {
        await ref.read(studentRepositoryProvider).archiveStudent(libraryId, s.id);
      }
      ref.invalidate(studentsStreamProvider);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(isArchived ? '${s.name} restored from archive.' : '${s.name} archived & desk released.'),
            backgroundColor: Colors.green,
          ),
        );
        _loadStudent();
      }
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'student');
      }
    }
  }

  Future<void> _deleteStudent() async {
    final canDelete = ref.read(canDeleteStudentsProvider);
    if (!canDelete) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('You do not have permission to delete students.')),
      );
      return;
    }

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Student'),
        content: const Text('Are you sure you want to delete this student?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      final libraryId = ref.read(currentLibraryIdProvider);
      if (libraryId != null) {
        try {
          final s = student;

          // C10: Atomically release the student's seat before deleting (only if still owned by this student)
          if (s != null && s.seatId != null && s.sectionId != null) {
            final seatRef = FirebaseFirestore.instance
                .collection('libraries').doc(libraryId)
                .collection('sections').doc(s.sectionId!)
                .collection('seats').doc(s.seatId!);
            await FirebaseFirestore.instance.runTransaction((tx) async {
              final seatSnap = await tx.get(seatRef);
              if (!seatSnap.exists) return;
              final sOwner = (seatSnap.data()?['studentId'] ?? '').toString();
              if (sOwner.isEmpty || sOwner == widget.studentId) {
                tx.update(seatRef, {
                  'status': SeatStatus.available.name,
                  'studentId': null,
                  'studentName': null,
                  'reservationType': FieldValue.delete(),
                  'reservedCandidateId': FieldValue.delete(),
                  'reservedCandidateName': FieldValue.delete(),
                  'reservationExpiresAt': FieldValue.delete(),
                  'updatedAt': FieldValue.serverTimestamp(),
                });
              }
            });
          }

          // Use StudentRepository (moves to recycle_bin properly)
          await ref.read(studentRepositoryProvider).deleteStudent(
            libraryId,
            widget.studentId,
          );

          if (mounted) context.go('/admin/students');
        } catch (e) {
          if (mounted) {
            AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'student');
          }
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<String?>(currentLibraryIdProvider, (previous, next) {
      if (next != null && next.isNotEmpty && (student == null || next != previous)) {
        _loadStudent(overrideLibId: next);
      }
    });

    if (isLoading) {
      if (widget.isEmbeddedInSplitView) {
        return const Center(child: CircularProgressIndicator());
      }
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go('/admin/students');
              }
            },
          ),
          title: const Text('Student Details'),
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (student == null) {
      if (widget.isEmbeddedInSplitView) {
        return const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.person_off_rounded, size: 48, color: Colors.grey),
              SizedBox(height: 12),
              Text('Student record not found', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
            ],
          ),
        );
      }
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go('/admin/students');
              }
            },
          ),
          title: const Text('Student Not Found'),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.person_off_rounded, size: 64, color: Colors.grey),
                const SizedBox(height: 16),
                const Text('Student not found', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text('The requested student could not be found or has been removed.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () => context.go('/admin/students'),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Back to Students'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final s = student!;

    final scaffoldContent = Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: !widget.isEmbeddedInSplitView,
        leading: widget.isEmbeddedInSplitView
            ? Padding(
                padding: const EdgeInsets.only(left: 12.0),
                child: CircleAvatar(
                  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                  child: Icon(Icons.person_rounded, size: 20, color: Theme.of(context).colorScheme.primary),
                ),
              )
            : IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    context.go('/admin/students');
                  }
                },
              ),
        title: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.isEmbeddedInSplitView ? MessageTemplateService.toTitleCase(s.name) : 'Student Details',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16.5),
              ),
              if (widget.isEmbeddedInSplitView)
                Text(
                  '${s.phone} • ${SeatHelper.formatDeskLabel(seatId: s.seatId, rawLabel: seatLabel)}',
                  style: const TextStyle(fontSize: 11.5, color: Colors.grey),
                ),
            ],
          ),
        ),
        actions: [
          // WhatsApp quick-message button
          if (s.phone.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.chat_rounded, color: Color(0xFF25D366)),
              tooltip: 'WhatsApp Message',
              onPressed: () => _showWhatsAppSheet(context, s),
            ),
          IconButton(
            icon: const Icon(Icons.badge_outlined),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => IdCardPreviewScreen(
                    student: s,
                    seatLabel: (s.seatId != null && s.seatId!.isNotEmpty) ? seatLabel : null,
                    sectionName: (s.seatId != null && s.seatId!.isNotEmpty) ? sectionName : null,
                    planName: planName,
                  ),
                ),
              );
            },
            tooltip: 'Print / Share ID Card',
          ),
          IconButton(
            icon: const Icon(Icons.lock_reset_rounded, color: Color(0xFFEA580C)),
            tooltip: 'Reset Student PIN',
            onPressed: () => _showResetPinDialog(context, s),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert_rounded),
            tooltip: 'More Actions',
            onSelected: (value) async {
              if (value == 'edit') {
                await context.push('/admin/students/${widget.studentId}/edit');
                _loadStudent();
              } else if (value == 'delete') {
                _deleteStudent();
              } else if (value == 'archive') {
                _toggleArchiveStudent(s);
              } else if (value == 'send_to_waiting_list') {
                _revertStudentToWaitingListDialog(s);
              } else if (value == 'reset_pin') {
                _showResetPinDialog(context, s);
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    Icon(Icons.edit_rounded, size: 18),
                    SizedBox(width: 8),
                    Text('Edit Student'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'reset_pin',
                child: Row(
                  children: [
                    Icon(Icons.lock_reset_rounded, color: Color(0xFFEA580C), size: 18),
                    SizedBox(width: 8),
                    Text('Reset Security PIN'),
                  ],
                ),
              ),
              if (s.membershipStatus != MembershipStatus.archived)
                const PopupMenuItem(
                  value: 'send_to_waiting_list',
                  child: Row(
                    children: [
                      Icon(Icons.hourglass_top_rounded, color: Color(0xFFD97706), size: 18),
                      SizedBox(width: 8),
                      Text('Send Back to Waiting List'),
                    ],
                  ),
                ),
              PopupMenuItem(
                value: 'archive',
                child: Row(
                  children: [
                    Icon(
                      s.membershipStatus == MembershipStatus.archived
                          ? Icons.unarchive_rounded
                          : Icons.archive_outlined,
                      color: const Color(0xFF64748B),
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Text(s.membershipStatus == MembershipStatus.archived ? 'Restore from Archive' : 'Archive Student'),
                  ],
                ),
              ),
              if (ref.watch(canDeleteStudentsProvider))
                const PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete_rounded, color: Colors.red, size: 18),
                      SizedBox(width: 8),
                      Text('Delete Student', style: TextStyle(color: Colors.red)),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
      body: DefaultTabController(
        length: 4,
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildStudentHeader(context, s),
                    const SizedBox(height: 14),
                    _buildHeroActionRow(context, s),
                    const SizedBox(height: 12),
                    _buildQuickActionBar(context, s),
                    _buildStudentHealthAlertStrip(context, s),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: _SliverTabBarDelegate(
                TabBar(
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  indicatorSize: TabBarIndicatorSize.tab,
                  labelColor: Theme.of(context).colorScheme.primary,
                  unselectedLabelColor: Colors.grey.shade600,
                  indicatorColor: Theme.of(context).colorScheme.primary,
                  tabs: [
                    Tab(
                      icon: const Icon(Icons.person_outline_rounded, size: 16),
                      text: AppLocalizations.of(context)?.overviewProfileTab ?? 'Overview & Profile',
                    ),
                    Tab(
                      icon: const Icon(Icons.receipt_long_rounded, size: 16),
                      text: AppLocalizations.of(context)?.paymentsDuesTab ?? 'Payments & Dues',
                    ),
                    Tab(
                      icon: const Icon(Icons.badge_rounded, size: 16),
                      text: AppLocalizations.of(context)?.documentsKycTab ?? 'Documents & KYC',
                    ),
                    Tab(
                      icon: const Icon(Icons.security_rounded, size: 16),
                      text: AppLocalizations.of(context)?.activityPinTab ?? 'Activity & PIN',
                    ),
                  ],
                ),
              ),
            ),
          ],
          body: TabBarView(
            children: [
              _buildDeskAndPlanTab(context, s),
              _buildPaymentsTab(context, s),
              _buildProfileKycTab(context, s),
              _buildActivityTab(context, s),
            ],
          ),
        ),
      ),
    ); // close Scaffold

    if (widget.isEmbeddedInSplitView) {
      return scaffoldContent;
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (context.canPop()) {
          context.pop();
        } else {
          context.go('/admin/students');
        }
      },
      child: scaffoldContent,
    );
  }
  // =========================================================================
  // MODERN STUDENT DETAILS HIERARCHY & RECOVERY WORKFLOWS
  // =========================================================================

  Widget _buildStudentHealthAlertStrip(BuildContext context, StudentModel s) {
    final missingPhoto =
        s.membershipStatus == MembershipStatus.active && s.photoUrl.trim().isEmpty;
    final negativeDue = (s.pendingDueBalance ?? 0) < 0;
    final allSeats = ref.watch(allSeatsProvider);
    final hasSeatDesync = s.seatId != null &&
        s.seatId!.isNotEmpty &&
        allSeats.isNotEmpty &&
        allSeats.any((seat) => seat.id == s.seatId && seat.studentId != s.id);

    if (!missingPhoto && !negativeDue && !hasSeatDesync) {
      return const SizedBox.shrink();
    }

    final isUrgent = negativeDue || hasSeatDesync;
    final color = isUrgent ? Colors.red : const Color(0xFF2563EB);
    final title = hasSeatDesync
        ? 'Desk Binding Out of Sync'
        : (negativeDue ? 'Negative Due Balance Detected' : 'Missing Profile Photo');
    final actionLabel =
        (hasSeatDesync || negativeDue) ? 'Open Diagnostics' : 'Upload Photo';

    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Icon(
            isUrgent ? Icons.warning_amber_rounded : Icons.add_a_photo_outlined,
            size: 18,
            color: color,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
          if (!hasSeatDesync && !negativeDue && s.phone.trim().isNotEmpty)
            TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF16A34A),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                visualDensity: VisualDensity.compact,
              ),
              onPressed: () {
                final clean = s.phone.replaceAll(RegExp(r'\D'), '');
                final waPhone = clean.length == 10 ? '91$clean' : clean;
                final msg =
                    'Hi ${s.name}, please upload your profile photo in your Study Library portal so we can issue your Digital ID Card.';
                final uri = Uri.parse(
                  'https://wa.me/$waPhone?text=${Uri.encodeComponent(msg)}',
                );
                launchUrl(uri, mode: LaunchMode.externalApplication);
              },
              icon: const Icon(Icons.chat_bubble_outline_rounded, size: 14),
              label: const Text(
                'Ask on WA',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),
          TextButton(
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              visualDensity: VisualDensity.compact,
            ),
            onPressed: () {
              if (hasSeatDesync || negativeDue) {
                context.push(Routes.sentinelDiagnostics);
              } else {
                _showPhotoActionSheet(context, s);
              }
            },
            child: Text(
              actionLabel,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showPhotoActionSheet(BuildContext context, StudentModel s) async {
    final libraryId = ref.read(currentLibraryIdProvider) ?? CurrentLibraryNotifier.defaultLibraryId;

    await showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 12 + MediaQuery.of(ctx).padding.bottom),
          child: Column(
            mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Profile Photo: ${s.name}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${s.membershipNumber != null ? '#${s.membershipNumber} • ' : ''}${SeatHelper.formatDeskLabel(seatId: s.seatId)} • ${s.phone}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            if (s.photoUrl.isNotEmpty) ...[
              ListTile(
                leading: const Icon(Icons.zoom_in_rounded, color: Colors.blue),
                title: const Text('View Full Photo'),
                onTap: () {
                  Navigator.pop(ctx);
                  ImageService.showImageViewer(context, imageUrl: s.photoUrl, title: s.name);
                },
              ),
            ],
            ListTile(
              leading: const Icon(Icons.camera_alt_rounded, color: Colors.green),
              title: Text(s.photoUrl.isNotEmpty ? 'Change / Upload New Photo' : 'Upload Student Photo'),
              subtitle: const Text('Capture with camera or choose from gallery'),
              onTap: () async {
                Navigator.pop(ctx);
                await _updateStudentPhoto(context, s, libraryId);
              },
            ),
            if (s.photoUrl.isNotEmpty) ...[
              ListTile(
                leading: const Icon(Icons.delete_outline_rounded, color: Colors.red),
                title: const Text('Remove Photo', style: TextStyle(color: Colors.red)),
                onTap: () async {
                  Navigator.pop(ctx);
                  await _removeStudentPhoto(context, s, libraryId);
                },
              ),
            ],
            const SizedBox(height: 8),
          ],
        ),
      ),
      ),
    );
  }

  Future<void> _updateStudentPhoto(BuildContext context, StudentModel s, String libraryId) async {
    try {
      final newUrl = await ImageService.pickAndUploadImage(
        context: context,
        folder: 'libraries/$libraryId/students/${s.id}',
        canRemove: false,
      );

      if (newUrl == null || newUrl.isEmpty) return;

      await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('students')
          .doc(s.id)
          .update({'photoUrl': newUrl});

      if (s.userId != null && s.userId!.isNotEmpty) {
        FirebaseFirestore.instance
            .collection('users')
            .doc(s.userId!)
            .update({'photoUrl': newUrl})
            .catchError((_) {});
      }

      ref.invalidate(studentsStreamProvider);

      if (mounted) {
        setState(() {
          student = s.copyWith(photoUrl: newUrl);
        });
        ScaffoldMessenger.of(this.context).showSnackBar(
          SnackBar(
            content: Text('Profile photo for ${s.name} updated successfully! 📸'),
            backgroundColor: const Color(0xFF059669),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(this.context, e, actionContext: 'photo upload');
      }
    }
  }

  Future<void> _removeStudentPhoto(BuildContext context, StudentModel s, String libraryId) async {
    try {
      await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('students')
          .doc(s.id)
          .update({'photoUrl': ''});

      if (s.userId != null && s.userId!.isNotEmpty) {
        FirebaseFirestore.instance
            .collection('users')
            .doc(s.userId!)
            .update({'photoUrl': ''})
            .catchError((_) {});
      }

      ref.invalidate(studentsStreamProvider);

      if (mounted) {
        setState(() {
          student = s.copyWith(photoUrl: '');
        });
        ScaffoldMessenger.of(this.context).showSnackBar(
          SnackBar(
            content: Text('Profile photo for ${s.name} removed.'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(this.context, e, actionContext: 'remove photo');
      }
    }
  }

  Widget _buildStudentHeader(BuildContext context, StudentModel s) {
    return             Row(
              children: [
                GestureDetector(
                  onTap: () => _showPhotoActionSheet(context, s),
                  child: Stack(
                    children: [
                      HeroMode(
                        enabled: !widget.isEmbeddedInSplitView,
                        child: Hero(
                          tag: 'student-avatar-${s.id}',
                          child: ClipOval(
                            child: Container(
                              width: 80,
                              height: 80,
                              color: Theme.of(context).colorScheme.primaryContainer,
                              child: s.photoUrl.trim().isNotEmpty
                                  ? ImageService.buildImageWidget(
                                      s.photoUrl,
                                      width: 80,
                                      height: 80,
                                      fit: BoxFit.cover,
                                    )
                                  : Center(
                                      child: Text(
                                        s.name.isNotEmpty ? s.name[0].toUpperCase() : '?',
                                        style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: CircleAvatar(
                          radius: 13,
                          backgroundColor: Theme.of(context).colorScheme.primary,
                          child: Icon(
                            s.photoUrl.isNotEmpty ? Icons.camera_alt_rounded : Icons.add_a_photo_rounded,
                            size: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        MessageTemplateService.toTitleCase(s.name),
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                        maxLines: 2,
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.phone_rounded, size: 14, color: Colors.grey),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              s.phone,
                              style: Theme.of(context).textTheme.bodyMedium,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      if (s.email.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            const Icon(Icons.email_outlined, size: 14, color: Colors.grey),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                s.email,
                                style: Theme.of(context).textTheme.bodySmall,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                      if (s.membershipNumber != null && s.membershipNumber!.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        GestureDetector(
                          onLongPress: () {
                            Clipboard.setData(ClipboardData(text: s.membershipNumber!));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Membership ID copied'),
                                duration: Duration(seconds: 1),
                              ),
                            );
                          },
                          child: Row(
                            children: [
                              const Icon(Icons.badge_outlined, size: 14, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(
                                'ID: ${s.membershipNumber}',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(Icons.copy, size: 12, color: Colors.grey),
                            ],
                          ),
                        ),
                      ] else ...[
                        const SizedBox(height: 4),
                        InkWell(
                          onTap: () => _assignSequentialId(s),
                          borderRadius: BorderRadius.circular(4),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.add_card, size: 14, color: Theme.of(context).colorScheme.primary),
                              const SizedBox(width: 4),
                              Text(
                                'Assign Sequential ID',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Theme.of(context).colorScheme.primary,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: [
                          Chip(
                            label: Text(s.effectiveMembershipStatus.name.toUpperCase()),
                            backgroundColor: _getStatusColor(s.effectiveMembershipStatus).withValues(alpha: 0.15),
                            labelStyle: TextStyle(color: _getStatusColor(s.effectiveMembershipStatus), fontWeight: FontWeight.bold, fontSize: 12),
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          if (s.isCurrentlyFrozen)
                            Chip(
                              avatar: const Icon(Icons.ac_unit_rounded, size: 14, color: Color(0xFFD97706)),
                              label: const Text('STUDY LEAVE (FROZEN)'),
                              backgroundColor: const Color(0xFFFEF3C7),
                              labelStyle: const TextStyle(color: Color(0xFFB45309), fontWeight: FontWeight.bold, fontSize: 11),
                              padding: const EdgeInsets.symmetric(horizontal: 4),
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                          if (s.hasPowerSurcharge)
                            Chip(
                              avatar: const Icon(Icons.bolt_rounded, size: 14, color: Color(0xFFD97706)),
                              label: Text('AC / POWER (+₹${(s.powerSurchargeAmount ?? 150.0).toStringAsFixed(0)})'),
                              backgroundColor: const Color(0xFFFEF3C7),
                              labelStyle: const TextStyle(color: Color(0xFFB45309), fontWeight: FontWeight.bold, fontSize: 11),
                              padding: const EdgeInsets.symmetric(horizontal: 4),
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 10,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.history_edu_rounded, size: 14, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(
                                'Admitted: ${DateFormat('dd MMM yyyy').format(s.effectiveAdmissionDate)}',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                          InkWell(
                            onTap: () => _showAdjustDatesDialog(s),
                            borderRadius: BorderRadius.circular(4),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.edit_calendar_rounded, size: 13, color: Theme.of(context).colorScheme.primary),
                                  const SizedBox(width: 3),
                                  Text(
                                    'Adjust Dates',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: Theme.of(context).colorScheme.primary,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () => _showAdjustDueDialog(s),
                            borderRadius: BorderRadius.circular(4),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.account_balance_wallet_outlined,
                                    size: 13,
                                    color: (s.pendingDueBalance ?? 0) > 0 ? const Color(0xFFD97706) : Theme.of(context).colorScheme.primary,
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    (s.pendingDueBalance ?? 0) > 0
                                        ? 'Due: ₹${(s.pendingDueBalance ?? 0).toStringAsFixed(0)} (Edit)'
                                        : 'Set Due',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: (s.pendingDueBalance ?? 0) > 0 ? const Color(0xFFD97706) : Theme.of(context).colorScheme.primary,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () => _showAdjustWalletDialog(s),
                            borderRadius: BorderRadius.circular(6),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.savings_outlined,
                                    size: 13,
                                    color: (s.walletBalance ?? 0) > 0 ? const Color(0xFF059669) : Theme.of(context).colorScheme.primary,
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    (s.walletBalance ?? 0) > 0
                                        ? 'Wallet: ₹${(s.walletBalance ?? 0).toStringAsFixed(0)} (Edit)'
                                        : 'Set Wallet',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: (s.walletBalance ?? 0) > 0 ? const Color(0xFF059669) : Theme.of(context).colorScheme.primary,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            );
  }

  Widget _buildHeroActionRow(BuildContext context, StudentModel s) {
    final hasPlan = s.planId != null && s.planId!.isNotEmpty;
    final isBlocked = s.membershipStatus == MembershipStatus.blocked;
    final dueBalance = s.pendingDueBalance ?? 0.0;

    if (isBlocked) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.red.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            const Icon(Icons.block_rounded, color: Colors.red, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Student Access is Blocked', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                  if (s.blockedReason != null && s.blockedReason!.isNotEmpty)
                    Text('Reason: ${s.blockedReason}', style: const TextStyle(fontSize: 12, color: Colors.redAccent)),
                ],
              ),
            ),
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: Colors.green),
              icon: const Icon(Icons.lock_open_rounded, size: 16),
              label: const Text('Unblock'),
              onPressed: () async {
                final libraryId = ref.read(currentLibraryIdProvider) ?? '';
                final repo = ref.read(studentRepositoryProvider);
                await repo.unblockStudent(libraryId, s.id);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Student unblocked ✓'), backgroundColor: Colors.green),
                  );
                  _loadStudent();
                }
              },
            ),
          ],
        ),
      );
    }

    return Row(
      children: [
        // Primary Action: Renew Membership (or Assign Plan)
        Expanded(
          flex: 3,
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF059669),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 13),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 1,
            ),
            icon: Icon(hasPlan ? Icons.autorenew_rounded : Icons.assignment_turned_in_rounded, size: 18),
            label: Text(
              hasPlan
                  ? (AppLocalizations.of(context)?.renewMembershipBtn ?? 'Renew Membership')
                  : (AppLocalizations.of(context)?.assignPlanBtn ?? 'Assign Plan'),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            onPressed: () {
              if (hasPlan) {
                _openRenewalFlow(context, s, planPrice);
              } else {
                _showAssignPlanSheet();
              }
            },
          ),
        ),
        const SizedBox(width: 10),
        // Secondary Action: Record Fee or Clear Outstanding Due
        Expanded(
          flex: 2,
          child: dueBalance > 0
              ? FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFD97706),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  icon: const Icon(Icons.payment_rounded, size: 18),
                  label: Text(
                    'Pay Due ₹${dueBalance.toStringAsFixed(0)}',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onPressed: () => _openRecordPaymentFlow(context, s),
                )
              : OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF059669),
                    side: const BorderSide(color: Color(0xFF10B981)),
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  icon: const Icon(Icons.add_circle_outline_rounded, size: 17),
                  label: Text(
                    AppLocalizations.of(context)?.recordFeeBtn ?? 'Record Fee',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onPressed: () => _openRecordPaymentFlow(context, s),
                ),
        ),
      ],
    );
  }

  Future<void> _showDirectAlertDialog(BuildContext context, StudentModel s) async {
    final libId = ref.read(currentLibraryIdProvider) ?? '';
    if (libId.isEmpty) return;

    final titleCtrl = TextEditingController(text: 'Message from Library Admin');
    final bodyCtrl = TextEditingController();
    bool sending = false;
    String? inlineError;

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) => AlertDialog(
          title: Row(
            children: [
              const Icon(Icons.notifications_active_rounded, color: Color(0xFFD97706)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Send In-App Alert to ${s.name.split(' ').first}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (inlineError != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text(inlineError!, style: const TextStyle(color: Colors.red, fontSize: 12)),
                  ),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Alert Title',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: bodyCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Message *',
                    hintText: 'e.g. Please visit reception regarding your desk or renewal.',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: sending ? null : () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton.icon(
              onPressed: sending
                  ? null
                  : () async {
                      final msg = bodyCtrl.text.trim();
                      if (msg.isEmpty) {
                        setDlgState(() => inlineError = 'Please enter a message.');
                        return;
                      }
                      setDlgState(() {
                        sending = true;
                        inlineError = null;
                      });
                      try {
                        await AppNotificationService.sendNotification(
                          libraryId: libId,
                          title: titleCtrl.text.trim().isEmpty
                              ? 'Message from Library Admin'
                              : titleCtrl.text.trim(),
                          body: msg,
                          type: 'direct_message',
                          targetRole: 'student',
                          targetUserId: s.id,
                          actionRoute: '/student/home',
                          metadata: {
                            'studentId': s.id,
                            'studentName': s.name,
                          },
                        );
                        if (ctx.mounted) Navigator.pop(ctx);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('In-App Alert sent to ${s.name} ✓'),
                              backgroundColor: Colors.green.shade700,
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        }
                      } catch (e) {
                        setDlgState(() {
                          sending = false;
                          inlineError = 'Failed to send alert: $e';
                        });
                      }
                    },
              icon: sending
                  ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Icon(Icons.send_rounded, size: 16),
              label: const Text('Send Alert'),
            ),
          ],
        ),
      ),
    );

    titleCtrl.dispose();
    bodyCtrl.dispose();
  }

  Widget _buildQuickActionBar(BuildContext context, StudentModel s) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          if (s.phone.isNotEmpty) ...[
            _buildQuickActionPill(
              context: context,
              icon: Icons.phone_rounded,
              label: 'Call',
              color: const Color(0xFF0284C7),
              onTap: () async {
                final uri = Uri.parse('tel:${s.phone}');
                if (await canLaunchUrl(uri)) await launchUrl(uri);
              },
            ),
            const SizedBox(width: 8),
            _buildQuickActionPill(
              context: context,
              icon: Icons.chat_rounded,
              label: 'WhatsApp',
              color: const Color(0xFF25D366),
              onTap: () => _showWhatsAppSheet(context, s),
            ),
            const SizedBox(width: 8),
          ],
          _buildQuickActionPill(
            context: context,
            icon: Icons.event_seat_rounded,
            label: s.seatId != null && s.seatId!.isNotEmpty
                ? (AppLocalizations.of(context)?.changeDeskBtn ?? 'Change Desk')
                : (AppLocalizations.of(context)?.assignDeskBtn ?? 'Assign Desk'),
            color: const Color(0xFF8B5CF6),
            onTap: _showAssignSeatSheet,
          ),
          const SizedBox(width: 8),
          _buildQuickActionPill(
            context: context,
            icon: Icons.badge_outlined,
            label: 'ID Card',
            color: const Color(0xFF0D9488),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => IdCardPreviewScreen(
                    student: s,
                    seatLabel: (s.seatId != null && s.seatId!.isNotEmpty) ? seatLabel : null,
                    sectionName: (s.seatId != null && s.seatId!.isNotEmpty) ? sectionName : null,
                    planName: planName,
                  ),
                ),
              );
            },
          ),
          const SizedBox(width: 8),
          _buildQuickActionPill(
            context: context,
            icon: Icons.more_horiz_rounded,
            label: 'More',
            color: isDark ? Colors.grey.shade400 : Colors.grey.shade700,
            onTap: () => _showMoreActionsSheet(context, s),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionPill({
    required BuildContext context,
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return StudentQuickActionPill(
      icon: icon,
      label: label,
      color: color,
      onTap: onTap,
    );
  }

  void _openRecordPaymentFlow(
    BuildContext context,
    StudentModel s, {
    DateTime? initialStartDate,
    DateTime? initialEndDate,
    double? overridePlanPrice,
    double? overrideDue,
  }) {
    final due = overrideDue ?? (s.pendingDueBalance ?? 0.0);
    double resolvedPlanPrice = overridePlanPrice ?? planPrice;
    if (resolvedPlanPrice <= 0) {
      if (s.planId == 'custom' && (s.customPlanFee ?? 0) > 0) {
        resolvedPlanPrice = s.customPlanFee!;
      } else if (s.planId != null && s.planId!.isNotEmpty) {
        final plans = ref.read(plansStreamProvider).value ?? [];
        final matched = plans.where((p) => p.id == s.planId);
        if (matched.isNotEmpty) {
          resolvedPlanPrice = matched.first.price;
        }
      }
    }
    final effectivePrice = overridePlanPrice ?? (due > 0 ? due : resolvedPlanPrice);
    final isDueOrExplicitCycle = due > 0 || initialStartDate != null || initialEndDate != null;
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute(
        builder: (context) => RecordPaymentScreen(
          studentId: widget.studentId,
          studentName: s.name,
          studentPhone: s.phone,
          planPrice: effectivePrice,
          pendingDue: due,
          initialStartDate: isDueOrExplicitCycle ? (initialStartDate ?? s.planStartDate) : null,
          initialEndDate: isDueOrExplicitCycle ? (initialEndDate ?? s.planEndDate) : null,
        ),
      ),
    ).then((_) {
      if (mounted) _loadStudent();
    });
  }

  Future<void> _showResetPinDialog(BuildContext context, StudentModel s) async {
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.lock_reset_rounded, color: Color(0xFFEA580C), size: 28),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Reset Student Security PIN',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline_rounded, color: Colors.orange, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Student: ${s.name} (${s.phone})',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12.5),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'This will administratively reset the student\'s 4-digit security PIN and clear any active lockout timer.',
              style: TextStyle(fontSize: 13, height: 1.4),
            ),
            const SizedBox(height: 10),
            const Text(
              '⚡ Live Instant Unlock: The student\'s device will unlock in real time via Cloud Firestore sync without requiring an app reload.',
              style: TextStyle(fontSize: 12, height: 1.35, color: Colors.green),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: const Color(0xFFEA580C)),
            icon: const Icon(Icons.check_rounded, size: 16),
            label: const Text('Reset & Unlock Now'),
            onPressed: () => Navigator.pop(ctx, true),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    try {
      await BiometricService.adminResetStudentPin(
        libraryId: libraryId,
        studentId: s.id,
        authUid: s.userId,
      );

      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle_rounded, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text('PIN reset for ${s.name}. Student pass unlocked in real-time ✓'),
              ),
            ],
          ),
          backgroundColor: const Color(0xFF059669),
          behavior: SnackBarBehavior.floating,
        ),
      );
      _loadStudent();
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppErrorFormatter.toUserFriendly(e)), backgroundColor: Colors.red),
      );
    }
  }

  void _showMoreActionsSheet(BuildContext context, StudentModel s) {
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    final isBlocked = s.membershipStatus == MembershipStatus.blocked;
    final isFrozen = s.isCurrentlyFrozen;
    final hasPlan = s.planId != null && s.planId!.isNotEmpty;

    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(ctx).size.height * 0.85,
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    child: Row(
                      children: [
                        Text(
                          'Membership & Safety Controls',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        IconButton(
                          icon: const Icon(Icons.close, size: 20),
                          onPressed: () => Navigator.pop(ctx),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  Flexible(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.only(
                        top: 4,
                        bottom: 16 + MediaQuery.of(ctx).padding.bottom,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                ListTile(
                  leading: const Icon(Icons.notifications_active_rounded, color: Color(0xFFD97706)),
                  title: const Text('Send In-App Alert'),
                  subtitle: const Text('Send a direct message or reminder to the student app'),
                  onTap: () {
                    Navigator.pop(ctx);
                    _showDirectAlertDialog(context, s);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.lock_reset_rounded, color: Color(0xFFEA580C)),
                  title: const Text('Reset Student Portal PIN'),
                  subtitle: const Text('Clear or reset the student\'s 4-digit security lock PIN'),
                  onTap: () {
                    Navigator.pop(ctx);
                    _showResetPinDialog(context, s);
                  },
                ),
                if (hasPlan && !isBlocked) ...[
                  ListTile(
                    leading: Icon(
                      isFrozen ? Icons.wb_sunny_rounded : Icons.ac_unit_rounded,
                      color: isFrozen ? const Color(0xFFD97706) : const Color(0xFF2563EB),
                    ),
                    title: Text(isFrozen ? 'Unfreeze Membership' : 'Freeze Membership (Study Leave)'),
                    subtitle: Text(
                      isFrozen
                          ? 'Restore active membership and seat privileges'
                          : 'Pause membership for scheduled study leave without losing days',
                    ),
                    onTap: () {
                      Navigator.pop(ctx);
                      if (isFrozen) {
                        _showUnfreezeMembershipDialog(context, s);
                      } else {
                        _showFreezeMembershipDialog(context, s);
                      }
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.exit_to_app_rounded, color: Colors.deepOrange),
                    title: const Text('Early Exit / Refund'),
                    subtitle: const Text('End membership early and process security deposit/dues refund'),
                    onTap: () {
                      Navigator.pop(ctx);
                      _showEarlyExitDialog(context, s);
                    },
                  ),
                ],
                ListTile(
                  leading: Icon(
                    isBlocked ? Icons.lock_open_rounded : Icons.block_rounded,
                    color: isBlocked ? Colors.green : Colors.red,
                  ),
                  title: Text(
                    isBlocked ? 'Unblock Student' : 'Block Student',
                    style: TextStyle(color: isBlocked ? Colors.green : Colors.red, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    isBlocked
                        ? 'Lift access restriction and allow student back into app'
                        : 'Temporarily suspend student access (Seat stays assigned)',
                  ),
                  onTap: () async {
                    Navigator.pop(ctx);
                    if (isBlocked) {
                      final repo = ref.read(studentRepositoryProvider);
                      await repo.unblockStudent(libraryId, s.id);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Student unblocked ✓'), backgroundColor: Colors.green),
                        );
                        _loadStudent();
                      }
                    } else {
                      _showBlockStudentDialog(context, s);
                    }
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.edit_rounded, color: Colors.blueGrey),
                  title: const Text('Edit Student Profile'),
                  subtitle: const Text('Update contact details, educational info, or ID proofs'),
                  onTap: () async {
                    Navigator.pop(ctx);
                    await context.push('/admin/students/${widget.studentId}/edit');
                    _loadStudent();
                  },
                ),
                if (ref.watch(canDeleteStudentsProvider)) ...[
                  ListTile(
                    leading: const Icon(Icons.delete_forever_rounded, color: Colors.red),
                    title: const Text('Delete Student Record', style: TextStyle(color: Colors.red)),
                    subtitle: const Text('Permanently remove student and all historical data'),
                    onTap: () {
                      Navigator.pop(ctx);
                      _deleteStudent();
                    },
                  ),
                ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _showBlockStudentDialog(BuildContext context, StudentModel s) async {
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    String reason = '';
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        final ctrl = TextEditingController();
        return AlertDialog(
          title: const Text('Block Student'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Student will be locked out of the app. Seat stays assigned.'),
              const SizedBox(height: 12),
              TextField(
                controller: ctrl,
                decoration: const InputDecoration(
                  labelText: 'Reason for blocking *',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
                onChanged: (v) => reason = v,
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                if (reason.trim().isEmpty) return;
                Navigator.pop(ctx, true);
              },
              child: const Text('Block'),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !context.mounted) return;
    final repo = ref.read(studentRepositoryProvider);
    await repo.blockStudent(libraryId, s.id, reason: reason.trim());
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Student blocked'), backgroundColor: Colors.orange),
      );
      _loadStudent();
    }
  }

  Widget _buildDeskAndPlanTab(BuildContext context, StudentModel s) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 110.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildSeatInfoCard(context, s),
          const SizedBox(height: 16),
          _buildPlanInfoCard(context, s),
          const SizedBox(height: 16),
          _buildProfileDetailsCard(context, s),
        ],
      ),
    );
  }

  Widget _buildPaymentsTab(BuildContext context, StudentModel s) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 110.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildPaymentHistoryCard(context, s),
        ],
      ),
    );
  }

  Widget _buildProfileKycTab(BuildContext context, StudentModel s) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 110.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildProfileDetailsCard(context, s),
        ],
      ),
    );
  }

  Widget _buildActivityTab(BuildContext context, StudentModel s) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 110.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildInAppAlertsHistoryCard(context, s),
          const SizedBox(height: 16),
          _buildActivityAndPinCard(context, s),
        ],
      ),
    );
  }

  Widget _buildInAppAlertsHistoryCard(BuildContext context, StudentModel s) {
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    if (libraryId.isEmpty) return const SizedBox.shrink();
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.forum_outlined, size: 20, color: Colors.amber),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'In-App Alerts & Replies History',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                TextButton.icon(
                  onPressed: () => _showDirectAlertDialog(context, s),
                  icon: const Icon(Icons.add_alert_outlined, size: 16),
                  label: const Text('New Alert'),
                ),
              ],
            ),
            const Divider(height: 20),
            StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: FirebaseFirestore.instance
                  .collection('libraries')
                  .doc(libraryId)
                  .collection('notifications')
                  .where('targetUserId', isEqualTo: s.id)
                  .snapshots()
                  .handleError((_) {}),
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting && !snap.hasData) {
                  return const Center(child: Padding(padding: EdgeInsets.all(12), child: CircularProgressIndicator()));
                }
                final alerts = (snap.data?.docs ?? [])
                    .where((d) => (d.data()['type'] ?? '') == 'direct_message')
                    .toList()
                  ..sort((a, b) {
                    DateTime parseTs(dynamic raw) {
                      if (raw is Timestamp) return raw.toDate();
                      if (raw is String) return DateTime.tryParse(raw) ?? DateTime(2000);
                      return DateTime(2000);
                    }
                    return parseTs(b.data()['createdAt']).compareTo(parseTs(a.data()['createdAt']));
                  });

                if (alerts.isEmpty) {
                  return Text(
                    'No In-App Alerts sent to ${s.name.split(' ').first} yet.',
                    style: TextStyle(fontSize: 12.5, color: theme.colorScheme.outline),
                  );
                }

                return Column(
                  children: alerts.map((doc) {
                    final d = doc.data();
                    final title = (d['title'] ?? 'Message from Library Admin').toString();
                    final body = (d['body'] ?? '').toString();
                    final isRead = d['read'] == true;
                    final isEdited = d['isEdited'] == true;
                    final lastReply = (d['lastReplyText'] ?? '').toString();

                    return InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => InAppAlertThreadSheet.show(
                        context,
                        libraryId: libraryId,
                        alertId: doc.id,
                        isAdmin: true,
                        studentId: s.id,
                        studentName: s.name,
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    title,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (isEdited)
                                  Container(
                                    margin: const EdgeInsets.only(right: 6),
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                                    decoration: BoxDecoration(
                                      color: Colors.amber.withValues(alpha: 0.2),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: const Text('Edited', style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.bold, color: Color(0xFFB45309))),
                                  ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: (isRead ? Colors.green : Colors.orange).withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    isRead ? 'Seen' : 'Unread',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: isRead ? const Color(0xFF059669) : const Color(0xFFD97706),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(body, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12.5)),
                            if (lastReply.isNotEmpty) ...[
                              const SizedBox(height: 6),
                              Text(
                                'Latest reply: $lastReply',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: 11.5, color: theme.colorScheme.primary, fontWeight: FontWeight.w600),
                              ),
                            ],
                            const SizedBox(height: 4),
                            Text(
                              'Tap to view replies, edit, or delete',
                              style: TextStyle(fontSize: 10.5, color: theme.colorScheme.outline),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileDetailsCard(BuildContext context, StudentModel s) {
    return Consumer(
      builder: (context, ref, _) {
        final formFields = ref.watch(formConfigStreamProvider).value ?? FormConfigService.defaultBuiltinFields;
        bool vis(String id) => FormConfigService.isFieldVisibleOnSurface(formFields, id, profile: true);
        String lbl(String id, String def) => FormConfigService.getFieldLabel(formFields, id, def);

        final configuredById = <String, Map<String, dynamic>>{
          for (final f in formFields)
            if ((f['id'] ?? '').toString().isNotEmpty) (f['id']).toString(): f,
        };

        final targetExam = (s.targetExamName ?? '').trim().isNotEmpty
            ? s.targetExamName!.trim()
            : (s.customFields['prep']?.toString().trim() ?? '');

        final customEntries = s.customFields.entries.where((e) {
          if (_isInternalKey(e.key)) return false;
          if (e.value == null || e.value.toString().trim().isEmpty) return false;
          final cfg = configuredById[e.key];
          if (cfg != null) {
            return (cfg['visible'] != false) && (cfg['showOnProfile'] != false);
          }
          return true;
        }).toList();

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.info_outline_rounded, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(width: 8),
                    Text('Profile Details', style: Theme.of(context).textTheme.titleLarge),
                  ],
                ),
                const SizedBox(height: 12),
                if (vis('fatherName') && s.fatherName.isNotEmpty)
                  _buildDetailRow(context, lbl('fatherName', 'Father / Guardian'), s.fatherName, Icons.family_restroom_rounded),
                if (vis('dob') && s.dob != null)
                  _buildDetailRow(context, lbl('dob', 'Date of Birth'), DateFormat('dd MMM yyyy').format(s.dob!), Icons.cake_outlined),
                if (vis('gender'))
                  _buildDetailRow(context, lbl('gender', 'Gender'), s.gender.name.toUpperCase(), Icons.people_outline_rounded),
                if (vis('email') && s.email.isNotEmpty)
                  _buildDetailRow(context, lbl('email', 'Email'), s.email, Icons.email_outlined),
                if (vis('govId') && s.govIdNumber.isNotEmpty)
                  _buildGovIdRow(context, s.govIdType.name.toUpperCase(), s.govIdNumber),
                if (vis('govId'))
                  _buildGovIdDocCard(context, s),
                if (vis('prep') && targetExam.isNotEmpty)
                  _buildDetailRow(context, lbl('prep', 'Target Exam'), targetExam, Icons.track_changes_rounded),
                if (vis('college') && s.college.isNotEmpty)
                  _buildDetailRow(context, lbl('college', 'College / Institute'), s.college, Icons.school_outlined),
                if ((vis('course') || vis('year')) && s.course.isNotEmpty)
                  _buildDetailRow(context, lbl('course', 'Course & Year'), '${s.course} ${s.year.isNotEmpty ? "(${s.year})" : ""}', Icons.menu_book_outlined),
                if ((vis('address') || vis('pincode')) && (s.address.isNotEmpty || s.pincode.isNotEmpty))
                  _buildDetailRow(
                    context,
                    lbl('address', 'Address'),
                    s.address.isNotEmpty
                        ? '${s.address} ${s.pincode.isNotEmpty ? "- ${s.pincode}" : ""}'
                        : 'PIN: ${s.pincode}',
                    Icons.location_on_outlined,
                  ),
                if (vis('emergencyContact') && s.emergencyContact.isNotEmpty)
                  _buildDetailRow(context, lbl('emergencyContact', 'Emergency Contact'), s.emergencyContact, Icons.phone_in_talk_outlined),
                if (vis('bloodGroup') && s.bloodGroup != null && s.bloodGroup!.isNotEmpty)
                  _buildDetailRow(context, lbl('bloodGroup', 'Blood Group'), s.bloodGroup!, Icons.bloodtype_outlined),
                if (vis('rollNumber') && s.rollNumber != null && s.rollNumber!.isNotEmpty)
                  _buildDetailRow(context, lbl('rollNumber', 'Roll / Enroll No.'), s.rollNumber!, Icons.badge_outlined),
                () {
                  final cleanNote = _sanitizeDisplayNote(s.notes, s);
                  if (cleanNote.isNotEmpty) {
                    return _buildDetailRow(
                      context,
                      'Notes',
                      cleanNote,
                      Icons.note_alt_outlined,
                      trailingAction: Tooltip(
                        message: 'Edit Note',
                        child: InkWell(
                          onTap: () => _showQuickEditNotesDialog(context, s),
                          borderRadius: BorderRadius.circular(4),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2.0),
                            child: Icon(Icons.edit_outlined, size: 16, color: Theme.of(context).colorScheme.primary),
                          ),
                        ),
                      ),
                    );
                  } else {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2.0),
                      child: InkWell(
                        onTap: () => _showQuickEditNotesDialog(context, s),
                        borderRadius: BorderRadius.circular(6),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2.0),
                          child: Row(
                            children: [
                              Icon(Icons.note_add_outlined, size: 16, color: Colors.grey.shade500),
                              const SizedBox(width: 8),
                              Text(
                                '+ Add Note',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  color: Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }
                }(),
                // Admission Source Row (if student was created from an online admission request)
                () {
                  final rawReqId = s.customFields['originalRequestId']?.toString().trim() ??
                      s.customFields['requestId']?.toString().trim() ??
                      s.customFields['admissionRequestId']?.toString().trim();
                  if (rawReqId == null || rawReqId.isEmpty) return const SizedBox.shrink();

                  return _buildDetailRow(
                    context,
                    'Admission Source',
                    'Online Registration',
                    Icons.app_registration_rounded,
                    trailingAction: Tooltip(
                      message: 'View Admission Request',
                      child: InkWell(
                        onTap: () => context.push('/admin/requests/$rawReqId'),
                        borderRadius: BorderRadius.circular(4),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'View Request',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                              const SizedBox(width: 2),
                              Icon(Icons.arrow_forward_rounded, size: 13, color: Theme.of(context).colorScheme.primary),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }(),
                if (customEntries.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  const Divider(height: 16),
                  Text(
                    'Additional Information',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  for (final entry in customEntries)
                    _buildDetailRow(
                      context,
                      lbl(entry.key, _formatFieldKey(entry.key)),
                      entry.value.toString(),
                      Icons.tune_rounded,
                    ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _removeAssignedSeat(StudentModel s) async {
    final seatId = s.seatId;
    if (seatId == null || seatId.isEmpty) return;

    final friendlyDesk = SeatHelper.formatSeatLabel(
      seatId: seatId,
      rawLabel: seatLabel.isNotEmpty ? seatLabel : null,
      cols: sectionCols ?? 10,
    );

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Remove Seat Assignment?'),
        content: Text(
          'This will unassign $friendlyDesk from ${s.name} and immediately mark the desk as Available for other students.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Remove Seat'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    if (libraryId.isEmpty) return;

    try {
      final seatRepo = ref.read(seatRepositoryProvider);
      var targetSectionId = s.sectionId ?? '';
      if (targetSectionId.isEmpty) {
        final found = await seatRepo.findSeatInLibrary(libraryId, seatId);
        targetSectionId = found?.sectionId ?? '';
      }
      if (targetSectionId.isEmpty) {
        throw Exception('Could not locate the section for $friendlyDesk.');
      }

      await seatRepo.unassignStudent(
        libraryId: libraryId,
        sectionId: targetSectionId,
        seatId: seatId,
        studentId: s.id,
      );

      if (!mounted) return;
      setState(() {
        previousSeatLabel = seatLabel;
        previousSectionName = sectionName;
        student = s.copyWith(
          seatId: null,
          sectionId: null,
          previousSeatId: seatId,
          previousSectionId: targetSectionId,
        );
        seatLabel = '';
        sectionName = '';
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Removed $friendlyDesk from ${s.name}'),
          backgroundColor: Colors.green,
        ),
      );
      _loadStudent();
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'seat');
      }
    }
  }

  Widget _buildSeatInfoCard(BuildContext context, StudentModel s) {
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    final sectionsList = ref.watch(sectionsProvider).value ?? const [];
    final allSeats = ref.watch(allSeatsProvider);
    final isInactiveOrArchived =
        s.membershipStatus == MembershipStatus.inactive ||
        s.membershipStatus == MembershipStatus.archived;

    String? effectiveSeatId;
    String? effectiveSectionId = s.sectionId;
    String? liveSeatLabel;
    for (final seat in allSeats) {
      if (seat.studentId == s.id ||
          (s.userId != null && s.userId!.isNotEmpty && seat.studentId == s.userId)) {
        effectiveSeatId = seat.id;
        effectiveSectionId = seat.sectionId.isNotEmpty ? seat.sectionId : effectiveSectionId;
        liveSeatLabel = seat.label;
        break;
      }
    }
    if (effectiveSeatId == null && !(isInactiveOrArchived && allSeats.isNotEmpty)) {
      if (s.seatId != null && s.seatId!.isNotEmpty) {
        effectiveSeatId = s.seatId;
      }
    }

    String resolvedSectionName = sectionName;
    if (resolvedSectionName.isEmpty && effectiveSectionId != null && effectiveSectionId.isNotEmpty) {
      for (final sec in sectionsList) {
        if (sec.id == effectiveSectionId) {
          resolvedSectionName = sec.name;
          break;
        }
      }
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildDuplicateProfileWarning(s),
        _buildPendingStudentRequestsBanner(libraryId, s),
        Card(
          child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.event_seat_rounded, color: Theme.of(context).colorScheme.primary),
                        const SizedBox(width: 8),
                        Text('Seat Info', style: Theme.of(context).textTheme.titleLarge),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Builder(
                      builder: (ctx) {
                        final liveGraceSettings = ref.watch(gracePeriodSettingsStreamProvider).value;
                        final liveGraceDays = AppDateUtils.resolveGraceDays(liveGraceSettings, planId: s.planId);
                        final nextAction = StudentIntelligenceService.computeSmartNextAction(
                          s,
                          gracePeriodDays: liveGraceDays,
                        );
                        if (nextAction.priority != SmartActionPriority.high &&
                            nextAction.priority != SmartActionPriority.medium) {
                          return const SizedBox.shrink();
                        }
                        final accent = nextAction.priority == SmartActionPriority.high
                            ? Colors.deepOrange
                            : Colors.indigo;
                        return Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: accent.withValues(alpha: 0.25)),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.auto_awesome_rounded, size: 16, color: accent),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  '${nextAction.title} — ${nextAction.subtitle}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Theme.of(ctx).colorScheme.onSurface,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    if (effectiveSeatId != null && effectiveSeatId.isNotEmpty)
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final isNarrow = constraints.maxWidth < 460;
                          final infoRow = Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.primaryContainer,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(Icons.chair, size: 32, color: Theme.of(context).colorScheme.primary),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      SeatHelper.formatSeatLabel(
                                        seatId: effectiveSeatId,
                                        rawLabel: (liveSeatLabel != null && liveSeatLabel.isNotEmpty)
                                            ? liveSeatLabel
                                            : (seatLabel.isNotEmpty ? seatLabel : null),
                                        cols: sectionCols ?? 10,
                                      ),
                                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      resolvedSectionName.isNotEmpty ? 'Section: $resolvedSectionName' : 'Section assigned',
                                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[400]),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                          final actionButtons = Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            alignment: isNarrow ? WrapAlignment.start : WrapAlignment.end,
                            children: [
                              OutlinedButton(
                                onPressed: _showAssignSeatSheet,
                                child: const Text('Change'),
                              ),
                              OutlinedButton.icon(
                                onPressed: () => _removeAssignedSeat(s),
                                icon: const Icon(Icons.link_off_rounded, size: 16),
                                label: const Text('Remove'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Theme.of(context).colorScheme.error,
                                  side: BorderSide(
                                    color: Theme.of(context).colorScheme.error.withValues(alpha: 0.45),
                                  ),
                                ),
                              ),
                            ],
                          );
                          if (isNarrow) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                infoRow,
                                const SizedBox(height: 12),
                                actionButtons,
                              ],
                            );
                          }
                          return Row(
                            children: [
                              Expanded(child: infoRow),
                              const SizedBox(width: 8),
                              actionButtons,
                            ],
                          );
                        },
                      )
                    else
                      Column(
                        children: [
                          Row(
                            children: [
                              Icon(Icons.chair_outlined, size: 40, color: Colors.grey[600]),
                              const SizedBox(width: 16),
                              const Expanded(child: Text('No seat assigned yet')),
                              FilledButton.icon(
                                onPressed: _showAssignSeatSheet,
                                icon: const Icon(Icons.add),
                                label: const Text('Assign Seat'),
                              ),
                            ],
                          ),
                          if (s.previousSeatId != null && s.previousSeatId!.isNotEmpty) ...[
                            const SizedBox(height: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.history_rounded, size: 18, color: Theme.of(context).colorScheme.primary),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Wrap(
                                      spacing: 6,
                                      runSpacing: 4,
                                      crossAxisAlignment: WrapCrossAlignment.center,
                                      children: [
                                        Text(
                                          'Previously Allocated: ${SeatHelper.formatSeatLabel(seatId: s.previousSeatId, rawLabel: previousSeatLabel.isNotEmpty ? previousSeatLabel : null, cols: sectionCols ?? 10)}',
                                          style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: Theme.of(context).colorScheme.onSurface),
                                        ),
                                        if (previousSeatAvailable != null)
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                            decoration: BoxDecoration(
                                              color: (previousSeatAvailable! ? Colors.green : Colors.orange).withValues(alpha: 0.14),
                                              borderRadius: BorderRadius.circular(999),
                                            ),
                                            child: Text(
                                              previousSeatAvailable! ? 'Available' : 'Occupied',
                                              style: TextStyle(
                                                fontSize: 10.5,
                                                fontWeight: FontWeight.w700,
                                                color: previousSeatAvailable! ? Colors.green.shade800 : Colors.orange.shade900,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  CozyPressable(
                                    pressScale: 0.94,
                                    onTap: () async {
                                      final targetSec = s.previousSectionId;
                                      final targetSeat = s.previousSeatId;
                                      if (targetSec != null && targetSeat != null) {
                                        // 1. Instant optimistic UI update on 1st tap (0ms latency)
                                        final restoredSeatNumber = previousSeatLabel.isNotEmpty
                                            ? previousSeatLabel
                                            : SeatHelper.formatSeatNumberOnly(seatId: targetSeat, cols: sectionCols ?? 10);
                                        final restoredSectionName = previousSectionName.isNotEmpty
                                            ? previousSectionName
                                            : (sectionName.isNotEmpty ? sectionName : 'Section assigned');

                                        setState(() {
                                          student = s.copyWith(
                                            seatId: targetSeat,
                                            sectionId: targetSec,
                                          );
                                          seatLabel = restoredSeatNumber;
                                          sectionName = restoredSectionName;
                                        });

                                        final friendlyDesk = SeatHelper.formatSeatLabel(
                                          seatId: targetSeat,
                                          rawLabel: restoredSeatNumber,
                                          cols: sectionCols ?? 10,
                                        );
                                        if (context.mounted) {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text('Restored $friendlyDesk for ${s.name} ✓'),
                                              backgroundColor: Colors.green,
                                            ),
                                          );
                                        }

                                        try {
                                          final seatRepo = ref.read(seatRepositoryProvider);
                                          await seatRepo.assignStudent(libraryId, targetSec, targetSeat, s.id);
                                          if (mounted) {
                                            _loadStudent();
                                          }
                                        } catch (e) {
                                          if (mounted && context.mounted) {
                                            // Revert optimistic state on failure
                                            setState(() {
                                              student = s;
                                              seatLabel = '';
                                              sectionName = '';
                                            });
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                content: Text('Failed to restore desk: $e'),
                                                backgroundColor: Colors.red,
                                              ),
                                            );
                                          }
                                        }
                                      } else {
                                        _showAssignSeatSheet();
                                      }
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(Icons.restore_rounded, size: 16, color: Theme.of(context).colorScheme.primary),
                                          const SizedBox(width: 4),
                                          Text(
                                            'Restore Desk',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                              color: Theme.of(context).colorScheme.primary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                  ],
                ),
              ),
            ),
      ],
    );
  }

  Widget _buildPendingStudentRequestsBanner(String libraryId, StudentModel student) {
    if (libraryId.isEmpty || widget.studentId.isEmpty) {
      return const SizedBox.shrink();
    }
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('requests')
          .where('studentId', isEqualTo: widget.studentId)
          .snapshots()
          .handleError((_) {}),
      builder: (context, snapshot) {
        final docs = (snapshot.data?.docs ?? []).where((d) {
          final rd = d.data();
          final st = (rd['status'] ?? '').toString().toLowerCase();
          final isPending = st == 'pending' ||
              st == 'desk_payment_pending' ||
              st == 'payment_pending' ||
              st == 'submitted';
          if (!isPending) return false;
          if ((rd['type'] ?? '').toString().toLowerCase() == 'renewal' &&
              student.membershipStatus == MembershipStatus.active &&
              student.planEndDate != null) {
            final reqEnd = StudentModel.parseDateStatic(rd['cycleEndDate']);
            if (reqEnd != null) {
              final stuEndDay = DateTime(student.planEndDate!.year, student.planEndDate!.month, student.planEndDate!.day);
              final reqEndDay = DateTime(reqEnd.year, reqEnd.month, reqEnd.day);
              if (!stuEndDay.isBefore(reqEndDay)) return false;
            }
          }
          return true;
        }).toList();
        if (docs.isEmpty) return const SizedBox.shrink();

        final doc = docs.first;
        final data = doc.data();
        final reqType = (data['type'] ?? 'request').toString().toLowerCase();
        final planName = (data['requestedPlanName'] ?? data['planName'] ?? '').toString();
        final amt = (data['amount'] as num?)?.toDouble();
        final isRenewal = reqType == 'renewal';
        final title = isRenewal
            ? 'Pending Renewal Request${planName.isNotEmpty ? ': $planName' : ''}'
            : 'Pending ${reqType.replaceAll('_', ' ').toUpperCase()} Request';
        final subtitle = amt != null && amt > 0
            ? '₹${amt.toStringAsFixed(0)} • Tap to review & approve in Requests Hub'
            : 'Tap to review & approve in Requests Hub';

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFEFF6FF),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFF93C5FD), width: 1.2),
          ),
          child: Row(
            children: [
              const Icon(Icons.pending_actions_rounded, color: Color(0xFF1D4ED8), size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: Color(0xFF1E3A8A),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(fontSize: 11.5, color: Color(0xFF1E40AF)),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF1D4ED8),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  visualDensity: VisualDensity.compact,
                ),
                onPressed: () => context.push('/admin/requests/${doc.id}'),
                child: const Text('Review', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDuplicateProfileWarning(StudentModel s) {
    final allStudents = ref.watch(studentsStreamProvider).value ?? const <StudentModel>[];
    if (allStudents.isEmpty) return const SizedBox.shrink();

    String normPhone(String p) {
      final d = p.replaceAll(RegExp(r'\D'), '');
      return d.length > 10 ? d.substring(d.length - 10) : d;
    }

    String normId(String id) => id.replaceAll(RegExp(r'[^A-Za-z0-9]'), '').toUpperCase();

    final myPhone = normPhone(s.phone);
    final myEmail = s.email.trim().toLowerCase();
    final myGovId = normId(s.govIdNumber);
    final isMaskedGovId = myGovId.isEmpty || myGovId.contains('X') || myGovId.length < 4;

    final matches = <String>[];
    StudentModel? firstMatch;

    for (final other in allStudents) {
      if (other.id == s.id) continue;
      final reasons = <String>[];
      if (myPhone.length >= 10 && normPhone(other.phone) == myPhone) {
        reasons.add('Phone');
      }
      if (myEmail.isNotEmpty && other.email.trim().toLowerCase() == myEmail) {
        reasons.add('Email');
      }
      if (!isMaskedGovId && normId(other.govIdNumber) == myGovId) {
        reasons.add(s.govIdType.displayName);
      }
      if (reasons.isNotEmpty) {
        firstMatch ??= other;
        final mem = other.membershipNumber != null ? ' (#${other.membershipNumber})' : '';
        matches.add('${other.name}$mem • ${reasons.join(" & ")}');
      }
    }

    if (matches.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.amber.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.amber.withValues(alpha: 0.6)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.warning_amber_rounded, color: Colors.amber, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Duplicate Profile Details Detected',
                    style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Matches existing record: ${matches.join(" | ")}',
                    style: const TextStyle(fontSize: 11.5),
                  ),
                ],
              ),
            ),
            if (firstMatch != null)
              TextButton(
                style: TextButton.styleFrom(visualDensity: VisualDensity.compact),
                onPressed: () => context.push('${Routes.adminStudents}/${firstMatch!.id}', extra: firstMatch),
                child: const Text('View', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold)),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlanInfoCard(BuildContext context, StudentModel s) {
    final plansList = ref.watch(plansStreamProvider).value ?? const [];
    String resolvedPlanName = planName;
    double resolvedPlanPrice = planPrice;
    if (resolvedPlanName.isEmpty && s.planId != null) {
      if (s.planId == 'custom') {
        resolvedPlanName = s.customPlanName?.isNotEmpty == true ? s.customPlanName! : 'Custom Plan';
        if (resolvedPlanPrice <= 0 && (s.customPlanFee ?? 0) > 0) {
          resolvedPlanPrice = s.customPlanFee!;
        }
      } else {
        for (final p in plansList) {
          if (p.id == s.planId) {
            resolvedPlanName = p.name;
            if (resolvedPlanPrice <= 0) resolvedPlanPrice = p.price;
            break;
          }
        }
      }
    }
    return Card(
      child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.assignment_rounded, color: Theme.of(context).colorScheme.primary),
                        const SizedBox(width: 8),
                        Text('Plan Info', style: Theme.of(context).textTheme.titleLarge),
                      ],
                    ),
                    const SizedBox(height: 16),
                    if (s.planId != null)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final isNarrow = constraints.maxWidth < 360;
                              final actions = Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  FilledButton.icon(
                                    style: FilledButton.styleFrom(
                                      backgroundColor: const Color(0xFF059669),
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                      visualDensity: VisualDensity.compact,
                                    ),
                                    icon: const Icon(Icons.autorenew_rounded, size: 16),
                                    label: const Text('Renew Plan', style: TextStyle(fontWeight: FontWeight.bold)),
                                    onPressed: () => _openRenewalFlow(context, s, planPrice),
                                  ),
                                  const SizedBox(width: 8),
                                  OutlinedButton(
                                    onPressed: _showAssignPlanSheet,
                                    style: OutlinedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                      visualDensity: VisualDensity.compact,
                                    ),
                                    child: const Text('Change'),
                                  ),
                                ],
                              );

                              if (isNarrow) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      resolvedPlanName.isNotEmpty ? resolvedPlanName : 'Plan Assigned',
                                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                                    ),
                                    if (resolvedPlanPrice > 0)
                                      Text(
                                        '₹${resolvedPlanPrice.toStringAsFixed(0)}',
                                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                          color: Theme.of(context).colorScheme.primary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    const SizedBox(height: 10),
                                    actions,
                                  ],
                                );
                              }

                              return Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          resolvedPlanName.isNotEmpty ? resolvedPlanName : 'Plan Assigned',
                                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                                        ),
                                        if (resolvedPlanPrice > 0)
                                          Text(
                                            '₹${resolvedPlanPrice.toStringAsFixed(0)}',
                                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                              color: Theme.of(context).colorScheme.primary,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  actions,
                                ],
                              );
                            },
                          ),
                          if (s.planStartDate != null && s.planEndDate != null) ...[
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                                const SizedBox(width: 8),
                                Text('${DateFormat.yMMMd().format(s.planStartDate!)} → ${DateFormat.yMMMd().format(s.planEndDate!)}'),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Builder(builder: (context) {
                              final daysLeft = s.daysRemaining ?? 0;
                              final gSettings = ref.watch(gracePeriodSettingsStreamProvider).value;
                              final gDays = AppDateUtils.resolveGraceDays(gSettings, planId: s.planId);
                              final effStatus = s.effectiveStatusWithGrace(gDays);
                              final isGrace = effStatus == MembershipStatus.grace;
                              final Color color;
                              final String label;
                              if (isGrace) {
                                final graceDay = s.graceDayNumberWith(gDays);
                                final graceLeft = s.graceDaysRemainingWith(gDays);
                                color = Colors.amber.shade800;
                                label = graceLeft == 0
                                    ? 'Grace Day $graceDay/$gDays • Ends Today'
                                    : 'Grace Day $graceDay/$gDays • ${graceLeft}d left';
                              } else {
                                color = daysLeft > 7 ? Colors.green : daysLeft > 0 ? Colors.orange : Colors.red;
                                label = daysLeft > 0
                                    ? '$daysLeft days remaining'
                                    : (daysLeft == 0 ? 'Expires Today' : 'Expired ${-daysLeft} days ago');
                              }
                              return Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: color.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
                              );
                            }),
                          ],
                          if ((s.walletBalance ?? 0) > 0) ...[
                            const SizedBox(height: 10),
                            WalletPassbookCard(
                              libraryId: ref.read(currentLibraryIdProvider) ?? '',
                              studentId: s.id,
                              currentBalance: s.walletBalance ?? 0.0,
                              onAdjustTap: () => _showAdjustWalletDialog(s),
                            ),
                          ] else ...[
                            const SizedBox(height: 8),
                            WalletPassbookCard(
                              libraryId: ref.read(currentLibraryIdProvider) ?? '',
                              studentId: s.id,
                              currentBalance: 0.0,
                              onAdjustTap: () => _showAdjustWalletDialog(s),
                            ),
                          ],
                          if (s.scheduledPlanName != null && s.scheduledPlanName!.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.amber.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.amber.shade400),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.schedule_rounded, size: 18, color: Colors.amber),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Scheduled Downgrade: ${s.scheduledPlanName}',
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFFB45309)),
                                    ),
                                  ),
                                  const Text('Takes effect on expiry', style: TextStyle(fontSize: 11, color: Color(0xFFB45309))),
                                ],
                              ),
                            ),
                          ],
                          if (s.planStartDate != null && s.planEndDate != null) ...[
                            StreamBuilder<QuerySnapshot>(
                              stream: FirebaseFirestore.instance
                                  .collection('libraries')
                                  .doc(ref.watch(currentLibraryIdProvider))
                                  .collection('students')
                                  .doc(widget.studentId)
                                  .collection('planHistory')
                                  .orderBy('createdAt', descending: true)
                                  .limit(1)
                                  .snapshots(),
                              builder: (context, snapshot) {
                                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                                  return const SizedBox.shrink();
                                }
                                final doc = snapshot.data!.docs.first;
                                final data = doc.data() as Map<String, dynamic>;
                                final isReverted = data['isReverted'] == true;
                                if (isReverted) return const SizedBox.shrink();

                                final createdAt = (data['createdAt'] as Timestamp?)?.toDate();
                                if (createdAt != null && DateTime.now().difference(createdAt).inHours > 48) {
                                  return const SizedBox.shrink();
                                }

                                final targetPlanName = data['targetPlanName'] as String? ?? 'Plan';
                                final actionType = (data['actionType'] as String? ?? 'change').toUpperCase();
                                return Container(
                                  margin: const EdgeInsets.only(top: 10),
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.withValues(alpha: 0.08),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: Colors.blue.withValues(alpha: 0.3)),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.history_rounded, size: 18, color: Colors.blue),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Recent Plan $actionType: $targetPlanName',
                                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF1D4ED8)),
                                            ),
                                            if (createdAt != null)
                                              Text(
                                                'Updated ${DateFormat('dd MMM, hh:mm a').format(createdAt)}',
                                                style: TextStyle(fontSize: 10, color: Colors.blue.shade700),
                                              ),
                                          ],
                                        ),
                                      ),
                                      TextButton.icon(
                                        style: TextButton.styleFrom(
                                          visualDensity: VisualDensity.compact,
                                          foregroundColor: Colors.amber.shade900,
                                          padding: const EdgeInsets.symmetric(horizontal: 8),
                                        ),
                                        icon: const Icon(Icons.undo_rounded, size: 14),
                                        label: const Text('Undo', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                                        onPressed: () => _showUndoPlanChangeDialog(context, doc.id, data, s),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ],
                      )
                    else
                      Row(
                        children: [
                          Icon(Icons.assignment_outlined, size: 40, color: Colors.grey[600]),
                          const SizedBox(width: 16),
                          const Expanded(child: Text('No plan assigned yet')),
                          FilledButton.icon(
                            onPressed: _showAssignPlanSheet,
                            icon: const Icon(Icons.add),
                            label: const Text('Assign Plan'),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            );
  }

  Widget _buildPaymentHistoryCard(BuildContext context, StudentModel s) {
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    return Card(
      child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Outstanding Due Balance Alert
                    if ((s.pendingDueBalance ?? 0) > 0) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.amber.shade50,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.amber.shade400),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.warning_amber_rounded, color: Colors.amber.shade900),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Pending Due Balance: ₹${(s.pendingDueBalance ?? 0).toStringAsFixed(0)}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.amber.shade900,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    'Student has an outstanding installment for their membership.',
                                    style: TextStyle(fontSize: 12, color: Colors.amber.shade900),
                                  ),
                                ],
                              ),
                            ),
                            FilledButton.tonal(
                              style: FilledButton.styleFrom(
                                backgroundColor: Colors.amber.shade200,
                                foregroundColor: Colors.amber.shade900,
                              ),
                              onPressed: () {
                                _openRecordPaymentFlow(
                                  context,
                                  s,
                                  overridePlanPrice: s.pendingDueBalance ?? 0.0,
                                  overrideDue: s.pendingDueBalance ?? 0.0,
                                );
                              },
                              child: const Text('Clear Due'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(7),
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.6),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(Icons.account_balance_wallet_rounded, color: Theme.of(context).colorScheme.primary, size: 20),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              'Payment & Dues History',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ],
                        ),
                        PopupMenuButton<String>(
                          icon: const Icon(Icons.more_vert_rounded),
                          tooltip: 'Payment History Options',
                          onSelected: (val) {
                            if (val == 'record') {
                              _openRecordPaymentFlow(context, s);
                            } else if (val == 'clear_due') {
                              _openRecordPaymentFlow(
                                context,
                                s,
                                overridePlanPrice: s.pendingDueBalance ?? 0.0,
                                overrideDue: s.pendingDueBalance ?? 0.0,
                              );
                            } else if (val == 'adjust_due') {
                              _showAdjustDueDialog(s);
                            } else if (val == 'send_ledger') {
                              _sendWhatsAppPaymentLedger(s, libraryId);
                            } else if (val == 'sync_receipts') {
                              _syncOrphanedReceipts(s, libraryId);
                            } else if (val == 'refresh') {
                              _loadStudent();
                            }
                          },
                          itemBuilder: (ctx) => [
                            const PopupMenuItem(
                              value: 'record',
                              child: Row(
                                children: [
                                  Icon(Icons.add_circle_outline_rounded, size: 18),
                                  SizedBox(width: 8),
                                  Text('Record Payment & Issue Receipt'),
                                ],
                              ),
                            ),
                            if ((s.pendingDueBalance ?? 0) > 0)
                              const PopupMenuItem(
                                value: 'clear_due',
                                child: Row(
                                  children: [
                                    Icon(Icons.check_circle_outline_rounded, color: Colors.green, size: 18),
                                    SizedBox(width: 8),
                                    Text('Clear Outstanding Due Balance'),
                                  ],
                                ),
                              ),
                            const PopupMenuItem(
                              value: 'adjust_due',
                              child: Row(
                                children: [
                                  Icon(Icons.edit_note_rounded, color: Color(0xFFD97706), size: 18),
                                  SizedBox(width: 8),
                                  Text('Adjust / Set Pending Due Balance'),
                                ],
                              ),
                            ),
                            const PopupMenuItem(
                              value: 'send_ledger',
                              child: Row(
                                children: [
                                  Icon(Icons.chat_rounded, color: Color(0xFF25D366), size: 18),
                                  SizedBox(width: 8),
                                  Text('Send WhatsApp Ledger Statement'),
                                ],
                              ),
                            ),
                            const PopupMenuItem(
                              value: 'sync_receipts',
                              child: Row(
                                children: [
                                  Icon(Icons.cleaning_services_rounded, color: Color(0xFF0284C7), size: 18),
                                  SizedBox(width: 8),
                                  Text('Sync & Clean Unlinked Receipts'),
                                ],
                              ),
                            ),
                            const PopupMenuItem(
                              value: 'refresh',
                              child: Row(
                                children: [
                                  Icon(Icons.refresh_rounded, size: 18),
                                  SizedBox(width: 8),
                                  Text('Refresh Payment Records'),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: () {
                          _openRecordPaymentFlow(context, s);
                        },
                        icon: const Icon(Icons.add_circle_outline_rounded, size: 19),
                        label: const Text(
                          'Record Payment & Issue Receipt',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    StreamBuilder<QuerySnapshot>(
                      stream: FirebaseFirestore.instance
                          .collection('libraries')
                          .doc(libraryId)
                          .collection('payments')
                          .where('studentId', isEqualTo: widget.studentId)
                          .snapshots(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(child: CircularProgressIndicator());
                        }
                        if (snapshot.hasError) {
                          return Text(AppErrorFormatter.toUserFriendly(snapshot.error));
                        }
                        final docs = snapshot.data?.docs ?? [];
                        if (docs.isEmpty) {
                          return const Text('No payments recorded.');
                        }
                        return ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: docs.length,
                          separatorBuilder: (context, index) => const Divider(),
                          itemBuilder: (context, index) {
                            final data = docs[index].data() as Map<String, dynamic>;
                            final payment = PaymentModel.fromJson({...data, 'id': docs[index].id});
                            final isVoided = payment.status == PaymentStatus.voided || payment.status == PaymentStatus.cancelled;
                            final isRefunded = payment.status == PaymentStatus.refunded;
                            final isInactive = isVoided || isRefunded;
                            final isPartial = payment.status == PaymentStatus.partial;
                            final isPending = payment.status == PaymentStatus.pending || payment.status == PaymentStatus.overdue;

                            Color badgeBg;
                            Color badgeBorder;
                            Color badgeTextColor;
                            IconData badgeIcon;
                            String badgeText;

                            if (isVoided) {
                              badgeBg = Colors.red.shade50;
                              badgeBorder = Colors.red.shade300;
                              badgeTextColor = Colors.red.shade900;
                              badgeIcon = Icons.block_rounded;
                              badgeText = 'VOIDED';
                            } else if (isRefunded) {
                              badgeBg = Colors.orange.shade50;
                              badgeBorder = Colors.orange.shade300;
                              badgeTextColor = Colors.orange.shade900;
                              badgeIcon = Icons.replay_rounded;
                              badgeText = 'REFUNDED';
                            } else if (isPartial) {
                              badgeBg = Colors.amber.shade50;
                              badgeBorder = Colors.amber.shade300;
                              badgeTextColor = Colors.amber.shade900;
                              badgeIcon = Icons.timelapse_rounded;
                              badgeText = 'PARTIAL';
                            } else if (isPending) {
                              badgeBg = Colors.orange.shade50;
                              badgeBorder = Colors.orange.shade300;
                              badgeTextColor = Colors.orange.shade900;
                              badgeIcon = Icons.hourglass_top_rounded;
                              badgeText = 'PENDING';
                            } else {
                              badgeBg = Colors.green.shade50;
                              badgeBorder = Colors.green.shade300;
                              badgeTextColor = Colors.green.shade900;
                              badgeIcon = Icons.check_circle_rounded;
                              badgeText = 'PAID';
                            }

                            return Opacity(
                              opacity: isInactive ? 0.72 : 1.0,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(8),
                                onTap: () => _showPaymentActionSheet(context, payment, s, libraryId),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: isVoided
                                              ? Colors.red.shade50
                                              : (isRefunded
                                                  ? Colors.orange.shade50
                                                  : Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.5)),
                                          border: Border.all(
                                            color: isVoided
                                                ? Colors.red.shade200
                                                : (isRefunded ? Colors.orange.shade200 : Colors.transparent),
                                          ),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Icon(
                                          isVoided
                                              ? Icons.block_rounded
                                              : (isRefunded ? Icons.money_off_rounded : Icons.receipt_long_rounded),
                                          color: isVoided
                                              ? Colors.red.shade700
                                              : (isRefunded ? Colors.orange.shade700 : Theme.of(context).colorScheme.primary),
                                          size: 20,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '₹${payment.amount.toStringAsFixed(0)} • ${payment.method == "desk_cash" ? "Pay at Desk (Cash)" : (payment.method == "bank" ? "Bank Transfer" : payment.method)}',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 15,
                                                decoration: isInactive ? TextDecoration.lineThrough : null,
                                                decorationColor: isVoided
                                                    ? Colors.red.shade700
                                                    : (isRefunded ? Colors.orange.shade700 : null),
                                                decorationThickness: 2,
                                                color: isInactive ? Colors.grey.shade600 : null,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              DateFormat.yMMMd().format(payment.date) +
                                                  (payment.installmentNumber != null
                                                      ? ' • Inst #${payment.installmentNumber}'
                                                      : '') +
                                                  (payment.remainingDue != null && payment.remainingDue! > 0
                                                      ? ' (Due: ₹${payment.remainingDue!.toStringAsFixed(0)})'
                                                      : ''),
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey.shade600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                        decoration: BoxDecoration(
                                          color: badgeBg,
                                          borderRadius: BorderRadius.circular(6),
                                          border: Border.all(color: badgeBorder),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(badgeIcon, size: 10, color: badgeTextColor),
                                            const SizedBox(width: 4),
                                            Text(
                                              badgeText,
                                              style: TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                                color: badgeTextColor,
                                                letterSpacing: 0.4,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      const Icon(Icons.chevron_right, size: 18, color: Colors.grey),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
  }

  Widget _buildActivityAndPinCard(BuildContext context, StudentModel s) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Security & Device Lock Pass Card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.security_rounded, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(width: 8),
                    Text('Security & Pass Access', style: Theme.of(context).textTheme.titleLarge),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: isDark ? const Color(0xFF334155) : const Color(0xFFCBD5E1)),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        s.pinResetByAdmin ? Icons.lock_open_rounded : Icons.lock_outline_rounded,
                        color: s.pinResetByAdmin ? Colors.amber.shade700 : Colors.green,
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s.pinResetByAdmin
                                  ? '4-Digit Security PIN: Reset by Admin'
                                  : '4-Digit Security PIN: Active & Guarded',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              s.pinResetByAdmin
                                  ? 'Student device pass was cleared. Student can enter app and set a new PIN.'
                                  : 'Protected by client hardware biometric & salted PIN hash.',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: isDark ? Colors.white60 : Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFEA580C),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    icon: const Icon(Icons.lock_reset_rounded, size: 18),
                    label: const Text(
                      'Reset Security PIN & Clear Lockout',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    onPressed: () => _showResetPinDialog(context, s),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Membership History Card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.history_edu_rounded, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(width: 8),
                    Text('Membership Timeline', style: Theme.of(context).textTheme.titleLarge),
                  ],
                ),
                const SizedBox(height: 12),
                _buildDetailRow(context, 'Admission Date', DateFormat('dd MMM yyyy').format(s.effectiveAdmissionDate), Icons.event_available_rounded),
                if (s.createdAt != null)
                  _buildDetailRow(context, 'Record Registered', DateFormat('dd MMM yyyy, hh:mm a').format(s.createdAt!), Icons.app_registration_rounded),
                if (s.membershipNumber != null && s.membershipNumber!.isNotEmpty)
                  _buildDetailRow(context, 'Sequential Membership ID', s.membershipNumber!, Icons.badge_outlined),
                if (s.blockedReason != null && s.blockedReason!.isNotEmpty)
                  _buildDetailRow(context, 'Block Reason', s.blockedReason!, Icons.warning_amber_rounded),
                if (s.isCurrentlyFrozen)
                  _buildDetailRow(
                    context,
                    'Study Leave (Frozen)',
                    'Pass paused until ${s.freezeEndDate != null ? DateFormat('dd MMM yyyy').format(s.freezeEndDate!) : "further notice"}',
                    Icons.ac_unit_rounded,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }



  Widget _buildGovIdRow(BuildContext context, String type, String number) {
    String masked;
    final cleanDigits = number.replaceAll(RegExp(r'\D'), '');
    if (cleanDigits.length >= 4) {
      final last4 = cleanDigits.substring(cleanDigits.length - 4);
      masked = type.contains('AADHAAR') ? '•••• •••• $last4' : '••••••$last4';
    } else if (number.length > 4 && !number.contains('=')) {
      final last4 = number.substring(number.length - 4);
      masked = '•••• $last4';
    } else {
      masked = '•••• •••• ••••';
    }

    final displayVal = _isGovIdVisible ? number : masked;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.badge_outlined, size: 16, color: Colors.grey.shade600),
          const SizedBox(width: 8),
          SizedBox(
            width: 130,
            child: Text(
              type,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              displayVal,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
                letterSpacing: _isGovIdVisible ? 0.5 : 1.5,
              ),
            ),
          ),
          IconButton(
            icon: Icon(
              _isGovIdVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined,
              size: 18,
              color: Colors.grey.shade700,
            ),
            tooltip: _isGovIdVisible ? 'Hide ID' : 'Show ID',
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            onPressed: () => setState(() => _isGovIdVisible = !_isGovIdVisible),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.copy_rounded, size: 16, color: Colors.grey),
            tooltip: 'Copy ID',
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: number));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$type copied to clipboard!'),
                  behavior: SnackBarBehavior.floating,
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildGovIdDocCard(BuildContext context, StudentModel s) {
    final front = s.govIdImageUrl;
    final back = s.govIdBackImageUrl ?? "";
    final hasDoc = front.isNotEmpty || back.isNotEmpty;
    final effectiveLibId = ref.read(currentLibraryIdProvider) ?? CurrentLibraryNotifier.defaultLibraryId;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.blue.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.blue.withValues(alpha: 0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.document_scanner_rounded, size: 16, color: Colors.blue),
                const SizedBox(width: 6),
                Expanded(
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        hasDoc ? '${s.govIdType.displayName} Attached' : 'Government ID Document',
                        style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold),
                      ),
                      if (hasDoc)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: s.kycVerified
                                ? Colors.green.withValues(alpha: 0.14)
                                : Colors.amber.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: s.kycVerified
                                  ? Colors.green.withValues(alpha: 0.5)
                                  : Colors.amber.withValues(alpha: 0.5),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                s.kycVerified ? Icons.verified_rounded : Icons.schedule_rounded,
                                size: 11,
                                color: s.kycVerified ? Colors.green.shade700 : Colors.amber.shade800,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                s.kycVerified ? 'KYC Verified' : 'Pending Review',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: s.kycVerified ? Colors.green.shade800 : Colors.amber.shade900,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                TextButton.icon(
                  onPressed: () {
                    AdminDocumentStudioDialog.show(
                      context,
                      documentTitle: '${s.name} - ${s.govIdType.displayName}',
                      imageUrl: front.isNotEmpty ? front : (back.isNotEmpty ? back : ""),
                      backImageUrl: back.isNotEmpty ? back : null,
                      initialGovIdType: s.govIdType.name,
                      initialGovIdNumber: EncryptionService.safeDecryptGovId(s.govIdNumber, effectiveLibId),
                      libraryId: effectiveLibId,
                      studentId: s.id,
                      initialFilterMode: s.govIdFilterMode,
                      initialShowWatermark: s.govIdShowWatermark,
                      initialQuarterTurns: s.govIdRotation,
                      initialKycVerified: s.kycVerified,
                      onDocumentUpdated: _loadStudent,
                    );
                  },
                  icon: Icon(hasDoc ? Icons.auto_fix_high_rounded : Icons.add_photo_alternate_rounded, size: 14),
                  label: Text(hasDoc ? 'Studio' : 'Attach ID', style: const TextStyle(fontSize: 11.5)),
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  ),
                ),
              ],
            ),
            if (hasDoc) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  if (front.isNotEmpty)
                    InkWell(
                      onTap: () {
                        AdminDocumentStudioDialog.show(
                          context,
                          documentTitle: '${s.name} - Front ID',
                          imageUrl: front,
                          backImageUrl: back.isNotEmpty ? back : null,
                          initialGovIdType: s.govIdType.name,
                          initialGovIdNumber: EncryptionService.safeDecryptGovId(s.govIdNumber, effectiveLibId),
                          libraryId: effectiveLibId,
                          studentId: s.id,
                          initialFilterMode: s.govIdFilterMode,
                          initialShowWatermark: s.govIdShowWatermark,
                          initialQuarterTurns: s.govIdRotation,
                          initialKycVerified: s.kycVerified,
                          onDocumentUpdated: _loadStudent,
                        );
                      },
                      borderRadius: BorderRadius.circular(6),
                      child: Container(
                        width: 70,
                        height: 48,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: StyledDocumentImage(
                            imageUrl: front,
                            fit: BoxFit.cover,
                            filterMode: s.govIdFilterMode,
                            quarterTurns: s.govIdRotation,
                            showWatermark: s.govIdShowWatermark ?? false,
                          ),
                        ),
                      ),
                    ),
                  if (front.isNotEmpty && back.isNotEmpty) const SizedBox(width: 8),
                  if (back.isNotEmpty)
                    InkWell(
                      onTap: () {
                        AdminDocumentStudioDialog.show(
                          context,
                          documentTitle: '${s.name} - ${s.govIdType.displayName}',
                          imageUrl: front.isNotEmpty ? front : back,
                          backImageUrl: back,
                          initialShowBackSide: front.isNotEmpty,
                          initialGovIdType: s.govIdType.name,
                          initialGovIdNumber: EncryptionService.safeDecryptGovId(s.govIdNumber, effectiveLibId),
                          libraryId: effectiveLibId,
                          studentId: s.id,
                          initialFilterMode: s.govIdFilterMode,
                          initialShowWatermark: s.govIdShowWatermark,
                          initialQuarterTurns: s.govIdRotation,
                          initialKycVerified: s.kycVerified,
                          onDocumentUpdated: _loadStudent,
                        );
                      },
                      borderRadius: BorderRadius.circular(6),
                      child: Container(
                        width: 70,
                        height: 48,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: StyledDocumentImage(
                            imageUrl: back,
                            fit: BoxFit.cover,
                            filterMode: s.govIdFilterMode,
                            quarterTurns: s.govIdRotation,
                            showWatermark: s.govIdShowWatermark ?? false,
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Tap thumbnail to view, rotate, filter, crop or replace document.',
                      style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
                    ),
                  ),
                ],
              ),
              if (front.isNotEmpty && back.isNotEmpty && front == back) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.amber.withValues(alpha: 0.55)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.content_copy_rounded, size: 15, color: Colors.amber),
                      const SizedBox(width: 6),
                      const Expanded(
                        child: Text(
                          'Duplicate Back copy detected (identical to Front).',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                        ),
                      ),
                      TextButton(
                        style: TextButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        ),
                        onPressed: () async {
                          final messenger = ScaffoldMessenger.of(context);
                          try {
                            await FirebaseFirestore.instance
                                .collection('libraries')
                                .doc(effectiveLibId)
                                .collection('students')
                                .doc(s.id)
                                .update({
                              'govIdBackImageUrl': FieldValue.delete(),
                              'govIdBackDataUrl': FieldValue.delete(),
                              'govIdBackFileName': FieldValue.delete(),
                              'updatedAt': FieldValue.serverTimestamp(),
                            });
                            _loadStudent();
                            if (context.mounted) {
                              messenger.showSnackBar(
                                SnackBar(
                                  content: const Text('Duplicate Back ID copy removed.'),
                                  backgroundColor: Colors.green.shade700,
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            }
                          } catch (e) {
                            if (context.mounted) {
                              AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'document');
                            }
                          }
                        },
                        child: const Text('Remove Duplicate', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }

  static bool _isInternalKey(String key) {
    final k = key.trim().toLowerCase();
    return k.startsWith('_') ||
        const {
          'note',
          'notes',
          'originalrequestid',
          'requestid',
          'admissionrequestid',
          'shift',
          'shiftname',
          'studentuserid',
          'userid',
          'libraryid',
          'deletedat',
          'adminnotes',
          'isrefund',
          'planname',
          'planid',
          'customplanname',
          'systemaudit',
          'fcmtoken',
          'fcmtokens',
          'deviceinfo',
          'status',
          'type',
        }.contains(k);
  }

  static String _formatFieldKey(String key) {
    if (key.isEmpty) return key;
    final spaced = key
        .replaceAllMapped(RegExp(r'([a-z])([A-Z])'), (m) => '${m[1]} ${m[2]}')
        .replaceAll('_', ' ')
        .replaceAll('-', ' ')
        .trim();
    if (spaced.isEmpty) return key;
    return spaced
        .split(' ')
        .where((w) => w.isNotEmpty)
        .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }

  String _sanitizeDisplayNote(String? rawNote, StudentModel s) {
    if (rawNote == null || rawNote.trim().isEmpty) return '';
    var note = rawNote;
    // Strip raw technical Firestore IDs in parentheses (e.g. (Gjq8iLM9sZ7W1y2OlZ2S))
    note = note.replaceAll(RegExp(r'\s*\([A-Za-z0-9_-]{15,}\)'), '');

    // If student has paid up or is active, strip legacy "Pending Fee Payment" / "Pay at Reception"
    if (s.membershipStatus == MembershipStatus.active || (s.pendingDueBalance ?? 0) <= 0) {
      note = note
          .replaceAll(RegExp(r'\s*—\s*Pending Fee Payment', caseSensitive: false), '')
          .replaceAll(RegExp(r'\s*Pending Fee Payment', caseSensitive: false), '')
          .replaceAll(RegExp(r'\s*—\s*Pay at Reception', caseSensitive: false), '')
          .replaceAll(RegExp(r'\s*Pay at Reception', caseSensitive: false), '');
    }

    note = note.replaceAll(RegExp(r'^[\s—•-]+|[\s—•-]+$'), '').trim();
    if (note.isEmpty) {
      return (rawNote.contains('Approved via App') || rawNote.contains('Approved via Student App'))
          ? 'Approved via Student App'
          : '';
    }
    return note;
  }

  Widget _buildDetailRow(
    BuildContext context,
    String label,
    String value,
    IconData icon, {
    Widget? trailingAction,
  }) {
    return StudentDetailInfoRow(
      label: label,
      value: value,
      icon: icon,
      trailingAction: trailingAction,
    );
  }

  Future<void> _showQuickEditNotesDialog(BuildContext context, StudentModel s) async {
    final libraryId = ref.read(currentLibraryIdProvider) ?? CurrentLibraryNotifier.defaultLibraryId;
    if (libraryId.isEmpty) return;

    final cleanInitialNote = _sanitizeDisplayNote(s.notes, s);
    final controller = TextEditingController(text: cleanInitialNote);
    final theme = Theme.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final hadDirtyNotes = s.notes != null && s.notes != cleanInitialNote;

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (dialogCtx, setDialogState) => AlertDialog(
          title: Row(
            children: [
              Icon(Icons.edit_note_rounded, color: theme.colorScheme.primary),
              const SizedBox(width: 8),
              const Text('Student Notes', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add internal administrative remarks or clear previous notes.',
                  style: TextStyle(fontSize: 12.5, color: Colors.grey.shade600),
                ),
                if (hadDirtyNotes) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.green.shade700),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.auto_awesome_rounded, size: 15, color: Colors.green.shade700),
                        const SizedBox(width: 6),
                        Text(
                          'Auto-Cleaned legacy raw ID & outdated pending note',
                          style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: Colors.green.shade700),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                TextField(
                  controller: controller,
                  maxLines: 4,
                  minLines: 2,
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: 'Enter student notes or remarks...',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    contentPadding: const EdgeInsets.all(12),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            if (s.notes != null && s.notes!.isNotEmpty)
              TextButton.icon(
                icon: const Icon(Icons.delete_outline, size: 16, color: Colors.red),
                label: const Text('Clear', style: TextStyle(color: Colors.red)),
                onPressed: () async {
                  Navigator.pop(ctx);
                  try {
                    await FirebaseFirestore.instance
                        .collection('libraries')
                        .doc(libraryId)
                        .collection('students')
                        .doc(s.id)
                        .update({
                      'notes': FieldValue.delete(),
                      'updatedAt': FieldValue.serverTimestamp(),
                    });
                    if (mounted) {
                      messenger.showSnackBar(
                        const SnackBar(content: Text('Note cleared successfully.')),
                      );
                      _loadStudent();
                    }
                  } catch (e) {
                    if (mounted) {
                      AppErrorFormatter.showErrorSnackBar(messenger.context, e, actionContext: 'student');
                    }
                  }
                },
              ),
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                final newNotes = controller.text.trim();
                Navigator.pop(ctx);
                try {
                  await FirebaseFirestore.instance
                      .collection('libraries')
                      .doc(libraryId)
                      .collection('students')
                      .doc(s.id)
                      .update({
                    'notes': newNotes.isEmpty ? FieldValue.delete() : newNotes,
                    'updatedAt': FieldValue.serverTimestamp(),
                  });
                  if (mounted) {
                    messenger.showSnackBar(
                      const SnackBar(content: Text('Notes updated successfully.')),
                    );
                    _loadStudent();
                  }
                } catch (e) {
                  if (mounted) {
                    AppErrorFormatter.showErrorSnackBar(messenger.context, e, actionContext: 'student');
                  }
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _syncOrphanedReceipts(StudentModel s, String libraryId) async {
    if (libraryId.isEmpty) return;
    try {
      final db = FirebaseFirestore.instance;
      final paymentsSnap = await db
          .collection('libraries')
          .doc(libraryId)
          .collection('payments')
          .where('studentId', isEqualTo: s.id)
          .get();

      final activePaymentIds = <String>{};
      final activePaymentSignatures = <String>{};
      for (final pDoc in paymentsSnap.docs) {
        final pData = pDoc.data();
        if (pData['deletedAt'] != null) continue;
        activePaymentIds.add(pDoc.id);
        final amt = ((pData['amount'] as num?)?.toDouble() ?? 0.0).toStringAsFixed(0);
        final rawDate = pData['date'] ?? pData['createdAt'];
        DateTime? dt;
        if (rawDate is Timestamp) {
          dt = rawDate.toDate();
        } else if (rawDate is String) {
          dt = DateTime.tryParse(rawDate);
        }
        final dayKey = dt != null ? '${dt.year}-${dt.month}-${dt.day}' : '';
        activePaymentSignatures.add('$amt|$dayKey');
      }

      final receiptsSnap = await db
          .collection('libraries')
          .doc(libraryId)
          .collection('receipts')
          .where('studentId', isEqualTo: s.id)
          .get();

      final batch = db.batch();
      int cleaned = 0;
      final nowIso = DateTime.now().toIso8601String();

      for (final rDoc in receiptsSnap.docs) {
        final rData = rDoc.data();
        if (rData['deletedAt'] != null) continue;
        final status = (rData['status'] ?? 'active').toString().toLowerCase();
        if (status == 'voided' || status == 'cancelled') continue;

        final linkedPaymentId = (rData['paymentId'] ?? '').toString();
        bool matchesPayment = false;
        if (linkedPaymentId.isNotEmpty) {
          matchesPayment = activePaymentIds.contains(linkedPaymentId);
        } else {
          final amt = ((rData['amount'] as num?)?.toDouble() ?? 0.0).toStringAsFixed(0);
          final rawDate = rData['createdAt'];
          DateTime? dt;
          if (rawDate is Timestamp) {
            dt = rawDate.toDate();
          } else if (rawDate is String) {
            dt = DateTime.tryParse(rawDate);
          }
          final dayKey = dt != null ? '${dt.year}-${dt.month}-${dt.day}' : '';
          matchesPayment = activePaymentSignatures.contains('$amt|$dayKey');
        }

        if (!matchesPayment) {
          batch.update(rDoc.reference, {
            'status': 'voided',
            'deletedAt': nowIso,
            'updatedAt': FieldValue.serverTimestamp(),
          });
          cleaned++;
        }
      }

      if (cleaned > 0) {
        await batch.commit();
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              cleaned > 0
                  ? 'Cleaned $cleaned unlinked receipt(s) — Student portal synced! ✅'
                  : 'All receipts already match active payment records.',
            ),
            backgroundColor: cleaned > 0 ? const Color(0xFF059669) : const Color(0xFF0284C7),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'receipt');
      }
    }
  }

  Future<void> _sendWhatsAppPaymentLedger(StudentModel s, String libraryId) async {
    final phone = s.phone.replaceAll(RegExp(r'\D'), '');
    if (phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No phone number recorded for student.')),
      );
      return;
    }

    try {
      final paymentsSnap = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('payments')
          .where('studentId', isEqualTo: widget.studentId)
          .get();

      double totalPaid = 0.0;
      final historyLines = <String>[];
      for (final doc in paymentsSnap.docs) {
        final data = doc.data();
        if (data['status'] == 'refunded') continue;
        final amt = (data['amount'] as num?)?.toDouble() ?? 0.0;
        totalPaid += amt;
        final date = (data['date'] as Timestamp?)?.toDate() ?? DateTime.now();
        final method = data['method'] ?? 'Paid';
        historyLines.add('• ₹${amt.toStringAsFixed(0)} on ${DateFormat('dd MMM yyyy').format(date)} ($method)');
      }

      final lib = ref.read(currentLibraryProvider).value;
      final libName = lib?.name.isNotEmpty == true ? lib!.name : 'Study Centre';

      final buf = StringBuffer()
        ..writeln('📜 *Payment & Dues Statement — $libName*')
        ..writeln()
        ..writeln('Dear *${s.name}*,')
        ..writeln('Here is your verified fee statement summary:')
        ..writeln()
        ..writeln('━━━━━━━━━━━━━━━━━━━━━')
        ..writeln('💰 *ACCOUNT SUMMARY*')
        ..writeln('━━━━━━━━━━━━━━━━━━━━━')
        ..writeln('💳 *Total Paid to Date:* ₹${totalPaid.toStringAsFixed(0)}')
        ..writeln('⚠️ *Pending Due Balance:* ₹${(s.pendingDueBalance ?? 0.0).toStringAsFixed(0)}')
        ..writeln('━━━━━━━━━━━━━━━━━━━━━\n')
        ..writeln('🧾 *Recent Transactions:*');

      for (final line in historyLines) {
        buf.writeln(line);
      }

      buf.writeln('\nOfficial receipts are generated for all recorded installments. Thank you! 🙏');

      if (mounted) {
        await WhatsAppService().sendMessage(
          phone,
          buf.toString(),
          context: context,
          recipientName: s.name,
          title: 'Student Payment Ledger',
        );
      }
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'receipt');
      }
    }
  }

  Future<void> _showPaymentActionSheet(
    BuildContext context,
    PaymentModel payment,
    StudentModel s,
    String libraryId,
  ) async {
    final theme = Theme.of(context);
    // Compute a human-readable receipt number for display
    final displayReceiptNum = payment.receiptNumber ??
        (payment.receiptId != null && payment.receiptId!.startsWith('REC-')
            ? payment.receiptId
            : null);

    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(ctx).size.height * 0.85,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Payment Details',
                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '₹${payment.amount.toStringAsFixed(0)} • ${payment.method == "desk_cash" ? "Pay at Desk (Cash)" : (payment.method == "bank" ? "Bank Transfer" : payment.method)} • ${DateFormat.yMMMd().format(payment.date)}',
                            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.outline),
                          ),
                          if (displayReceiptNum != null)
                            Text(
                              'Receipt: $displayReceiptNum',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: (payment.status == PaymentStatus.voided || payment.status == PaymentStatus.cancelled)
                            ? Colors.red.shade50
                            : (payment.status == PaymentStatus.refunded
                                ? Colors.orange.shade50
                                : (payment.status == PaymentStatus.paid ? Colors.green.shade50 : Colors.amber.shade50)),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: (payment.status == PaymentStatus.voided || payment.status == PaymentStatus.cancelled)
                              ? Colors.red.shade300
                              : (payment.status == PaymentStatus.refunded
                                  ? Colors.orange.shade300
                                  : (payment.status == PaymentStatus.paid ? Colors.green.shade300 : Colors.amber.shade300)),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            (payment.status == PaymentStatus.voided || payment.status == PaymentStatus.cancelled)
                                ? Icons.block_rounded
                                : (payment.status == PaymentStatus.refunded
                                    ? Icons.replay_rounded
                                    : (payment.status == PaymentStatus.paid ? Icons.check_circle_rounded : Icons.timelapse_rounded)),
                            size: 11,
                            color: (payment.status == PaymentStatus.voided || payment.status == PaymentStatus.cancelled)
                                ? Colors.red.shade900
                                : (payment.status == PaymentStatus.refunded
                                    ? Colors.orange.shade900
                                    : (payment.status == PaymentStatus.paid ? Colors.green.shade900 : Colors.amber.shade900)),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            payment.status.name.toUpperCase(),
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: (payment.status == PaymentStatus.voided || payment.status == PaymentStatus.cancelled)
                                  ? Colors.red.shade900
                                  : (payment.status == PaymentStatus.refunded
                                      ? Colors.orange.shade900
                                      : (payment.status == PaymentStatus.paid ? Colors.green.shade900 : Colors.amber.shade900)),
                              letterSpacing: 0.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (payment.remainingDue != null && payment.remainingDue! > 0) ...[
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    'Remaining Due: ₹${payment.remainingDue!.toStringAsFixed(0)}${payment.installmentNumber != null ? " • Installment #${payment.installmentNumber}" : ""}',
                    style: TextStyle(fontSize: 12, color: Colors.amber.shade900, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
              const Divider(height: 24),
              Flexible(
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(
                    top: 4,
                    bottom: 16 + MediaQuery.of(ctx).padding.bottom,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [

              // 0. Adjust Student Due Balance
              ListTile(
                leading: const Icon(Icons.account_balance_wallet_rounded, color: Color(0xFFD97706)),
                title: const Text('Adjust Student Due Balance'),
                subtitle: const Text('Directly update or correct pending fee dues on student profile'),
                onTap: () {
                  Navigator.pop(ctx);
                  _showAdjustDueDialog(s);
                },
              ),

              // 1. Edit / Modify Payment Details
              ListTile(
                leading: Icon(Icons.edit_note_rounded, color: theme.colorScheme.primary),
                title: const Text('Edit / Modify Payment Details'),
                subtitle: const Text('Correct amount, payment date, method, or notes'),
                onTap: () async {
                  Navigator.pop(ctx);
                  if (!context.mounted) return;
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EditPaymentScreen(
                        payment: payment,
                        student: s,
                        libraryId: libraryId,
                        receiptNumber: displayReceiptNum,
                      ),
                    ),
                  );
                },
              ),

              // 1. View / Print PDF Receipt
              ListTile(
                leading: const Icon(Icons.picture_as_pdf_rounded, color: Colors.red),
                title: const Text('View & Print Official PDF Receipt'),
                subtitle: const Text('Render high-resolution GST compliant receipt'),
                onTap: () async {
                  Navigator.pop(ctx);
                  String? receiptId = payment.receiptId;
                  if (receiptId == null || receiptId.isEmpty) {
                    final rSnap = await FirebaseFirestore.instance
                        .collection('libraries')
                        .doc(libraryId)
                        .collection('receipts')
                        .where('studentId', isEqualTo: payment.studentId)
                        .limit(5)
                        .get();
                    if (rSnap.docs.isNotEmpty) {
                      receiptId = rSnap.docs.first.id;
                    }
                  }
                  if (context.mounted) {
                    if (receiptId != null && receiptId.isNotEmpty) {
                      Navigator.of(context, rootNavigator: true).push(
                        MaterialPageRoute(
                          builder: (_) => ReceiptPreviewScreen(receiptId: receiptId!),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Receipt record not found for this payment')),
                      );
                    }
                  }
                },
              ),

              // 2. Resend via WhatsApp
              ListTile(
                leading: const Icon(Icons.chat_bubble_outline_rounded, color: Colors.green),
                title: const Text('Resend Receipt via WhatsApp'),
                subtitle: const Text('1-tap WhatsApp wa.me prefilled message'),
                onTap: () async {
                  Navigator.pop(ctx);
                  final phone = s.phone.trim();
                  if (phone.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Student has no phone number recorded')),
                    );
                    return;
                  }
                  final libDoc = await FirebaseFirestore.instance.collection('libraries').doc(libraryId).get();
                  final libName = libDoc.data()?['name'] as String? ?? 'Study Centre';
                  final rNum = payment.receiptNumber ?? (payment.receiptId != null && payment.receiptId!.startsWith('REC-') ? payment.receiptId! : '#${payment.id.substring(0, payment.id.length >= 6 ? 6 : payment.id.length).toUpperCase()}');
                  final libModel = ref.read(currentLibraryProvider).value;
                  final seat = (s.seatId != null && s.seatId!.isNotEmpty)
                      ? SeatHelper.formatSeatLabel(seatId: s.seatId)
                      : 'फ्लेक्सिबल (General Shift)';
                  final rUrl = (payment.receiptId != null && payment.receiptId!.isNotEmpty)
                      ? TenantConfig.buildReceiptVerifyUrl(
                          receiptId: payment.receiptId!,
                          receiptNumber: rNum,
                          libraryId: libraryId,
                          amount: payment.amount,
                          dateStr: DateFormat('dd MMM yyyy').format(payment.date),
                        )
                      : '';
                  final fromStr = s.planStartDate != null ? DateFormat('dd MMM yyyy').format(s.planStartDate!) : null;
                  final toStr = s.planEndDate != null ? DateFormat('dd MMM yyyy').format(s.planEndDate!) : null;
                  final allPlans = ref.read(plansStreamProvider).value ?? const [];
                  final matchedPlan = (s.planId != null && s.planId!.isNotEmpty)
                      ? allPlans.where((p) => p.id == s.planId).firstOrNull
                      : null;
                  final resolvedPlanName = (s.customPlanName?.trim().isNotEmpty == true)
                      ? s.customPlanName!.trim()
                      : (matchedPlan?.name.trim().isNotEmpty == true
                          ? matchedPlan!.name.trim()
                          : 'Study Membership');
                  if (context.mounted) {
                    await WhatsAppService().sendPaymentConfirmation(
                      phone,
                      s.name,
                      libName,
                      payment.amount,
                      rNum,
                      seatLabel: seat,
                      validFromDate: fromStr,
                      expiryDate: toStr,
                      paymentMethod: payment.method,
                      planName: resolvedPlanName,
                      remainingDue: payment.remainingDue,
                      receiptUrl: rUrl,
                      adminTemplate: libModel?.effectiveReceiptTemplate,
                      libraryHelpline: libModel?.phone,
                      context: context,
                    );
                  }
                },
              ),

              // 3. Resend via Direct SMS
              ListTile(
                leading: const Icon(Icons.sms_rounded, color: Colors.blue),
                title: const Text('Resend Receipt via Direct SMS'),
                subtitle: const Text('Native SIM dispatch (100% Free)'),
                onTap: () async {
                  Navigator.pop(ctx);
                  final phone = s.phone.trim();
                  if (phone.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Student has no phone number recorded')),
                    );
                    return;
                  }
                  final libDoc = await FirebaseFirestore.instance.collection('libraries').doc(libraryId).get();
                  final libName = libDoc.data()?['name'] as String? ?? 'Study Centre';
                  final rNum = payment.receiptNumber ?? (payment.receiptId != null && payment.receiptId!.startsWith('REC-') ? payment.receiptId! : '#${payment.id.substring(0, payment.id.length >= 6 ? 6 : payment.id.length).toUpperCase()}');
                  final ok = await ref.read(smsServiceProvider).sendPaymentReceiptSms(
                    phone: phone,
                    studentName: s.name,
                    libraryName: libName,
                    amount: payment.amount,
                    receiptNumber: rNum,
                    remainingDue: payment.remainingDue,
                  );
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(ok ? 'SMS Receipt Dispatched! 📩' : 'SMS could not be sent directly.'),
                        backgroundColor: ok ? Colors.green : Colors.red,
                      ),
                    );
                  }
                },
              ),

              // 4. Resend via Telegram
              ListTile(
                leading: const Icon(Icons.send_rounded, color: Colors.lightBlue),
                title: const Text('Resend Receipt via Telegram'),
                subtitle: const Text('Send to staff group or student handle'),
                onTap: () async {
                  Navigator.pop(ctx);
                  final msgHub = ref.read(messagingHubServiceProvider);
                  final config = await msgHub.getConfig(libraryId);
                  if (!config.telegramEnabled || config.telegramBotToken.isEmpty) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Telegram is not configured in Settings > Messaging')),
                      );
                    }
                    return;
                  }
                  final libDoc = await FirebaseFirestore.instance.collection('libraries').doc(libraryId).get();
                  final libName = libDoc.data()?['name'] as String? ?? 'Study Centre';
                  final rNum = payment.receiptNumber ?? (payment.receiptId != null && payment.receiptId!.startsWith('REC-') ? payment.receiptId! : '#${payment.id.substring(0, payment.id.length >= 6 ? 6 : payment.id.length).toUpperCase()}');
                  final ok = await ref.read(telegramServiceProvider).sendPaymentAlert(
                    botToken: config.telegramBotToken,
                    chatId: config.telegramChatId,
                    studentName: s.name,
                    libraryName: libName,
                    amount: payment.amount,
                    receiptNumber: rNum,
                    paymentMethod: payment.method,
                    remainingDue: payment.remainingDue,
                  );
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(ok ? 'Telegram Receipt Dispatched! 🚀' : 'Failed to send via Telegram.'),
                        backgroundColor: ok ? Colors.green : Colors.red,
                      ),
                    );
                  }
                },
              ),

              // 5. Void Status or Void Action
              if (payment.status == PaymentStatus.voided ||
                  payment.status == PaymentStatus.cancelled ||
                  payment.status == PaymentStatus.refunded) ...[
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.red.shade200),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.block_rounded, color: Colors.red.shade700, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'This transaction is already ${payment.status.name.toUpperCase()}. It is excluded from library revenue.',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.red.shade900,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ] else ...[
                ListTile(
                  leading: const Icon(Icons.cancel_outlined, color: Colors.redAccent),
                  title: const Text('Void / Cancel Payment', style: TextStyle(color: Colors.redAccent)),
                  subtitle: const Text('Marks payment voided and restores student due balance'),
                  onTap: () async {
                    Navigator.pop(ctx);
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (c) => AlertDialog(
                        title: const Text('Void Payment?'),
                        content: Text('Are you sure you want to void this ₹${payment.amount.toStringAsFixed(0)} payment? This will mark the record as VOIDED and restore the pending balance.'),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
                          FilledButton(
                            style: FilledButton.styleFrom(backgroundColor: Colors.red),
                            onPressed: () => Navigator.pop(c, true),
                            child: const Text('Void Payment'),
                          ),
                        ],
                      ),
                    );
                    if (confirm == true) {
                      await FirebaseFirestore.instance
                          .collection('libraries')
                          .doc(libraryId)
                          .collection('payments')
                          .doc(payment.id)
                          .update({'status': PaymentStatus.voided.name, 'updatedAt': FieldValue.serverTimestamp()});

                      // Sync: also void any linked receipts for this payment (by paymentId or payment.receiptId)
                      final receiptsCol = FirebaseFirestore.instance
                          .collection('libraries')
                          .doc(libraryId)
                          .collection('receipts');
                      final linkedReceipts = await receiptsCol.where('paymentId', isEqualTo: payment.id).get();
                      final voidedIds = <String>{};
                      for (final rDoc in linkedReceipts.docs) {
                        voidedIds.add(rDoc.id);
                        await rDoc.reference.update({
                          'status': 'voided',
                          'voidReason': 'Payment voided by admin',
                          'updatedAt': FieldValue.serverTimestamp(),
                        });
                      }
                      if (payment.receiptId != null &&
                          payment.receiptId!.isNotEmpty &&
                          !voidedIds.contains(payment.receiptId)) {
                        final rSnap = await receiptsCol.doc(payment.receiptId!).get();
                        if (rSnap.exists) {
                          await rSnap.reference.update({
                            'status': 'voided',
                            'voidReason': 'Payment voided by admin',
                            'updatedAt': FieldValue.serverTimestamp(),
                          });
                        }
                      }

                      if (payment.amount > 0) {
                        ReceiptRepository.applyRevenueAggregateDelta(
                          FirebaseFirestore.instance,
                          libraryId,
                          amountDelta: -payment.amount,
                          paymentsDelta: -1,
                          referenceDate: payment.date,
                        ).ignore();
                      }

                      // If student had pending balance, restore it
                      final newDue = (s.pendingDueBalance ?? 0.0) + payment.amount;
                      await FirebaseFirestore.instance
                          .collection('libraries')
                          .doc(libraryId)
                          .collection('students')
                          .doc(s.id)
                          .update({'pendingDueBalance': newDue, 'updatedAt': FieldValue.serverTimestamp()});

                      AuditLogger().log(
                        action: AuditAction.voided,
                        entityType: AuditEntity.payment,
                        libraryId: libraryId,
                        entityId: payment.id,
                        entityName: s.name,
                        summary: 'Voided ₹${payment.amount.toStringAsFixed(0)} payment for ${s.name}',
                        details: {
                          'event': 'payment_voided',
                          'studentName': s.name,
                          'studentId': s.id,
                          'voidedAmount': payment.amount,
                          'method': payment.method,
                        },
                      ).ignore();

                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Payment marked as VOIDED.'), backgroundColor: Colors.orange),
                        );
                      }
                    }
                  },
                ),
              ],

              // 6. Move to Recycle Bin (Permanent soft-delete, 30 days recovery)
              ListTile(
                leading: const Icon(Icons.delete_outline_rounded, color: Colors.red),
                title: const Text('Move to Recycle Bin', style: TextStyle(color: Colors.red)),
                subtitle: const Text('Removes payment and stores in Recycle Bin for 30 days'),
                onTap: () async {
                  Navigator.pop(ctx);
                  bool revertValidity = s.planEndDate != null;
                  final confirm = await showDialog<bool>(
                    context: context,
                    builder: (c) => StatefulBuilder(
                      builder: (c, setDlg) => AlertDialog(
                        title: const Text('Move Payment to Recycle Bin?'),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Are you sure you want to delete this ₹${payment.amount.toStringAsFixed(0)} payment? It will be stored in the Recycle Bin and can be restored anytime within 30 days.'),
                            if (s.planEndDate != null) ...[
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.amber.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: Colors.amber.shade600),
                                ),
                                child: Text(
                                  'Warning: Student validity is currently till ${DateFormat('dd MMM yyyy').format(s.planEndDate!)}.',
                                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFFB45309)),
                                ),
                              ),
                              CheckboxListTile(
                                contentPadding: EdgeInsets.zero,
                                value: revertValidity,
                                onChanged: (v) => setDlg(() => revertValidity = v ?? false),
                                title: const Text('Revert validity to previous active receipt', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600)),
                                subtitle: const Text('Clears unpaid extension if no active receipts remain', style: TextStyle(fontSize: 11)),
                              ),
                            ],
                          ],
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
                    ),
                  );
                  if (confirm == true) {
                    final now = DateTime.now();
                    final currentUser = FirebaseAuth.instance.currentUser;
                    final binData = {
                      'id': payment.id,
                      'name': 'Payment ₹${payment.amount.toStringAsFixed(0)} (${payment.method})',
                      'displayName': 'Payment ₹${payment.amount.toStringAsFixed(0)} (${s.name})',
                      'type': 'payment',
                      'libraryId': libraryId,
                      'studentId': s.id,
                      'amount': payment.amount,
                      'method': payment.method,
                      'date': payment.date.toIso8601String(),
                      'deletedAt': now.toIso8601String(),
                      'deletedBy': currentUser?.email ?? currentUser?.uid ?? 'admin',
                      'expiresAt': now.add(const Duration(days: 30)).toIso8601String(),
                      'originalData': payment.toJson(),
                    };

                    final batch = FirebaseFirestore.instance.batch();
                    final binRef = FirebaseFirestore.instance
                        .collection('libraries')
                        .doc(libraryId)
                        .collection('recycle_bin')
                        .doc(payment.id);
                    batch.set(binRef, binData);

                    final payRef = FirebaseFirestore.instance
                        .collection('libraries')
                        .doc(libraryId)
                        .collection('payments')
                        .doc(payment.id);
                    batch.delete(payRef);

                    // Sync: also soft-delete & void any linked receipts for this payment (by paymentId or payment.receiptId)
                    final receiptsCol = FirebaseFirestore.instance
                        .collection('libraries')
                        .doc(libraryId)
                        .collection('receipts');
                    final linkedReceipts = await receiptsCol.where('paymentId', isEqualTo: payment.id).get();
                    final deletedRecIds = <String>{};
                    for (final rDoc in linkedReceipts.docs) {
                      deletedRecIds.add(rDoc.id);
                      batch.update(rDoc.reference, {
                        'status': 'voided',
                        'isDeleted': true,
                        'deletedAt': FieldValue.serverTimestamp(),
                        'voidReason': 'Payment moved to recycle bin',
                        'updatedAt': FieldValue.serverTimestamp(),
                      });
                    }
                    if (payment.receiptId != null &&
                        payment.receiptId!.isNotEmpty &&
                        !deletedRecIds.contains(payment.receiptId)) {
                      final rSnap = await receiptsCol.doc(payment.receiptId!).get();
                      if (rSnap.exists) {
                        batch.update(rSnap.reference, {
                          'status': 'voided',
                          'isDeleted': true,
                          'deletedAt': FieldValue.serverTimestamp(),
                          'voidReason': 'Payment moved to recycle bin',
                          'updatedAt': FieldValue.serverTimestamp(),
                        });
                      }
                    }

                    // If active payment is deleted, restore due balance on student & decrement revenue aggregate
                    if (payment.status != PaymentStatus.voided &&
                        payment.status != PaymentStatus.refunded &&
                        payment.status != PaymentStatus.cancelled) {
                      final newDue = (s.pendingDueBalance ?? 0.0) + payment.amount;
                      final studentRef = FirebaseFirestore.instance
                          .collection('libraries')
                          .doc(libraryId)
                          .collection('students')
                          .doc(s.id);
                      batch.update(studentRef, {
                        'pendingDueBalance': newDue,
                        'updatedAt': FieldValue.serverTimestamp(),
                      });
                      if (payment.amount > 0) {
                        ReceiptRepository.addRevenueAggregateToBatch(
                          batch,
                          FirebaseFirestore.instance,
                          libraryId,
                          amountDelta: -payment.amount,
                          paymentsDelta: -1,
                          referenceDate: payment.date,
                        );
                      }
                    }

                    await batch.commit();

                    if (revertValidity) {
                      try {
                        final remSnap = await FirebaseFirestore.instance
                            .collection('libraries')
                            .doc(libraryId)
                            .collection('receipts')
                            .where('studentId', isEqualTo: s.id)
                            .get();
                        final activeReceipts = remSnap.docs
                            .map((d) => ReceiptModel.fromJson({...d.data(), 'id': d.id}))
                            .where((r) =>
                                r.deletedAt == null &&
                                r.status != ReceiptStatus.voided &&
                                r.customFields['isRefund'] != true)
                            .toList()
                          ..sort((a, b) => b.validTo.compareTo(a.validTo));
                        final stuRef = FirebaseFirestore.instance
                            .collection('libraries')
                            .doc(libraryId)
                            .collection('students')
                            .doc(s.id);
                        if (activeReceipts.isNotEmpty) {
                          final latest = activeReceipts.first;
                          await stuRef.update({
                            'planStartDate': Timestamp.fromDate(latest.validFrom),
                            'planEndDate': Timestamp.fromDate(latest.validTo),
                            'updatedAt': FieldValue.serverTimestamp(),
                          });
                        } else {
                          await stuRef.update({
                            'planStartDate': FieldValue.delete(),
                            'planEndDate': FieldValue.delete(),
                            'membershipStatus': MembershipStatus.inactive.name,
                            'updatedAt': FieldValue.serverTimestamp(),
                          });
                        }
                      } catch (_) {}
                    }

                    AuditLogger().log(
                      action: AuditAction.deleted,
                      entityType: AuditEntity.payment,
                      libraryId: libraryId,
                      entityId: payment.id,
                      entityName: s.name,
                      summary: 'Deleted ₹${payment.amount.toStringAsFixed(0)} payment record for ${s.name}',
                      details: {
                        'studentName': s.name,
                        'studentId': s.id,
                        'amount': payment.amount,
                        'method': payment.method,
                      },
                    ).ignore();

                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Payment moved to Recycle Bin (available in Receipts & Payments tab).'),
                          backgroundColor: Colors.orange,
                        ),
                      );
                    }
                  }
                },
              ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
    );
  }
}

typedef _SliverTabBarDelegate = StudentSliverTabBarDelegate;


import 'package:flutter/foundation.dart';
import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/utils/external_link_helper.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/core/providers/saas_providers.dart';
import 'package:study_library/core/security/audit_logger.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/models/library_model.dart';
import 'package:study_library/models/plan_model.dart';
import 'package:study_library/features/students/presentation/providers/student_providers.dart';
import 'package:study_library/features/plans/presentation/providers/plan_providers.dart';
import 'package:study_library/services/image_service.dart';
import 'package:intl/intl.dart';
import 'package:study_library/services/student_provisioning_service.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:study_library/core/error/error_handler.dart';
import 'package:study_library/features/seats/presentation/providers/seat_providers.dart';
import 'package:study_library/models/seat_model.dart';
import '../widgets/admin_document_studio_dialog.dart';
import 'package:study_library/core/widgets/styled_document_image.dart';
import 'package:study_library/core/utils/error_formatter.dart';
import 'package:study_library/services/soundbox_service.dart';
import 'package:study_library/services/whatsapp_service.dart';
import 'package:study_library/services/plan_calculator_service.dart';
import 'package:study_library/services/app_notification_service.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/models/receipt_model.dart';
import 'package:study_library/models/payment_model.dart';
import 'package:study_library/features/payments/data/repositories/payment_repository.dart';
import 'package:study_library/features/receipts/data/repositories/receipt_repository.dart';
import 'package:study_library/services/form_config_service.dart';
import 'package:study_library/services/duplicate_detection_service.dart';
import 'package:study_library/models/waiting_list_model.dart';
import 'package:study_library/services/waiting_list_promotion_service.dart';
import 'package:study_library/features/expenses/presentation/providers/expense_providers.dart';

class RequestDetailScreen extends ConsumerStatefulWidget {
  final String requestId;
  final bool isEmbeddedInSplitView;
  const RequestDetailScreen({
    super.key,
    required this.requestId,
    this.isEmbeddedInSplitView = false,
  });

  @override
  ConsumerState<RequestDetailScreen> createState() => _RequestDetailScreenState();
}

class _RequestDetailScreenState extends ConsumerState<RequestDetailScreen> {
  bool _isLoading = true;
  bool _isProcessing = false;
  Map<String, dynamic>? _requestData;
  String? _newCreatedStudentId;
  StudentModel? _liveStudent;
  String? _liveSeatLabel;
  String? _liveSectionName;
  String? _currentPlanName;
  bool _showGovId = false;
  bool _isRequestedSeatOccupied = false;
  String? _occupyingStudentName;
  String? _occupyingStudentId;
  bool _isRequestedSeatHeldByOther = false;
  bool _isRequestedSeatHoldExpired = false;
  String? _holdingCandidateName;
  String? _holdingCandidateId;
  List<String> _competingApplicantNames = const [];
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _requestSub;
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _seatSub;
  String? _watchedSeatKey;

  ({String? seatId, String? sectionId, String applicantUid, String studentId}) _extractTargetDesk(
    Map<String, dynamic> reqData,
  ) {
    final studentDataMap = (reqData['studentData'] as Map?)?.cast<String, dynamic>() ?? {};
    final reqSeatId = (reqData['requestedSeatId'] ??
            reqData['targetSeatId'] ??
            studentDataMap['requestedSeatId'] ??
            studentDataMap['seatId'] ??
            reqData['seatId'])
        ?.toString();
    final reqSecId = (reqData['requestedSectionId'] ??
            reqData['targetSectionId'] ??
            studentDataMap['requestedSectionId'] ??
            studentDataMap['sectionId'] ??
            reqData['sectionId'])
        ?.toString();
    final applicantUid =
        (reqData['userId'] ?? reqData['studentUserId'] ?? studentDataMap['userId'] ?? '').toString().trim();
    final studentId = (reqData['studentId'] ??
            reqData['createdStudentId'] ??
            reqData['enrolledStudentId'] ??
            studentDataMap['id'] ??
            studentDataMap['studentId'] ??
            '')
        .toString()
        .trim();
    return (
      seatId: reqSeatId,
      sectionId: reqSecId,
      applicantUid: applicantUid,
      studentId: studentId,
    );
  }

  Future<({
    bool isOccupied,
    String? occupantId,
    String? occupantName,
    bool isHeldByOther,
    bool isHoldExpired,
    String? holderId,
    String? holderName,
    List<String> competingNames,
  })> _resolveSeatConflictSnapshot({
    required String libraryId,
    required Map<String, dynamic> reqData,
  }) async {
    final reqStatus = (reqData['status'] ?? '').toString().toLowerCase().trim();
    if (reqStatus == 'approved' || reqStatus == 'rejected' || reqStatus == 'cancelled') {
      return (
        isOccupied: false,
        occupantId: null,
        occupantName: null,
        isHeldByOther: false,
        isHoldExpired: false,
        holderId: null,
        holderName: null,
        competingNames: const <String>[],
      );
    }

    final target = _extractTargetDesk(reqData);
    final reqSeatId = target.seatId;
    final reqSecId = target.sectionId;
    final applicantUid = target.applicantUid;
    final studentId = target.studentId;
    final studentDataMap = (reqData['studentData'] as Map?)?.cast<String, dynamic>() ?? {};
    final reqPhone = (studentDataMap['phone'] ?? reqData['studentPhone'] ?? '').toString().trim();
    final reqName = (studentDataMap['name'] ?? reqData['studentName'] ?? reqData['name'] ?? '').toString().trim().toLowerCase();
    String cleanDigits(String p) => p.replaceAll(RegExp(r'\D'), '').replaceFirst(RegExp(r'^91'), '');

    if (reqSeatId == null ||
        reqSeatId.isEmpty ||
        reqSecId == null ||
        reqSecId.isEmpty ||
        reqSeatId.toLowerCase().contains('auto')) {
      return (
        isOccupied: false,
        occupantId: null,
        occupantName: null,
        isHeldByOther: false,
        isHoldExpired: false,
        holderId: null,
        holderName: null,
        competingNames: const <String>[],
      );
    }

    bool isOccupied = false;
    String? occupantId;
    String? occupantName;
    bool isHeldByOther = false;
    bool isHoldExpired = false;
    String? holderId;
    String? holderName;
    final List<String> competingNames = [];

    try {
      final seatDoc = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('sections')
          .doc(reqSecId)
          .collection('seats')
          .doc(reqSeatId)
          .get();

      if (seatDoc.exists) {
        final seatMap = seatDoc.data() ?? {};
        final seatStatus = (seatMap['status'] ?? '').toString().toLowerCase();
        final currentOccupant = (seatMap['studentId'] ?? '').toString().trim();

        if (seatStatus == 'occupied' &&
            currentOccupant.isNotEmpty &&
            currentOccupant != applicantUid &&
            currentOccupant != studentId) {
          bool isActuallyActive = false;
          try {
            final occDoc = await FirebaseFirestore.instance
                .collection('libraries')
                .doc(libraryId)
                .collection('students')
                .doc(currentOccupant)
                .get();
            if (occDoc.exists) {
              final occData = occDoc.data() ?? {};
              final occStatus = (occData['membershipStatus'] as String?)?.toLowerCase();
              final occSeatId = (occData['seatId'] ?? '').toString();
              final occPhone = (occData['phone'] ?? '').toString().trim();
              final occUid = (occData['userId'] ?? '').toString().trim();
              final occName = (occData['name'] ?? '').toString().trim().toLowerCase();

              final isActuallyInactive = occStatus == 'archived' ||
                  occStatus == 'deleted' ||
                  occStatus == 'inactive' ||
                  occStatus == 'expired';
              final isMovedAway = occSeatId.isNotEmpty && occSeatId != reqSeatId;
              final isSameApplicant = (reqPhone.isNotEmpty && cleanDigits(occPhone) == cleanDigits(reqPhone)) ||
                  (applicantUid.isNotEmpty && occUid == applicantUid) ||
                  (studentId.isNotEmpty && (currentOccupant == studentId || occDoc.id == studentId)) ||
                  (reqName.isNotEmpty && occName == reqName);

              if (!isActuallyInactive && !isMovedAway && !isSameApplicant) {
                isActuallyActive = true;
                occupantName = occData['name']?.toString() ?? 'Enrolled Student';
              }
            }
          } catch (e) { if (kDebugMode) debugPrint('[request_detail_screen] note: $e'); }

          if (isActuallyActive) {
            isOccupied = true;
            occupantId = currentOccupant;
          }
        } else {
          final seatModel = SeatModel.fromJson({'id': seatDoc.id, ...seatMap});
          if (seatModel.hasActiveSoftLock) {
            final rawHolder = (seatModel.reservedCandidateId ?? '').trim();
            final isSameApplicant = rawHolder.isNotEmpty &&
                (rawHolder == applicantUid || rawHolder == studentId);
            if (!isSameApplicant) {
              isHeldByOther = true;
              holderId = rawHolder.isNotEmpty ? rawHolder : null;
              holderName = seatModel.reservedCandidateName ?? 'Another Applicant';
            }
          } else if (seatModel.effectiveStatus == SeatStatus.available) {
            isHoldExpired = true;
          }
        }
      }
    } catch (seatErr) {
      debugPrint('Error validating requested seat availability: $seatErr');
    }

    try {
      final pendingSnap = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('requests')
          .where('status', isEqualTo: 'pending')
          .get();

      for (final d in pendingSnap.docs) {
        if (d.id == widget.requestId) continue;
        final dData = d.data();
        final dType = (dData['type'] ?? '').toString().toLowerCase();
        if (dType != 'registration' &&
            dType != 'newregistration' &&
            dType != 'seat_change' &&
            dType != 'seatchange') {
          continue;
        }
        final dTarget = _extractTargetDesk(dData);
        if (dTarget.seatId != reqSeatId) continue;
        if (dTarget.sectionId != null &&
            dTarget.sectionId!.isNotEmpty &&
            dTarget.sectionId != reqSecId) {
          continue;
        }
        final sameCandidate = (applicantUid.isNotEmpty && dTarget.applicantUid == applicantUid) ||
            (studentId.isNotEmpty && dTarget.studentId == studentId);
        if (sameCandidate) continue;

        final cName = (dData['studentName'] ?? 'Another Applicant').toString().trim();
        if (isHeldByOther &&
            holderId != null &&
            (holderName == null || holderName == 'Another Applicant') &&
            (dTarget.applicantUid == holderId || dTarget.studentId == holderId) &&
            cName.isNotEmpty) {
          holderName = cName;
        }
        if (cName.isNotEmpty && !competingNames.contains(cName)) {
          competingNames.add(cName);
        }
      }

      if (isHeldByOther &&
          holderId != null &&
          (holderName == null || holderName == 'Another Applicant')) {
        final wlDoc = await FirebaseFirestore.instance
            .collection('libraries')
            .doc(libraryId)
            .collection('waiting_list')
            .doc(holderId)
            .get();
        final wlName = (wlDoc.data()?['studentName'] ?? '').toString().trim();
        if (wlName.isNotEmpty) {
          holderName = wlName;
        }
      }
    } catch (reqErr) {
      debugPrint('Error checking competing pending requests: $reqErr');
    }

    return (
      isOccupied: isOccupied,
      occupantId: occupantId,
      occupantName: occupantName,
      isHeldByOther: isHeldByOther,
      isHoldExpired: isHoldExpired,
      holderId: holderId,
      holderName: holderName,
      competingNames: competingNames,
    );
  }

  @override
  void initState() {
    super.initState();
    _loadRequest();
  }

  @override
  void dispose() {
    _requestSub?.cancel();
    _seatSub?.cancel();
    super.dispose();
  }

  Future<void> _loadRequest() async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || libraryId.isEmpty) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }

    try {
      final doc = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('requests')
          .doc(widget.requestId)
          .get();

      if (doc.exists && mounted) {
        final reqData = doc.data();
        StudentModel? liveStudent;
        String? liveSeatLabel;
        String? liveSectionName;
        String? currentPlanName;

        final studentId = (reqData?['studentId'] ?? '').toString();
        if (studentId.isNotEmpty) {
          try {
            final sDoc = await FirebaseFirestore.instance
                .collection('libraries')
                .doc(libraryId)
                .collection('students')
                .doc(studentId)
                .get();

            if (sDoc.exists) {
              final student = StudentModel.fromJson({'id': sDoc.id, ...sDoc.data()!});
              liveStudent = student;

              final seatId = student.seatId;
              if (seatId != null && seatId.isNotEmpty) {
                final resolvedSeat = await ref
                    .read(seatRepositoryProvider)
                    .findSeatInLibrary(
                      libraryId,
                      seatId,
                      preferredSectionId: student.sectionId,
                    );

                if (resolvedSeat != null) {
                  final sMap = resolvedSeat.data;
                  liveSeatLabel = sMap['label']?.toString() ?? sMap['number']?.toString();
                  final secId = resolvedSeat.sectionId.isNotEmpty
                      ? resolvedSeat.sectionId
                      : sMap['sectionId']?.toString();
                  if (secId != null && secId.isNotEmpty) {
                    final secDoc = await FirebaseFirestore.instance
                        .collection('libraries')
                        .doc(libraryId)
                        .collection('sections')
                        .doc(secId)
                        .get();
                    if (secDoc.exists) {
                      liveSectionName = secDoc.data()?['name']?.toString();
                    }
                  }
                }
              }

              final planId = student.planId;
              if (planId != null && planId.isNotEmpty) {
                final pDoc = await FirebaseFirestore.instance
                    .collection('libraries')
                    .doc(libraryId)
                    .collection('plans')
                    .doc(planId)
                    .get();
                if (pDoc.exists) {
                  currentPlanName = pDoc.data()?['name']?.toString();
                }
              }
            }
          } catch (e) {
            debugPrint('Error fetching live student context: $e');
          }
        }

        // ── Phase 2: Live Desk Collision & Availability Detection ─────────────
        final conflict = await _resolveSeatConflictSnapshot(
          libraryId: libraryId,
          reqData: reqData ?? const <String, dynamic>{},
        );

        setState(() {
          _requestData = reqData;
          _liveStudent = liveStudent;
          _liveSeatLabel = liveSeatLabel;
          _liveSectionName = liveSectionName;
          _currentPlanName = currentPlanName;
          _isRequestedSeatOccupied = conflict.isOccupied;
          _occupyingStudentName = conflict.occupantName;
          _occupyingStudentId = conflict.occupantId;
          _isRequestedSeatHeldByOther = conflict.isHeldByOther;
          _isRequestedSeatHoldExpired = conflict.isHoldExpired;
          _holdingCandidateName = conflict.holderName;
          _holdingCandidateId = conflict.holderId;
          _competingApplicantNames = conflict.competingNames;
          _isLoading = false;
        });

        // Start live real-time listeners for continuous collision & status detection
        _startLiveListeners(libraryId);
      } else {
        if (mounted) setState(() => _isLoading = false);
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _startLiveListeners(String libraryId) {
    _requestSub?.cancel();
    _requestSub = FirebaseFirestore.instance
        .collection('libraries')
        .doc(libraryId)
        .collection('requests')
        .doc(widget.requestId)
        .snapshots()
        .listen((snap) {
      if (!snap.exists || !mounted) return;
      final reqData = snap.data();
      if (reqData == null) return;
      setState(() => _requestData = reqData);
      _bindLiveSeatWatch(libraryId, reqData);
    }, onError: (_) {});
  }

  void _bindLiveSeatWatch(String libraryId, Map<String, dynamic> reqData) {
    final target = _extractTargetDesk(reqData);
    final reqSeatId = target.seatId;
    final reqSecId = target.sectionId;

    if (reqSeatId == null || reqSeatId.isEmpty || reqSecId == null || reqSecId.isEmpty || reqSeatId.toLowerCase().contains('auto')) {
      _seatSub?.cancel();
      _watchedSeatKey = null;
      if ((_isRequestedSeatOccupied || _isRequestedSeatHeldByOther || _competingApplicantNames.isNotEmpty) && mounted) {
        setState(() {
          _isRequestedSeatOccupied = false;
          _occupyingStudentId = null;
          _occupyingStudentName = null;
          _isRequestedSeatHeldByOther = false;
          _holdingCandidateId = null;
          _holdingCandidateName = null;
          _competingApplicantNames = const [];
        });
      }
      return;
    }

    final key = '$reqSecId/$reqSeatId';
    if (_watchedSeatKey == key) return;
    _watchedSeatKey = key;
    _seatSub?.cancel();

    _seatSub = FirebaseFirestore.instance
        .collection('libraries')
        .doc(libraryId)
        .collection('sections')
        .doc(reqSecId)
        .collection('seats')
        .doc(reqSeatId)
        .snapshots()
        .listen((seatSnap) async {
      if (!seatSnap.exists || !mounted) return;
      final latestReq = _requestData ?? reqData;
      final conflict = await _resolveSeatConflictSnapshot(
        libraryId: libraryId,
        reqData: latestReq,
      );
      if (!mounted) return;
      setState(() {
        _isRequestedSeatOccupied = conflict.isOccupied;
        _occupyingStudentId = conflict.occupantId;
        _occupyingStudentName = conflict.occupantName;
        _isRequestedSeatHeldByOther = conflict.isHeldByOther;
        _isRequestedSeatHoldExpired = conflict.isHoldExpired;
        _holdingCandidateId = conflict.holderId;
        _holdingCandidateName = conflict.holderName;
        _competingApplicantNames = conflict.competingNames;
      });
    }, onError: (_) {});
  }

  Future<bool> _confirmIfDuplicateUtr(String libraryId, String rawRef) async {
    final refNum = rawRef.trim();
    if (refNum.isEmpty || libraryId.isEmpty) return true;
    final dup = await PaymentRepository().findDuplicateUtr(libraryId, refNum);
    if (dup == null || !mounted) return true;
    final dateStr = DateFormat('dd MMM yyyy').format(dup.date);
    final proceed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.red),
            SizedBox(width: 8),
            Expanded(child: Text('Duplicate UTR / Ref Warning')),
          ],
        ),
        content: Text(
          'Transaction reference "$refNum" was already recorded on $dateStr '
          'for ₹${dup.amount.toStringAsFixed(0)}.\n\n'
          'Are you sure you want to approve this request with a duplicate UTR?',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Approve Anyway'),
          ),
        ],
      ),
    );
    return proceed == true;
  }

  Future<void> _approveRequest({
    bool allowSharedGovId = false,
    bool allowSharedPhone = false,
    bool mergeExistingPhone = true,
    bool overrideSeatCollision = false,
  }) async {
    final String libraryId = ref.read(currentLibraryIdProvider) ?? '';
    if (libraryId.isEmpty || _requestData == null) return;

    final reqType = (_requestData?['type'] as String? ?? 'registration').toLowerCase();
    final quotaMsg = SaasQuotaGuard.checkWriteAllowed(
      license: ref.read(saasLicenseProvider),
      lib: ref.read(currentLibraryProvider).value,
      currentStudents: reqType == 'registration' ? (ref.read(studentsStreamProvider).value?.length ?? 0) : null,
    );
    if (quotaMsg != null) {
      if (mounted) showSaasGateSnack(context, quotaMsg);
      return;
    }

    final preRef = (_requestData?['referenceNumber'] ?? _requestData?['utr'] ?? '').toString().trim();
    if (preRef.isNotEmpty) {
      final ok = await _confirmIfDuplicateUtr(libraryId, preRef);
      if (!ok || !mounted) return;
    }

    setState(() => _isProcessing = true);

    try {
      final data = _requestData!;
      final type = (data['type'] as String? ?? 'registration').toLowerCase();
      final studentData = (data['studentData'] as Map?)?.cast<String, dynamic>() ?? {};

      // ── Live Atomic Seat Verification right before approval ─────────────────
      final liveConflict = await _resolveSeatConflictSnapshot(
        libraryId: libraryId,
        reqData: data,
      );
      _isRequestedSeatOccupied = liveConflict.isOccupied;
      _occupyingStudentId = liveConflict.occupantId;
      _occupyingStudentName = liveConflict.occupantName;
      _isRequestedSeatHeldByOther = liveConflict.isHeldByOther;
      _isRequestedSeatHoldExpired = liveConflict.isHoldExpired;
      _holdingCandidateId = liveConflict.holderId;
      _holdingCandidateName = liveConflict.holderName;
      _competingApplicantNames = liveConflict.competingNames;

      // ── Phase 2: Desk Collision Guard on Approval ───────────────────────────
      final hasConflict = _isRequestedSeatOccupied ||
          _isRequestedSeatHeldByOther ||
          _competingApplicantNames.isNotEmpty;
      if (hasConflict &&
          !overrideSeatCollision &&
          (type == 'registration' ||
              type == 'newregistration' ||
              type == 'seat_change' ||
              type == 'seatchange')) {
        setState(() => _isProcessing = false);
        if (mounted) {
          final reasons = <String>[
            if (_isRequestedSeatOccupied)
              '• Currently occupied by ${_occupyingStudentName ?? "another student"}${_occupyingStudentId != null ? " (ID: $_occupyingStudentId)" : ""}',
            if (_isRequestedSeatHeldByOther)
              '• Currently held under a pending lock by ${_holdingCandidateName ?? "another applicant"}',
            if (_competingApplicantNames.isNotEmpty)
              '• ${_competingApplicantNames.length} other pending application(s) also requested this desk (${_competingApplicantNames.join(", ")})',
          ].join('\n');

          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              title: Row(
                children: [
                  Icon(
                    Icons.warning_amber_rounded,
                    color: _isRequestedSeatOccupied ? Colors.red : Colors.amber.shade800,
                  ),
                  const SizedBox(width: 8),
                  const Expanded(child: Text('Desk Collision Conflict')),
                ],
              ),
              content: Text(
                '$reasons\n\n'
                'To prevent duplicate seat allocation, please pick another vacant desk, switch to Auto-Assign, or confirm override.',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: const Text('Cancel'),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    _switchToAutoAssign(data, studentData);
                  },
                  icon: const Icon(Icons.bolt_rounded, size: 16),
                  label: const Text('Auto-Assign'),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    _showChangeDeskSheet(data, studentData);
                  },
                  icon: const Icon(Icons.swap_horiz_rounded, size: 16),
                  label: const Text('Pick Another Desk'),
                ),
                FilledButton.icon(
                  style: FilledButton.styleFrom(backgroundColor: const Color(0xFF2E7D32)),
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    _approveRequest(
                      allowSharedGovId: allowSharedGovId,
                      allowSharedPhone: allowSharedPhone,
                      mergeExistingPhone: mergeExistingPhone,
                      overrideSeatCollision: true,
                    );
                  },
                  icon: const Icon(Icons.check_circle_outline_rounded, size: 16),
                  label: const Text('Force Allocate & Approve'),
                ),
              ],
            ),
          );
        }
        return;
      }

      DateTime? finalPlanStartDate;
      DateTime? finalPlanEndDate;
      String? renewalPlanId;

      if (type == 'registration' || type == 'newregistration') {
        _newCreatedStudentId = await StudentProvisioningService.approveAndProvisionRequest(
          libraryId: libraryId,
          requestId: widget.requestId,
          preloadedData: data,
          allowSharedGovId: allowSharedGovId,
          allowSharedPhone: allowSharedPhone,
          mergeExistingPhone: mergeExistingPhone,
          overrideSeatCollision: overrideSeatCollision,
        );

        // Fetch newly provisioned student data to resolve exact plan dates
        if (_newCreatedStudentId != null) {
          try {
            final sDoc = await FirebaseFirestore.instance
                .collection('libraries')
                .doc(libraryId)
                .collection('students')
                .doc(_newCreatedStudentId!)
                .get();
            if (sDoc.exists && sDoc.data() != null) {
              final sData = sDoc.data()!;
              finalPlanStartDate = StudentModel.parseDateStatic(sData['planStartDate']) ?? DateTime.now();
              finalPlanEndDate = StudentModel.parseDateStatic(sData['planEndDate']);
            }
          } catch (e) { if (kDebugMode) debugPrint('[request_detail_screen] note: $e'); }
        }

        // Guaranteed fallback calculation if student plan dates were not yet committed
        if (finalPlanEndDate == null) {
          finalPlanStartDate ??= DateTime.now();
          final planId = (data['planId'] ?? (data['studentData'] as Map?)?['planId'])?.toString();
          if (planId != null && planId.isNotEmpty) {
            final plans = ref.read(plansStreamProvider).value ?? [];
            final matchedPlan = plans.where((p) => p.id == planId).firstOrNull;
            if (matchedPlan != null) {
              final smartCalc = PlanCalculatorService.calculateSmartPlan(
                plan: matchedPlan,
                fromDate: finalPlanStartDate,
              );
              finalPlanEndDate = smartCalc.endDate;
            }
          }
          finalPlanEndDate ??= finalPlanStartDate.add(const Duration(days: 30));
        }
      } else if (type == 'seat_change' || type == 'seatchange') {
        _newCreatedStudentId = await StudentProvisioningService.approveAndProvisionRequest(
          libraryId: libraryId,
          requestId: widget.requestId,
          preloadedData: data,
          overrideSeatCollision: overrideSeatCollision,
        );
      } else if (type == 'profile_update') {
        final studentId = (data['studentId'] ?? '').toString();
        final proposedData = (data['proposedData'] as Map<String, dynamic>?) ?? {};
        if (studentId.isNotEmpty && proposedData.isNotEmpty) {
          final Map<String, dynamic> updateFields = {
            'updatedAt': FieldValue.serverTimestamp(),
          };
          if (proposedData.containsKey('fatherName')) {
            updateFields['fatherName'] = proposedData['fatherName'];
          }
          if (proposedData.containsKey('bloodGroup')) {
            updateFields['bloodGroup'] = proposedData['bloodGroup'];
          }
          if (proposedData.containsKey('email')) {
            updateFields['email'] = proposedData['email'];
          }
          if (proposedData.containsKey('emergencyContact')) {
            updateFields['emergencyContact'] = proposedData['emergencyContact'];
          }
          if (proposedData.containsKey('address')) {
            updateFields['address'] = proposedData['address'];
          }
          if (proposedData.containsKey('pincode')) {
            updateFields['pincode'] = proposedData['pincode'];
          }
          if (proposedData.containsKey('college')) {
            updateFields['college'] = proposedData['college'];
          }
          if (proposedData.containsKey('course')) {
            updateFields['course'] = proposedData['course'];
          }
          if (proposedData.containsKey('year')) {
            updateFields['year'] = proposedData['year'];
          }
          if (proposedData.containsKey('prep')) {
            final p = proposedData['prep']?.toString().trim() ?? '';
            updateFields['targetExamName'] = p.isEmpty ? null : p;
            updateFields['customFields.prep'] = p;
          }
          if (proposedData.containsKey('rollNumber')) {
            final r = proposedData['rollNumber']?.toString().trim() ?? '';
            updateFields['rollNumber'] = r.isEmpty ? null : r;
            updateFields['customFields.rollNumber'] = r;
          }
          if (proposedData.containsKey('customFields') && proposedData['customFields'] is Map) {
            final customMap = Map<String, dynamic>.from(proposedData['customFields'] as Map);
            for (final entry in customMap.entries) {
              updateFields['customFields.${entry.key}'] = entry.value;
            }
          }
          await FirebaseFirestore.instance
              .collection('libraries')
              .doc(libraryId)
              .collection('students')
              .doc(studentId)
              .update(updateFields);

          AuditLogger().log(
            action: AuditAction.updated,
            entityType: AuditEntity.student,
            libraryId: libraryId,
            entityId: studentId,
            entityName: (data['studentName'] ?? 'Student').toString(),
            details: {'action': 'profile_update_approved', ...proposedData},
          ).ignore();

          // Dispatch in-app notification to student
          final pTarget = studentId.isNotEmpty ? studentId : (data['studentUserId'] ?? data['userId'] ?? '').toString();
          if (pTarget.isNotEmpty) {
            AppNotificationService.sendNotification(
              libraryId: libraryId,
              title: 'Profile Details Updated ✅',
              body: 'Your profile update request has been reviewed and approved by reception.',
              type: 'general',
              targetRole: 'student',
              targetUserId: pTarget,
              actionRoute: Routes.studentProfile,
              metadata: {
                'studentId': studentId,
                'studentUserId': (data['studentUserId'] ?? data['userId'] ?? '').toString(),
                'userId': (data['studentUserId'] ?? data['userId'] ?? '').toString(),
                'requestId': widget.requestId,
              },
            ).ignore();
          }
        }
      } else if (type == 'renewal') {
        final studentId = (data['studentId'] ?? '').toString();
        final requestedPlanId = (data['requestedPlanId'] ?? '').toString();

        if (studentId.isNotEmpty && requestedPlanId.isNotEmpty) {
          final studentDoc = await FirebaseFirestore.instance
              .collection('libraries')
              .doc(libraryId)
              .collection('students')
              .doc(studentId)
              .get();

          if (studentDoc.exists) {
            final sData = studentDoc.data()!;
            final currentPlanEndDate = StudentModel.parseDateStatic(sData['planEndDate']);

            final plansAsync = ref.read(plansStreamProvider);
            final plans = plansAsync.value ?? [];
            final plan = plans.where((p) => p.id == requestedPlanId).firstOrNull;

            DateTime newStartDate;
            DateTime newEndDate;

            final reqCycleStart = StudentModel.parseDateStatic(data['cycleStartDate']);
            final reqCycleEnd = StudentModel.parseDateStatic(data['cycleEndDate']);
            if (reqCycleStart != null && reqCycleEnd != null) {
              newStartDate = reqCycleStart;
              newEndDate = reqCycleEnd;
            } else if (plan != null) {
              final student = StudentModel.fromJson({...sData, 'id': studentId});
              final renewalCalc = PlanCalculatorService.calculateRenewal(
                student: student,
                plan: plan,
                chooseBridgeBundle: data['isBridgeBundle'] == true,
              );
              newStartDate = renewalCalc.startDate;
              newEndDate = renewalCalc.endDate;
            } else {
              if (currentPlanEndDate != null && currentPlanEndDate.isAfter(DateTime.now())) {
                newStartDate = DateTime(
                  currentPlanEndDate.year,
                  currentPlanEndDate.month,
                  currentPlanEndDate.day + 1,
                );
              } else {
                newStartDate = DateTime.now();
              }
              newEndDate = DateTime(newStartDate.year, newStartDate.month + 1, 0, 23, 59, 59);
            }

            finalPlanStartDate = newStartDate;
            finalPlanEndDate = newEndDate;
            renewalPlanId = requestedPlanId;
          }
        }
      } else if (type == 'freeze') {
        final studentId = (data['studentId'] ?? '').toString();
        final rawProjectedEnd = data['projectedEndDate'];
        final freezeDays = (data['freezeDays'] as num?)?.toInt() ?? 0;
        final freezeStartStr = data['freezeStartDate'];
        final freezeEndStr = data['freezeEndDate'];

        if (studentId.isNotEmpty && rawProjectedEnd != null) {
          final newEnd = DateTime.parse(rawProjectedEnd.toString());
          final freezeStartDt = freezeStartStr != null ? DateTime.tryParse(freezeStartStr.toString()) : null;
          final freezeEndDt = freezeEndStr != null ? DateTime.tryParse(freezeEndStr.toString()) : null;
          final freezeReason = data['reason']?.toString() ?? 'Study Freeze';

          await FirebaseFirestore.instance
              .collection('libraries')
              .doc(libraryId)
              .collection('students')
              .doc(studentId)
              .update({
            'planEndDate': Timestamp.fromDate(newEnd),
            'validTo': Timestamp.fromDate(newEnd),
            'isFrozen': true,
            'freezeStartDate': freezeStartDt != null ? Timestamp.fromDate(freezeStartDt) : null,
            'freezeEndDate': freezeEndDt != null ? Timestamp.fromDate(freezeEndDt) : null,
            'freezeReason': freezeReason,
            'lastFreezeDays': freezeDays,
            'lastFreezeStartDate': freezeStartDt != null ? Timestamp.fromDate(freezeStartDt) : null,
            'lastFreezeEndDate': freezeEndDt != null ? Timestamp.fromDate(freezeEndDt) : null,
            'freezeStatus': 'approved',
            'updatedAt': FieldValue.serverTimestamp(),
          });

          // Dispatch in-app notification to student
          AppNotificationService.sendNotification(
            libraryId: libraryId,
            targetUserId: studentId,
            targetRole: 'student',
            title: 'Study Freeze Approved! ❄️',
            body: 'Your study freeze for $freezeDays days has been approved. Your pass validity has been extended to ${DateFormat('dd MMM yyyy').format(newEnd)}.',
            type: 'admission',
          ).ignore();

          AuditLogger().log(
            action: AuditAction.updated,
            entityType: AuditEntity.student,
            libraryId: libraryId,
            entityId: studentId,
            entityName: (data['studentName'] ?? 'Student').toString(),
            details: {
              'action': 'study_freeze_approved',
              'freezeDays': freezeDays,
              'extendedEndDate': newEnd.toIso8601String(),
            },
          ).ignore();
        }
      } else if (type == 'due_payment') {
        final studentId = (data['studentId'] ?? '').toString();
        final paidAmount = (data['amount'] as num?)?.toDouble() ?? 0.0;
        final refNumber = (data['referenceNumber'] ?? data['utr'] ?? '').toString();
        final payMode = (data['paymentMode'] ?? data['paymentMethod'] ?? 'UPI').toString();

        if (studentId.isNotEmpty && paidAmount > 0) {
          final studentRef = FirebaseFirestore.instance
              .collection('libraries')
              .doc(libraryId)
              .collection('students')
              .doc(studentId);

          final studentSnap = await studentRef.get();
          final sData = studentSnap.data() ?? {};
          final studentNameVal = (data['studentName'] ?? sData['name'] ?? 'Student').toString();
          final resolvedUserId = (sData['userId'] ?? data['userId'] ?? data['studentUserId'] ?? '').toString();
          final currentDue = (sData['pendingDueBalance'] as num?)?.toDouble() ?? 0.0;
          final newDue = (currentDue - paidAmount).clamp(0.0, double.infinity);

          await studentRef.update({
            'pendingDueBalance': newDue,
            'updatedAt': FieldValue.serverTimestamp(),
          });

          final currentLib = ref.read(currentLibraryProvider).value;
          final gst = ReceiptRepository.calculateGstBreakdown(
            amount: paidAmount,
            isGstBilling: currentLib?.enableGstBilling == true,
            gstRate: currentLib?.effectiveGstRate ?? 18.0,
            sacCode: currentLib?.effectiveSacCode ?? '999293',
            gstin: currentLib?.effectiveGstin ?? '',
          );

          final receiptRepo = ReceiptRepository();
          final receiptNum = await receiptRepo.getNextReceiptNumber(libraryId);
          final nowDt = DateTime.now();
          final validFromDt = StudentModel.parseDateStatic(sData['planStartDate']) ?? nowDt;
          final validToDt = StudentModel.parseDateStatic(sData['planEndDate']) ?? nowDt;

          final dueReceipt = ReceiptModel(
            id: '',
            libraryId: libraryId,
            receiptNumber: receiptNum,
            studentId: studentId,
            studentUserId: resolvedUserId.isNotEmpty ? resolvedUserId : null,
            planId: (sData['planId'] ?? 'due_clearance').toString(),
            amount: paidAmount,
            totalFee: currentDue > paidAmount ? currentDue : paidAmount,
            paidAmount: paidAmount,
            remainingDue: newDue,
            paymentMethod: payMode,
            validFrom: validFromDt,
            validTo: validToDt,
            isGstInvoice: gst.isGstInvoice,
            gstin: gst.gstin.isNotEmpty ? gst.gstin : null,
            sacCode: gst.isGstInvoice ? gst.sacCode : null,
            gstRate: gst.isGstInvoice ? gst.gstRate : null,
            taxableAmount: gst.taxableAmount,
            cgstAmount: gst.cgstAmount,
            sgstAmount: gst.sgstAmount,
            customFields: {
              'type': 'due_clearance',
              'notes': 'Outstanding fee balance clearance via student portal',
              if (refNumber.isNotEmpty) 'reference': refNumber,
              if (gst.isGstInvoice) ...{
                'isGstInvoice': true,
                'gstin': gst.gstin,
                'sacCode': gst.sacCode,
                'gstRate': gst.gstRate,
                'taxableAmount': gst.taxableAmount,
                'cgstAmount': gst.cgstAmount,
                'sgstAmount': gst.sgstAmount,
              },
            },
            status: ReceiptStatus.active,
            createdAt: nowDt,
          );

          final createdReceiptId = await receiptRepo.generateReceipt(
            libraryId,
            dueReceipt,
            recordMatchingPayment: true,
            extraPaymentFields: {
              'studentName': studentNameVal,
              if (refNumber.isNotEmpty) 'referenceNumber': refNumber,
              'type': 'due_clearance',
              'notes': 'Outstanding fee balance clearance via student portal',
              'recordedBy': FirebaseAuth.instance.currentUser?.email ?? 'admin',
            },
          );

          // Dispatch in-app notification to student
          AppNotificationService.sendNotification(
            libraryId: libraryId,
            targetUserId: resolvedUserId.isNotEmpty ? resolvedUserId : studentId,
            targetRole: 'student',
            title: 'Fee Dues Payment Confirmed! 💳',
            body: 'Your payment of ₹${paidAmount.toInt()} has been verified and cleared by the counter. Receipt #$receiptNum generated.',
            type: 'receipt',
            actionRoute: Routes.studentReceipts,
            metadata: {
              'studentId': studentId,
              'studentUserId': resolvedUserId,
              'receiptId': createdReceiptId,
              'receiptNumber': receiptNum,
              'amount': paidAmount,
            },
          ).ignore();

          AuditLogger().log(
            action: AuditAction.updated,
            entityType: AuditEntity.student,
            libraryId: libraryId,
            entityId: studentId,
            entityName: (data['studentName'] ?? 'Student').toString(),
            details: {
              'action': 'due_payment_cleared',
              'amount': paidAmount,
              'receiptId': createdReceiptId,
              'receiptNumber': receiptNum,
              'referenceNumber': refNumber,
              'remainingDue': newDue,
            },
          ).ignore();

          // Soundbox counter announcement on verified due clearance
          try {
            final libModel = ref.read(currentLibraryProvider).value;
            ref.read(soundboxServiceProvider).announcePayment(
              amount: paidAmount,
              studentName: studentNameVal,
              libraryName: libModel?.name,
            );
          } catch (e) { if (kDebugMode) debugPrint('[request_detail_screen] note: $e'); }
        }
      } else if (type == 'waiting_list_promotion') {
        final waitlistEntryId = widget.requestId.startsWith('wl_hold_')
            ? widget.requestId.substring('wl_hold_'.length)
            : (data['waitlistEntryId'] ?? '').toString();
        final targetSeatId = (data['targetSeatId'] ?? data['seatId'] ?? '').toString();
        final targetSectionId = (data['targetSectionId'] ?? data['sectionId'] ?? '').toString();
        final targetSeatLabel = (data['targetSeatLabel'] ?? data['seatLabel'] ?? targetSeatId).toString();

        if (targetSeatId.isEmpty || targetSectionId.isEmpty) {
          throw Exception('Missing target seat or section for waiting list promotion.');
        }

        WaitingListEntry? wlEntry;
        if (waitlistEntryId.isNotEmpty) {
          final wlDoc = await FirebaseFirestore.instance
              .collection('libraries')
              .doc(libraryId)
              .collection('waiting_list')
              .doc(waitlistEntryId)
              .get();
          if (wlDoc.exists && wlDoc.data() != null) {
            wlEntry = WaitingListEntry.fromJson({...wlDoc.data()!, 'id': wlDoc.id});
          }
        }
        wlEntry ??= WaitingListEntry(
          id: waitlistEntryId.isNotEmpty ? waitlistEntryId : widget.requestId,
          libraryId: libraryId,
          studentId: (data['studentId'] ?? '').toString(),
          studentName: (data['studentName'] ?? 'Student').toString(),
          studentPhone: (data['studentPhone'] ?? data['phone'] ?? '').toString(),
          offeredSeatId: targetSeatId,
          offeredSectionId: targetSectionId,
          offeredSeatLabel: targetSeatLabel,
          position: 1,
          status: 'offered',
        );

        await WaitingListPromotionService().assignSeatToCandidate(
          libraryId: libraryId,
          entry: wlEntry,
          sectionId: targetSectionId,
          seatId: targetSeatId,
          seatLabel: targetSeatLabel,
        );

        if (wlEntry.studentId.isNotEmpty) {
          AppNotificationService.sendNotification(
            libraryId: libraryId,
            title: 'Waiting List Seat Confirmed! 🎉',
            body: 'Your desk ($targetSeatLabel) has been approved and assigned.',
            type: 'seat',
            targetRole: 'student',
            targetUserId: wlEntry.studentId,
            actionRoute: Routes.studentHome,
            metadata: {
              'requestId': widget.requestId,
              'seatId': targetSeatId,
              'sectionId': targetSectionId,
              'seatLabel': targetSeatLabel,
            },
          ).ignore();
        }
      }

      // Mark request approved (for renewal, hold in payment_pending until payment is actually recorded)
      await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('requests')
          .doc(widget.requestId)
          .update({
        'status': type == 'renewal' ? 'payment_pending' : 'approved',
        if (type != 'renewal') 'approvedAt': FieldValue.serverTimestamp(),
        'createdStudentId': _newCreatedStudentId,
      });

      AppNotificationService.markRequestNotificationsAsRead(
        libraryId: libraryId,
        requestId: widget.requestId,
      ).ignore();

      final reqStudentName = (studentData['name'] ?? data['studentName'] ?? 'Student').toString();
      final reqPhone = (studentData['phone'] ?? data['studentPhone'] ?? data['phone'] ?? '').toString();
      final reqSeatId = (studentData['seatId'] ?? data['seatId'] ?? '').toString();
      AuditLogger().log(
        action: AuditAction.approved,
        entityType: AuditEntity.request,
        libraryId: libraryId,
        entityId: widget.requestId,
        entityName: reqStudentName,
        summary: 'Approved $type request for $reqStudentName'
            '${reqSeatId.isNotEmpty ? " (${SeatHelper.formatDeskLabel(seatId: reqSeatId, rawLabel: _liveSeatLabel)})" : ""}',
        details: {
          'studentName': reqStudentName,
          if (reqPhone.isNotEmpty) 'phone': reqPhone,
          'requestType': type,
          if (reqSeatId.isNotEmpty) 'seatId': reqSeatId,
          if (_newCreatedStudentId != null && _newCreatedStudentId!.isNotEmpty)
            'createdStudentId': _newCreatedStudentId,
        },
      ).ignore();

      ref.invalidate(studentsStreamProvider);
      ref.invalidate(unifiedFinancialLedgerProvider);
      await _loadRequest();

      if (mounted) {
        final successMsg = type == 'profile_update'
            ? 'Profile update approved and applied successfully!'
            : (type == 'seat_change' || type == 'seatchange'
                ? 'Seat change approved and allocated successfully!'
                : (type == 'freeze'
                    ? 'Study vacation freeze approved! Plan validity extended.'
                    : (type == 'due_payment'
                        ? 'Dues payment approved! Student balance cleared.'
                        : (type == 'renewal'
                            ? 'Renewal approved! Please record payment to extend validity.'
                            : (type == 'waiting_list_promotion'
                                ? 'Waiting list promotion approved! Desk assigned.'
                                : 'Request approved! Please record payment to activate pass.')))));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(successMsg), backgroundColor: Colors.green),
        );

        final studentName = _requestData?['studentName'] ??
            (_requestData?['studentData'] as Map<String, dynamic>?)?['name'] ??
            _liveStudent?.name ??
            'Student';
        final studentPhone = ((_requestData?['studentData'] as Map<String, dynamic>?)?['phone'] ??
                _requestData?['studentPhone'] ??
                _liveStudent?.phone ??
                '')
            .toString();
        final studentUserId = ((_requestData?['studentData'] as Map<String, dynamic>?)?['userId'] ??
                _requestData?['studentUserId'] ??
                _requestData?['userId'] ??
                _liveStudent?.userId ??
                _requestData?['studentId'] ??
                '')
            .toString();

        if ((type == 'registration' || type == 'newregistration') && _newCreatedStudentId != null) {
          _promptPaymentAfterApproval(
            libraryId,
            _newCreatedStudentId!,
            studentUserId,
            studentName.toString(),
            studentPhone,
            planStartDate: finalPlanStartDate,
            planEndDate: finalPlanEndDate,
          );
        } else if (type == 'renewal') {
          final sId = (_requestData?['studentId'] ?? _liveStudent?.id ?? '').toString();
          final planAmt = (_requestData?['amount'] as num?)?.toDouble() ?? 0.0;
          _promptRenewalPaymentAfterApproval(
            libraryId,
            sId,
            studentUserId,
            studentName.toString(),
            studentPhone,
            planAmt,
            planId: renewalPlanId,
            planStartDate: finalPlanStartDate,
            planEndDate: finalPlanEndDate,
          );
        }
      }
    } catch (e) {
      if (mounted) {
        final errStr = e.toString().toLowerCase();
        if (errStr.contains('phone number is already registered to student')) {
          final cleanMsg = e.toString().replaceAll('Exception: ', '').trim();
          final studentData = (_requestData?['studentData'] as Map<String, dynamic>?) ?? {};
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              title: Row(
                children: [
                  Icon(Icons.phone_in_talk_rounded, color: Colors.amber.shade800, size: 24),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text('Existing Student / Shared Phone', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cleanMsg,
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'This student may have enrolled previously, or two siblings are sharing a guardian phone.\n\n'
                    '• "Merge & Update Profile": Links this admission to the existing student record, updates their seat & plan, and activates their pass.\n'
                    '• "Allow Shared Phone": Creates a new student record sharing this family mobile number.\n'
                    '• "Edit Phone": Corrects any phone number typing error.',
                    style: TextStyle(fontSize: 12.5, color: Theme.of(ctx).colorScheme.onSurface),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                    _showEditApplicantDialog(studentData);
                  },
                  child: const Text('Edit Phone'),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                    _approveRequest(allowSharedPhone: true);
                  },
                  child: const Text('Allow Shared Phone'),
                ),
                FilledButton.icon(
                  style: FilledButton.styleFrom(backgroundColor: const Color(0xFF2E7D32)),
                  icon: const Icon(Icons.sync_rounded, size: 18),
                  label: const Text('Merge & Approve'),
                  onPressed: () {
                    Navigator.pop(ctx);
                    _approveRequest(mergeExistingPhone: true);
                  },
                ),
              ],
            ),
          );
          return;
        }

        if (errStr.contains('government id') && errStr.contains('already registered to student')) {
          final cleanMsg = e.toString().replaceAll('Exception: ', '').trim();
          final studentData = (_requestData?['studentData'] as Map<String, dynamic>?) ?? {};
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              title: Row(
                children: [
                  Icon(Icons.family_restroom_rounded, color: Colors.amber.shade800, size: 24),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text('Shared Family / Sibling ID', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cleanMsg,
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'In family registrations, siblings or dependents often share a guardian ID proof.\n\n'
                    '• Choose "Edit ID Proof" to enter their personal Aadhaar or PAN card number.\n'
                    '• Choose "Allow Sibling ID & Approve" to approve admission with the shared ID.',
                    style: TextStyle(fontSize: 12.5, color: Theme.of(ctx).colorScheme.onSurface),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                    _showEditApplicantDialog(studentData);
                  },
                  child: const Text('Edit ID Proof'),
                ),
                FilledButton.icon(
                  style: FilledButton.styleFrom(backgroundColor: const Color(0xFF2E7D32)),
                  icon: const Icon(Icons.check_circle_outline_rounded, size: 18),
                  label: const Text('Allow Sibling ID & Approve'),
                  onPressed: () {
                    Navigator.pop(ctx);
                    _approveRequest(allowSharedGovId: true);
                  },
                ),
              ],
            ),
          );
          return;
        }
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'request');
      }
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  Future<void> _rejectRequest() async {
    final reasonController = TextEditingController();
    final shouldReject = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reject Request'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Please specify a reason for rejecting this request:'),
            const SizedBox(height: 12),
            TextField(
              controller: reasonController,
              decoration: const InputDecoration(
                labelText: 'Reason for rejection',
                hintText: 'e.g. Seats full, incorrect payment UTR, blurry ID proof...',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Reject Application'),
          ),
        ],
      ),
    );

    if (shouldReject != true) return;

    final String libraryId = ref.read(currentLibraryIdProvider) ?? '';
    if (libraryId.isEmpty) return;

    setState(() => _isProcessing = true);

    try {
      final reason = reasonController.text.trim().isNotEmpty
          ? reasonController.text.trim()
          : 'Application could not be approved at this time.';

      await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('requests')
          .doc(widget.requestId)
          .update({
        'status': 'rejected',
        'rejectionReason': reason,
        'rejectedAt': FieldValue.serverTimestamp(),
      });

      AppNotificationService.markRequestNotificationsAsRead(
        libraryId: libraryId,
        requestId: widget.requestId,
      ).ignore();

      // Release soft-locked desk ONLY if still held by this rejected applicant
      final target = _requestData != null ? _extractTargetDesk(_requestData!) : null;
      final reqSeatId = target?.seatId;
      final reqSecId = target?.sectionId;
      final expectedCand = (target != null && target.applicantUid.isNotEmpty)
          ? target.applicantUid
          : (target != null && target.studentId.isNotEmpty ? target.studentId : null);
      if (reqSeatId != null && reqSeatId.isNotEmpty && reqSecId != null && reqSecId.isNotEmpty) {
        try {
          await ref.read(seatRepositoryProvider).releaseSoftLock(
            libraryId: libraryId,
            sectionId: reqSecId,
            seatId: reqSeatId,
            expectedCandidateId: expectedCand,
          );
        } catch (e) { if (kDebugMode) debugPrint('[request_detail_screen] note: $e'); }
      }

      // Dispatch in-app notification to student
      final studentId = (_requestData?['studentId'] ?? '').toString();
      final studentUserId = (_requestData?['studentUserId'] ?? _requestData?['userId'] ?? '').toString();
      final primaryTarget = (studentId.isNotEmpty && studentId != 'pending') ? studentId : studentUserId;
      final type = (_requestData?['type'] ?? 'request').toString().toLowerCase();

      if (type == 'waiting_list_promotion') {
        final waitlistEntryId = widget.requestId.startsWith('wl_hold_')
            ? widget.requestId.substring('wl_hold_'.length)
            : (_requestData?['waitlistEntryId'] ?? '').toString();
        final tSeatId = (_requestData?['targetSeatId'] ?? _requestData?['seatId'] ?? '').toString();
        final tSecId = (_requestData?['targetSectionId'] ?? _requestData?['sectionId'] ?? '').toString();
        if (tSeatId.isNotEmpty && tSecId.isNotEmpty) {
          try {
            final seatRef = FirebaseFirestore.instance
                .collection('libraries')
                .doc(libraryId)
                .collection('sections')
                .doc(tSecId)
                .collection('seats')
                .doc(tSeatId);
            await FirebaseFirestore.instance.runTransaction((tx) async {
              final snap = await tx.get(seatRef);
              final sData = snap.data() ?? {};
              if (sData['status'] == SeatStatus.reserved.name &&
                  sData['reservationType'] == 'waitlist_hold') {
                tx.update(seatRef, {
                  'status': SeatStatus.available.name,
                  'reservationType': null,
                  'reservedCandidateId': null,
                  'reservedCandidateName': null,
                  'reservationExpiresAt': null,
                  'updatedAt': FieldValue.serverTimestamp(),
                });
              }
            });
          } catch (e) { if (kDebugMode) debugPrint('[request_detail_screen] note: $e'); }
        }
        if (waitlistEntryId.isNotEmpty) {
          try {
            await FirebaseFirestore.instance
                .collection('libraries')
                .doc(libraryId)
                .collection('waiting_list')
                .doc(waitlistEntryId)
                .update({
              'status': 'rejected',
              'offeredSeatId': null,
              'offeredSectionId': null,
              'offeredSeatLabel': null,
              'reservationExpiresAt': null,
            });
          } catch (e) { if (kDebugMode) debugPrint('[request_detail_screen] note: $e'); }
        }
      }
      final studentName = (_requestData?['studentName'] ?? 'Student').toString();

      if (primaryTarget.isNotEmpty) {
        final reqTitle = switch (type) {
          'renewal' || 'plan_renewal' => 'Plan Renewal',
          'registration' || 'newregistration' => 'Admission Application',
          'seat_change' || 'seatchange' => 'Seat Change Request',
          'profile_update' => 'Profile Update',
          'freeze' => 'Study Freeze Request',
          _ => 'Request',
        };
        final notifType = switch (type) {
          'renewal' || 'plan_renewal' => 'renewal',
          'seat_change' || 'seatchange' => 'seat_change',
          _ => 'admission',
        };

        AppNotificationService.sendNotification(
          libraryId: libraryId,
          title: '$reqTitle Update • Action Required ℹ️',
          body: 'Hello $studentName! Your $reqTitle requires an update: "$reason". Kindly visit the reception counter or contact us on WhatsApp so our team can assist you right away. 🙏',
          type: notifType,
          targetRole: 'student',
          targetUserId: primaryTarget,
          actionRoute: Routes.studentHome,
          metadata: {
            'requestId': widget.requestId,
            'studentId': studentId,
            'studentUserId': studentUserId,
            'userId': studentUserId,
            'rejectionReason': reason,
            'type': type,
            'rejectedAt': DateTime.now().toIso8601String(),
          },
        ).ignore();
      }

      final rejPhone = (_requestData?['studentPhone'] ?? _requestData?['phone'] ?? '').toString();
      AuditLogger().log(
        action: AuditAction.rejected,
        entityType: AuditEntity.request,
        libraryId: libraryId,
        entityId: widget.requestId,
        entityName: studentName,
        reason: reason,
        summary: 'Rejected $type request for $studentName',
        details: {
          'studentName': studentName,
          if (rejPhone.isNotEmpty) 'phone': rejPhone,
          'requestType': type,
          if (reason.trim().isNotEmpty) 'rejectionReason': reason.trim(),
        },
      ).ignore();

      await _loadRequest();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Request marked as rejected.')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(ErrorHandler.handleError(e)), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  Future<void> _reopenRequest() async {
    final String libraryId = ref.read(currentLibraryIdProvider) ?? '';
    if (libraryId.isEmpty) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reopen Admission Request?'),
        content: const Text(
          'This will reset the application status back to "Pending Verification", allowing you to edit applicant details and approve admission.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Reopen Application'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    setState(() => _isProcessing = true);
    try {
      await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('requests')
          .doc(widget.requestId)
          .update({
        'status': 'pending',
        'reopenedAt': FieldValue.serverTimestamp(),
        'rejectionReason': FieldValue.delete(),
      });

      AuditLogger().log(
        action: AuditAction.updated,
        entityType: AuditEntity.request,
        libraryId: libraryId,
        entityId: widget.requestId,
        details: {'action': 'request_reopened'},
      ).ignore();

      await _loadRequest();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Request reset to Pending! You can now edit details and approve.'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'request');
      }
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  DateTime? _parseDate(dynamic val) {
    if (val == null) return null;
    if (val is Timestamp) return val.toDate();
    if (val is DateTime) return val;
    if (val is String) {
      try {
        return DateTime.parse(val);
      } catch (_) {
        return null;
      }
    }
    return null;
  }

  String _formatDate(DateTime? dt, {bool withTime = false}) {
    if (dt == null) return '—';
    if (withTime) {
      return DateFormat('dd MMM yyyy • hh:mm a').format(dt);
    }
    return DateFormat('dd MMM yyyy').format(dt);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget buildBackButton() {
      return IconButton(
        icon: const Icon(Icons.arrow_back),
        tooltip: 'Back',
        onPressed: () {
          if (context.canPop()) {
            context.pop();
          } else {
            context.go('/admin/requests');
          }
        },
      );
    }

    Widget wrapWithPopScope(Widget child) {
      if (widget.isEmbeddedInSplitView) return child;
      return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          if (context.canPop()) {
            context.pop();
          } else {
            context.go('/admin/requests');
          }
        },
        child: child,
      );
    }

    if (_isLoading) {
      return wrapWithPopScope(
        Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: !widget.isEmbeddedInSplitView,
            leading: widget.isEmbeddedInSplitView ? null : buildBackButton(),
            title: Text(AppLocalizations.of(context)?.requestDetailsTitle ?? 'Request Details'),
          ),
          body: const Center(child: CircularProgressIndicator()),
        ),
      );
    }

    if (_requestData == null) {
      return wrapWithPopScope(
        Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: !widget.isEmbeddedInSplitView,
            leading: widget.isEmbeddedInSplitView ? null : buildBackButton(),
            title: Text(AppLocalizations.of(context)?.requestDetailsTitle ?? 'Request Details'),
          ),
          body: const Center(child: Text('Request not found or has been deleted.')),
        ),
      );
    }

    final data = _requestData!;
    final studentData = (data['studentData'] as Map<String, dynamic>?) ?? {};
    final type = (data['type'] as String? ?? 'registration').toLowerCase();
    final status = (data['status'] as String? ?? 'pending').toLowerCase().trim();
    final isPending = status == 'pending' ||
        status == 'desk_payment_pending' ||
        status == 'payment_pending' ||
        status == 'submitted' ||
        status == 'open' ||
        status.contains('pending');

    final photoUrl = (studentData['photoUrl'] ?? _liveStudent?.photoUrl ?? data['photoUrl'] ?? '').toString();
    final studentName = (studentData['name'] ?? data['studentName'] ?? _liveStudent?.name ?? 'Student').toString();
    final studentPhone = (studentData['phone'] ?? data['studentPhone'] ?? _liveStudent?.phone ?? '').toString();
    final studentEmail = (studentData['email'] ?? _liveStudent?.email ?? data['studentEmail'] ?? '').toString();

    final amountNum = data['amount'] as num?;
    double? amount = amountNum?.toDouble() ??
        (data['proratedFee'] as num?)?.toDouble() ??
        (studentData['proratedFee'] as num?)?.toDouble() ??
        (studentData['amount'] as num?)?.toDouble() ??
        (data['totalPayable'] as num?)?.toDouble() ??
        (data['planPrice'] as num?)?.toDouble() ??
        (studentData['planPrice'] as num?)?.toDouble();

    final origPriceNum = data['originalPrice'] as num?;
    double? origPrice = origPriceNum?.toDouble() ??
        (studentData['originalPrice'] as num?)?.toDouble() ??
        (data['planPrice'] as num?)?.toDouble() ??
        (studentData['planPrice'] as num?)?.toDouble();

    final effectivePlanId = (data['planId'] ?? studentData['planId'])?.toString();
    final effectivePlanName = (data['planName'] ?? studentData['planName'] ?? data['plan'] ?? studentData['plan'])?.toString();
    if (amount == null || amount <= 0) {
      final plans = ref.watch(plansStreamProvider).value ?? [];
      final matchedPlan = plans.where((p) {
        if (effectivePlanId != null && effectivePlanId.isNotEmpty) {
          if (p.id == effectivePlanId || p.id.toLowerCase() == effectivePlanId.toLowerCase() || p.name.toLowerCase() == effectivePlanId.toLowerCase()) {
            return true;
          }
        }
        if (effectivePlanName != null && effectivePlanName.isNotEmpty) {
          if (p.name.toLowerCase() == effectivePlanName.toLowerCase() || p.id.toLowerCase() == effectivePlanName.toLowerCase()) {
            return true;
          }
        }
        return false;
      }).firstOrNull;
      if (matchedPlan != null) {
        final calc = PlanCalculatorService.calculateSmartPlan(plan: matchedPlan);
        amount = calc.proratedPrice;
        origPrice ??= matchedPlan.price;
      } else if (origPrice != null && origPrice > 0) {
        amount = origPrice;
      }
    }
    final paymentMethod = (data['paymentMethod'] ?? data['paymentMode'] ?? data['paymentModeLabel'] ?? '').toString();
    final refNumber = (data['referenceNumber'] ?? '').toString().trim();
    final paymentProofUrl = (data['paymentProofUrl'] ?? '').toString().trim();
    final notes = (data['notes'] ?? studentData['notes'] ?? '').toString().trim();
    final createdAt = _parseDate(data['createdAt']);
    final isDeskCash = status == 'desk_payment_pending' ||
        paymentMethod.toLowerCase().contains('cash') ||
        paymentMethod.toLowerCase().contains('desk') ||
        (data['paymentMode'] ?? '').toString().toLowerCase().contains('cash') ||
        (data['paymentMode'] ?? '').toString().toLowerCase().contains('desk') ||
        (data['paymentModeLabel'] ?? '').toString().toLowerCase().contains('cash') ||
        (data['paymentModeLabel'] ?? '').toString().toLowerCase().contains('desk') ||
        refNumber.toLowerCase().contains('cash') ||
        refNumber.toLowerCase().contains('counter') ||
        refNumber.toLowerCase().contains('reception');

    final isRenewal = type == 'renewal';
    final isRegistration = type == 'registration' || type == 'newregistration';
    final hasRequestedSeat = data['requestedSeatId'] != null ||
        data['requestedSeatLabel'] != null ||
        studentData['seatId'] != null ||
        studentData['requestedSeatLabel'] != null;
    final hasPaymentInfo = amount != null || paymentMethod.isNotEmpty || refNumber.isNotEmpty || paymentProofUrl.isNotEmpty;

    return wrapWithPopScope(
      Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: !widget.isEmbeddedInSplitView,
          title: Text(AppLocalizations.of(context)?.requestDetailsTitle ?? 'Request Details'),
          leading: widget.isEmbeddedInSplitView ? null : buildBackButton(),
          actions: [
            if (widget.isEmbeddedInSplitView)
              IconButton(
                icon: const Icon(Icons.open_in_full_rounded),
                tooltip: 'Open Full Screen',
                onPressed: () => context.push('/admin/requests/${widget.requestId}'),
              ),
            IconButton(
              icon: const Icon(Icons.refresh_rounded),
              tooltip: 'Reload',
              onPressed: _loadRequest,
            ),
          ],
        ),
      body: _isProcessing
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1280),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // 1. Header Profile Banner
                      _buildHeaderBanner(
                        theme: theme,
                        photoUrl: photoUrl,
                        studentName: studentName,
                        studentPhone: studentPhone,
                        studentEmail: studentEmail,
                        status: status,
                        type: type,
                        isDeskCash: isDeskCash,
                        studentId: (_liveStudent?.id ?? data['studentId'])?.toString(),
                      ),
                      const SizedBox(height: 20),

                      if (isRegistration && (status == 'pending' || status == 'desk_payment_pending'))
                        _buildIdentityDuplicateWarning(
                          theme: theme,
                          libraryId: ref.read(currentLibraryIdProvider) ?? '',
                          phone: studentPhone,
                          email: studentEmail,
                          studentData: studentData,
                        ),

                      // Rejection Alert if already rejected
                      if (status == 'rejected' && data['rejectionReason'] != null) ...[
                        _buildRejectionNotice(theme, data['rejectionReason'].toString()),
                        const SizedBox(height: 16),
                      ],

                      // 2. Payment & Verification Ledger Card
                      if (hasPaymentInfo) ...[
                        _buildPaymentLedgerCard(
                          theme: theme,
                          amount: amount,
                          originalPrice: origPrice,
                          paymentMethod: paymentMethod,
                          refNumber: refNumber,
                          paymentProofUrl: paymentProofUrl,
                          isDeskCash: isDeskCash,
                          createdAt: createdAt,
                          onEditPlanAndFee: (status == 'pending' && (isRegistration || isRenewal))
                              ? () => _showEditApplicantDialog(studentData, initialTab: 3)
                              : null,
                        ),
                        const SizedBox(height: 16),
                      ],

                      // 3. Requested Plan & Membership Cycle Card (For Renewals or Registrations)
                      if (isRenewal) ...[
                        _buildRenewalPlanCard(theme: theme, data: data, studentData: studentData),
                        const SizedBox(height: 16),
                      ] else if (isRegistration) ...[
                        _buildRegistrationPlanCard(theme: theme, data: data, studentData: studentData),
                        const SizedBox(height: 16),
                      ],

                      // 4. Student Remarks / Notes
                      if (notes.isNotEmpty) ...[
                        _buildRemarksCard(theme: theme, notes: notes),
                        const SizedBox(height: 16),
                      ],

                      // 5. Seat Change Comparison Card
                      if (type == 'seat_change' || type == 'seatchange') ...[
                        _buildSeatChangeCard(theme: theme, data: data),
                        const SizedBox(height: 16),
                      ],

                      // 6. Profile Update Diff Card
                      if (type == 'profile_update') ...[
                        _buildProfileUpdateCard(theme: theme, data: data),
                        const SizedBox(height: 16),
                      ],

                      // 6.2 Study Vacation / Freeze Details Card
                      if (type == 'freeze') ...[
                        _buildFreezeDetailsCard(theme: theme, data: data),
                        const SizedBox(height: 16),
                      ],

                      // 6.5 Requested Study Desk Allocation Card
                      if (hasRequestedSeat || isRegistration) ...[
                        _buildRequestedSeatCard(
                          theme: theme,
                          data: data,
                          studentData: studentData,
                        ),
                        const SizedBox(height: 16),
                      ],

                      // 7. Complete Applicant Biodata (For Registrations)
                      if (type == 'registration' || type == 'newregistration') ...[
                        _buildApplicantBiodataCard(theme: theme, studentData: studentData),
                        const SizedBox(height: 16),
                      ],

                      // View Created Student Button (if already approved & provisioned)
                      if (data['createdStudentId'] != null) ...[
                        FilledButton.icon(
                          onPressed: () => context.go('/admin/students/${data['createdStudentId']}'),
                          icon: const Icon(Icons.badge_rounded),
                          label: const Text('View Student Profile & Pass'),
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],

                      // 8. Action Buttons (Reject & Approve)
                      if (isPending) ...[
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.red,
                                  side: const BorderSide(color: Colors.red, width: 1.5),
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                ),
                                onPressed: _rejectRequest,
                                icon: const Icon(Icons.close_rounded),
                                label: const Text('Reject Request', style: TextStyle(fontWeight: FontWeight.bold)),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              flex: 2,
                              child: FilledButton.icon(
                                style: FilledButton.styleFrom(
                                  backgroundColor: const Color(0xFF2E7D32),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  elevation: 2,
                                ),
                                onPressed: _approveRequest,
                                icon: const Icon(Icons.check_circle_rounded),
                                label: Text(
                                  isRenewal
                                      ? 'Approve Renewal'
                                      : (type == 'seat_change' || type == 'seatchange'
                                          ? 'Approve Seat Change'
                                          : 'Approve & Activate Pass'),
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                      ],

                      // 9. Reopen Action for Rejected Requests
                      if (data['status'] == 'rejected') ...[
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF1E293B),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: _reopenRequest,
                          icon: const Icon(Icons.refresh_rounded),
                          label: const Text('Reopen Request / Reset to Pending',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ],
                  ),
                ),
              ),
            ),
    ),
  );
}

  Widget _buildHeaderBanner({
    required ThemeData theme,
    required String photoUrl,
    required String studentName,
    required String studentPhone,
    required String studentEmail,
    required String status,
    required String type,
    required bool isDeskCash,
    required String? studentId,
  }) {
    Color badgeBg;
    Color badgeFg;
    String badgeText;

    if (status == 'approved') {
      badgeBg = Colors.green.shade100;
      badgeFg = Colors.green.shade900;
      badgeText = 'APPROVED';
    } else if (status == 'rejected') {
      badgeBg = Colors.red.shade100;
      badgeFg = Colors.red.shade900;
      badgeText = 'REJECTED';
    } else if (isDeskCash) {
      badgeBg = Colors.amber.shade100;
      badgeFg = Colors.amber.shade900;
      badgeText = 'DESK CASH PENDING';
    } else {
      badgeBg = Colors.orange.shade100;
      badgeFg = Colors.orange.shade900;
      badgeText = 'PENDING VERIFICATION';
    }

    final typeLabel = type == 'renewal'
        ? 'Membership Renewal'
        : (type == 'seat_change' || type == 'seatchange'
            ? 'Seat Relocation'
            : (type == 'freeze'
                ? 'Study Vacation / Freeze'
                : (type == 'due_payment'
                    ? 'Outstanding Fee Payment'
                    : (type == 'profile_update' ? 'Profile Update' : 'New Registration'))));

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              if (photoUrl.isNotEmpty) {
                ImageService.showImageViewer(
                  context,
                  imageUrl: photoUrl,
                  title: '$studentName Photo',
                );
              }
            },
            child: Stack(
              children: [
                CircleAvatar(
                  radius: 46,
                  backgroundColor: theme.colorScheme.primaryContainer,
                  backgroundImage: photoUrl.isNotEmpty ? ImageService.getImageProvider(photoUrl) : null,
                  child: photoUrl.isEmpty
                      ? Icon(Icons.person, size: 48, color: theme.colorScheme.onPrimaryContainer)
                      : null,
                ),
                if (photoUrl.isNotEmpty)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        shape: BoxShape.circle,
                        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
                      ),
                      child: Icon(Icons.zoom_in_rounded, size: 16, color: theme.colorScheme.primary),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            studentName,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: theme.brightness == Brightness.dark ? theme.colorScheme.surfaceContainerHighest : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: theme.brightness == Brightness.dark ? Colors.white12 : const Color(0xFFCBD5E1), width: 0.8),
                ),
                child: Text(
                  typeLabel.toUpperCase(),
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  badgeText,
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: badgeFg),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Quick Action Bar
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              if (studentPhone.isNotEmpty)
                ActionChip(
                  avatar: const Icon(Icons.call_rounded, size: 16, color: Colors.green),
                  label: Text(studentPhone),
                  onPressed: () {
                    ExternalLinkHelper.dialPhone(context, phone: studentPhone);
                  },
                ),
              if (studentPhone.isNotEmpty)
                ActionChip(
                  avatar: const Icon(Icons.chat_rounded, size: 16, color: Color(0xFF25D366)),
                  label: const Text('WhatsApp'),
                  onPressed: () {
                    final libName = ref.read(currentLibraryProvider).value?.name.trim();
                    final safeLib = (libName != null && libName.isNotEmpty) ? libName : 'Study Library';
                    ExternalLinkHelper.openWhatsApp(
                      context,
                      phone: studentPhone,
                      message:
                          'Hello $studentName, this is regarding your $safeLib $typeLabel request.',
                    );
                  },
                ),
              if (studentId != null && studentId.isNotEmpty)
                ActionChip(
                  avatar: const Icon(Icons.person_outline_rounded, size: 16),
                  label: const Text('View Profile'),
                  onPressed: () => context.go('/admin/students/$studentId'),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildIdentityDuplicateWarning({
    required ThemeData theme,
    required String libraryId,
    required String phone,
    required String email,
    required Map<String, dynamic> studentData,
  }) {
    final govId = (studentData['govIdNumber'] ?? studentData['aadhaarNumber'] ?? '').toString();
    return FutureBuilder<List<DuplicateScanResult>>(
      future: DuplicateDetectionService.scanAdminDuplicates(
        libraryId: libraryId,
        phone: phone,
        email: email,
        govIdNumber: govId,
      ),
      builder: (context, snap) {
        final matches = (snap.data ?? const <DuplicateScanResult>[])
            .where((m) => m.existingStudent != null)
            .toList();
        if (matches.isEmpty) return const SizedBox.shrink();

        final seenIds = <String>{};
        final uniqueMatches = <DuplicateScanResult>[];
        for (final m in matches) {
          if (seenIds.add(m.existingStudent!.id)) {
            uniqueMatches.add(m);
          }
        }

        final hasHighRisk = uniqueMatches.any((m) {
          final s = m.existingStudent!;
          return s.membershipStatus == MembershipStatus.blocked || (s.pendingDueBalance ?? 0) > 0;
        });
        final accentColor = hasHighRisk ? Colors.red : const Color(0xFFD97706);

        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: accentColor.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: accentColor.withValues(alpha: 0.4)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    hasHighRisk ? Icons.gpp_maybe_rounded : Icons.history_rounded,
                    color: accentColor,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      hasHighRisk
                          ? 'Prior Record / Defaulter Match Detected'
                          : 'Returning / Existing Student Match',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 13.5,
                        color: accentColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ...uniqueMatches.map((m) {
                final s = m.existingStudent!;
                final due = s.pendingDueBalance ?? 0;
                final dueText = due > 0 ? ' • Pending Due ₹${due.toStringAsFixed(0)}' : '';
                return Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${s.name} (${s.membershipStatus.name.toUpperCase()})$dueText • matched by ${m.field}',
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.push('/admin/students/${s.id}', extra: s),
                        style: TextButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                          foregroundColor: accentColor,
                        ),
                        child: const Text('View Record', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRejectionNotice(ThemeData theme, String reason) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.error_outline_rounded, color: Colors.red, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Application Update • Note from Reception',
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red, fontSize: 13),
                ),
                const SizedBox(height: 2),
                Text(
                  reason,
                  style: TextStyle(fontSize: 13, color: Colors.red.shade900),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentLedgerCard({
    required ThemeData theme,
    required double? amount,
    required double? originalPrice,
    required String paymentMethod,
    required String refNumber,
    required String paymentProofUrl,
    required bool isDeskCash,
    required DateTime? createdAt,
    VoidCallback? onEditPlanAndFee,
  }) {
    String? formattedAmount = amount != null ? NumberFormat('#,##,###').format(amount) : null;
    String? formattedOriginal = originalPrice != null ? NumberFormat('#,##,###').format(originalPrice) : null;
    final hasDiscount = originalPrice != null && amount != null && originalPrice > amount;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.receipt_long_rounded, color: Colors.green, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Payment & Verification Ledger',
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Financial transaction records submitted by student',
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ),
                if (onEditPlanAndFee != null)
                  TextButton.icon(
                    onPressed: onEditPlanAndFee,
                    icon: const Icon(Icons.edit_rounded, size: 15),
                    label: const Text('Edit Plan/Fee', style: TextStyle(fontSize: 12)),
                    style: TextButton.styleFrom(visualDensity: VisualDensity.compact),
                  ),
              ],
            ),
            const Divider(height: 24),

            // Desk Cash Alert Banner
            if (isDeskCash) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.amber.withValues(alpha: 0.4)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.payments_rounded, color: Colors.amber.shade900, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Desk Payment — Physical Cash Verification Required',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.amber.shade900,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'The student opted to deposit cash at the reception desk. Please confirm the physical cash is received in hand before clicking "Approve".',
                            style: TextStyle(fontSize: 12, color: Colors.amber.shade900),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
            ],

            // Amount Box
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 12,
                runSpacing: 8,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total Payable Amount',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.grey),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          if (formattedAmount != null)
                            Text(
                              '₹$formattedAmount',
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w900,
                                color: Color(0xFF1B5E20),
                              ),
                            )
                          else ...[
                            Text(
                              'Plan Not Selected',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: Colors.orange.shade900,
                              ),
                            ),
                            if (onEditPlanAndFee != null) ...[
                              const SizedBox(width: 10),
                              FilledButton.tonalIcon(
                                onPressed: onEditPlanAndFee,
                                icon: const Icon(Icons.add_circle_outline_rounded, size: 16),
                                label: const Text('Assign Plan & Fee', style: TextStyle(fontSize: 12)),
                                style: FilledButton.styleFrom(visualDensity: VisualDensity.compact),
                              ),
                            ],
                          ],
                          if (hasDiscount && formattedOriginal != null) ...[
                            const SizedBox(width: 8),
                            Text(
                              '₹$formattedOriginal',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.green.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                'Save ₹${(originalPrice - amount).toInt()}',
                                style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.green),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                  // Payment Mode Pill
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: isDeskCash
                          ? Colors.amber.shade50
                          : (paymentMethod.toLowerCase().contains('bank') ? Colors.blue.shade50 : Colors.purple.shade50),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isDeskCash
                            ? Colors.amber.shade300
                            : (paymentMethod.toLowerCase().contains('bank') ? Colors.blue.shade300 : Colors.purple.shade300),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isDeskCash
                              ? Icons.money_rounded
                              : (paymentMethod.toLowerCase().contains('bank')
                                  ? Icons.account_balance_rounded
                                  : Icons.qr_code_2_rounded),
                          size: 16,
                          color: isDeskCash
                              ? Colors.amber.shade900
                              : (paymentMethod.toLowerCase().contains('bank') ? Colors.blue.shade900 : Colors.purple.shade900),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          isDeskCash
                              ? 'CASH AT RECEPTION'
                              : (paymentMethod.toLowerCase().contains('bank')
                                  ? 'BANK TRANSFER'
                                  : (paymentMethod.isNotEmpty ? paymentMethod.toUpperCase() : 'UPI')),
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: isDeskCash
                                ? Colors.amber.shade900
                                : (paymentMethod.toLowerCase().contains('bank') ? Colors.blue.shade900 : Colors.purple.shade900),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // UTR / Reference Row (hidden for physical Desk Cash payments)
            if (refNumber.isNotEmpty && !isDeskCash) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.tag_rounded, size: 18, color: Colors.blueGrey),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'UTR / TRANSACTION REFERENCE',
                            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey),
                          ),
                          SelectableText(
                            refNumber,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              fontFamily: 'monospace',
                              letterSpacing: 0.8,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.copy_rounded, size: 18),
                      tooltip: 'Copy UTR Number',
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: refNumber));
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('UTR $refNumber copied to clipboard!'),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              FutureBuilder<PaymentModel?>(
                future: PaymentRepository().findDuplicateUtr(
                  ref.read(currentLibraryIdProvider) ?? '',
                  refNumber,
                ),
                builder: (context, snap) {
                  final dup = snap.data;
                  if (dup == null) return const SizedBox.shrink();
                  final dupDate = DateFormat('dd MMM yyyy').format(dup.date);
                  return Container(
                    margin: const EdgeInsets.only(top: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.red.withValues(alpha: 0.4)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.warning_amber_rounded, color: Colors.red, size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Duplicate UTR Alert: "$refNumber" already recorded on $dupDate (₹${dup.amount.toStringAsFixed(0)}).',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 14),
            ],

            // Payment Proof Screenshot Thumbnail
            if (paymentProofUrl.isNotEmpty) ...[
              const Text(
                'Payment Receipt Screenshot:',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              InkWell(
                onTap: () {
                  ImageService.showImageViewer(
                    context,
                    imageUrl: paymentProofUrl,
                    title: 'Payment Proof Screenshot',
                  );
                },
                child: Container(
                  height: 130,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey.shade300),
                    color: Colors.black12,
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: SizedBox(
                          width: double.infinity,
                          height: double.infinity,
                          child: ImageService.buildImageWidget(
                            paymentProofUrl,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.zoom_in_rounded, color: Colors.white, size: 16),
                            SizedBox(width: 4),
                            Text(
                              'Tap to View Full Payment Receipt',
                              style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
            ],

            // Submission Timestamp
            if (createdAt != null)
              Row(
                children: [
                  Icon(Icons.access_time_rounded, size: 14, color: Colors.grey.shade600),
                  const SizedBox(width: 6),
                  Text(
                    'Submitted on ${_formatDate(createdAt, withTime: true)}',
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildRenewalPlanCard({
    required ThemeData theme,
    required Map<String, dynamic> data,
    required Map<String, dynamic> studentData,
  }) {
    final status = (data['status'] ?? 'pending').toString();
    final planName = (data['requestedPlanName'] ?? data['planName'] ?? 'Plan Not Selected').toString();
    final cycleStart = _parseDate(data['cycleStartDate']);
    final cycleEnd = _parseDate(data['cycleEndDate']);
    final isAdvance = data['isAdvanceRenewal'] == true;
    final keepSeat = data['keepSeat'] == true;

    final durationDays = (cycleStart != null && cycleEnd != null)
        ? cycleEnd.difference(cycleStart).inDays
        : null;

    final liveExpiry = _liveStudent?.planEndDate;
    final daysRemaining = _liveStudent?.daysRemaining;
    final isExpired = _liveStudent?.isExpired ?? (daysRemaining != null && daysRemaining < 0);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.autorenew_rounded, color: Colors.blue, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Requested Plan & Membership Cycle',
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Extension schedule & seat allocation preference',
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ),
                if (status == 'pending' || status == 'approved')
                  OutlinedButton.icon(
                    onPressed: () => _showEditApplicantDialog(studentData, initialTab: 3),
                    icon: const Icon(Icons.edit_calendar_rounded, size: 15),
                    label: const Text('Edit Dates & Fee'),
                    style: OutlinedButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ),
              ],
            ),
            const Divider(height: 24),

            _buildRow('Requested Plan', planName, isBold: true),
            if (cycleStart != null && cycleEnd != null)
              _buildRow(
                'Validity Cycle',
                '${_formatDate(cycleStart)}  →  ${_formatDate(cycleEnd)}${durationDays != null ? " ($durationDays Days)" : ""}',
                color: const Color(0xFF1565C0),
                isBold: true,
              ),
            if (durationDays != null && durationDays > 30)
              Builder(
                builder: (context) {
                  final rawBase = (data['originalAmount'] ?? data['amount'] ?? 0);
                  final basePrice = rawBase is num ? rawBase.toDouble() : double.tryParse(rawBase.toString()) ?? 0.0;
                  final baseDays = (durationDays >= 360)
                      ? 365
                      : (durationDays >= 175)
                          ? 180
                          : (durationDays >= 85)
                              ? 90
                              : 30;
                  final extraDays = durationDays - baseDays;
                  if (extraDays <= 0 || basePrice <= 0) return const SizedBox.shrink();
                  final perDay = basePrice / baseDays;
                  final extraCost = (perDay * extraDays).roundToDouble();
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.amber.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.amber.withValues(alpha: 0.45)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Extra Days Per-Day Breakdown',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Base ($baseDays days): ₹${basePrice.toStringAsFixed(0)}  •  +$extraDays extra day(s) × ₹${perDay.toStringAsFixed(2)}/day = +₹${extraCost.toStringAsFixed(0)}',
                          style: const TextStyle(fontSize: 12),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Suggested Fair Total: ₹${(basePrice + extraCost).toStringAsFixed(0)} (admin can keep fixed or adjust via Edit Dates & Fee)',
                          style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  );
                },
              ),
            _buildRow(
              'Renewal Mode',
              isAdvance
                  ? '🔄 Advance Renewal (Extends continuously after current expiry)'
                  : '⚡ Immediate Activation (Starts today)',
            ),
            _buildRow(
              'Desk Assignment',
              keepSeat
                  ? () {
                      final resolvedDesk = SeatHelper.formatDeskLabel(
                        seatId: data['currentSeatId']?.toString(),
                        rawLabel: _liveSeatLabel ?? data['currentSeatLabel']?.toString(),
                      );
                      final prefix = _liveSeatLabel != null ? '🪑 Retain Current Desk' : '🪑 Reclaim Previous Desk';
                      return resolvedDesk.isNotEmpty ? '$prefix ($resolvedDesk)' : prefix;
                    }()
                  : '🔄 Request New Desk / Open Seating',
            ),

            // Live Student Membership Comparison Box
            if (_liveStudent != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.history_rounded, size: 16, color: Colors.blueGrey),
                        const SizedBox(width: 6),
                        const Text(
                          'Current Active Membership Details:',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        if (liveExpiry != null)
                          () {
                            final isGraceNow = _liveStudent!.membershipStatus == MembershipStatus.grace;
                            final isPast = isExpired || (daysRemaining ?? 0) < 0;
                            final Color badgeBg = isGraceNow
                                ? Colors.amber.shade100
                                : (isPast
                                    ? Colors.red.shade100
                                    : (daysRemaining == 0 ? Colors.orange.shade100 : Colors.green.shade100));
                            final Color badgeFg = isGraceNow
                                ? Colors.amber.shade900
                                : (isPast
                                    ? Colors.red.shade900
                                    : (daysRemaining == 0 ? Colors.orange.shade900 : Colors.green.shade900));
                            final String badgeText = isGraceNow
                                ? 'GRACE PERIOD'
                                : (isPast
                                    ? 'EXPIRED (${(daysRemaining != null ? daysRemaining.abs() : liveExpiry.difference(DateTime.now()).inDays.abs())}d ago)'
                                    : (daysRemaining == 0 ? 'EXPIRES TODAY' : 'ACTIVE (${daysRemaining}d left)'));
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: badgeBg,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                badgeText,
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: badgeFg,
                                ),
                              ),
                            );
                          }(),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _buildCompactRow('Current Plan', _currentPlanName ?? 'Study Plan'),
                    _buildCompactRow('Current Expiry', _formatDate(liveExpiry)),
                    _buildCompactRow(
                      'Assigned Desk',
                      _liveSeatLabel != null
                          ? '${SeatHelper.formatDeskLabel(seatId: _liveSeatLabel!, rawLabel: _liveSeatLabel)}${_liveSectionName != null ? " ($_liveSectionName)" : ""}'
                          : 'Unassigned',
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildRegistrationPlanCard({
    required ThemeData theme,
    required Map<String, dynamic> data,
    required Map<String, dynamic> studentData,
  }) {
    final planName = (data['planName'] ?? studentData['planName'] ?? 'Study Plan').toString();
    final planId = (data['planId'] ?? studentData['planId'])?.toString();

    double? proratedFee = (data['proratedFee'] as num?)?.toDouble() ??
        (studentData['proratedFee'] as num?)?.toDouble();
    double? fullPlanPrice = (data['planPrice'] as num?)?.toDouble() ??
        (studentData['planPrice'] as num?)?.toDouble();
    int? daysRemaining = (data['daysRemaining'] as num?)?.toInt() ??
        (studentData['daysRemaining'] as num?)?.toInt();
    final cycleStartStr = (data['cycleStartDate'] ?? studentData['cycleStartDate']) as String?;
    final cycleEndStr = (data['cycleEndDate'] ?? studentData['cycleEndDate']) as String?;
    DateTime? cycleStart = cycleStartStr != null ? DateTime.tryParse(cycleStartStr) : null;
    DateTime? cycleEnd = cycleEndStr != null ? DateTime.tryParse(cycleEndStr) : null;

    if ((proratedFee == null || fullPlanPrice == null) && planId != null && planId.isNotEmpty) {
      final plans = ref.watch(plansStreamProvider).value ?? [];
      final matchedPlan = plans.where((p) => p.id == planId).firstOrNull;
      if (matchedPlan != null) {
        final calc = PlanCalculatorService.calculateSmartPlan(plan: matchedPlan);
        proratedFee ??= calc.proratedPrice;
        fullPlanPrice ??= matchedPlan.price;
        daysRemaining ??= calc.daysRemaining;
        cycleStart ??= calc.startDate;
        cycleEnd ??= calc.endDate;
      }
    }

    final isProrated = proratedFee != null && fullPlanPrice != null && proratedFee < fullPlanPrice;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.primary.withValues(alpha: 0.4), width: 1.2),
      ),
      color: theme.colorScheme.primaryContainer.withValues(alpha: 0.18),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.point_of_sale_rounded, color: theme.colorScheme.primary, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Requested Study Pass & Fee',
                      maxLines: 1,
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                if (proratedFee != null) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF16A34A).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFF16A34A).withValues(alpha: 0.4)),
                    ),
                    child: Text(
                      '₹${proratedFee.toStringAsFixed(0)} Due',
                      style: const TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF16A34A), fontSize: 13),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Prorated calendar cycle fee payable upon student arrival',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
            const Divider(height: 24),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Selected Plan', style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                      const SizedBox(height: 2),
                      Text(
                        planName,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                    ],
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () => _showChangePlanDialog(data, studentData),
                  icon: const Icon(Icons.swap_horiz_rounded, size: 15),
                  label: const FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text('Change Plan', maxLines: 1),
                  ),
                  style: OutlinedButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    foregroundColor: theme.colorScheme.primary,
                    side: BorderSide(color: theme.colorScheme.primary.withValues(alpha: 0.35)),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            if (fullPlanPrice != null)
              _buildRow('Standard Monthly Rate', '₹${fullPlanPrice.toStringAsFixed(0)} / month'),
            if (cycleStart != null && cycleEnd != null)
              _buildRow(
                'Current Billing Cycle',
                '${_formatDate(cycleStart)}  →  ${_formatDate(cycleEnd)}${daysRemaining != null ? " ($daysRemaining Days Remaining)" : ""}',
                color: const Color(0xFF1565C0),
                isBold: true,
              ),
            _buildRow(
              'Amount Payable at Reception',
              '₹${(proratedFee ?? fullPlanPrice ?? 0).toStringAsFixed(0)} ${isProrated ? "(Fair Pro-rata applied)" : "(Full Month)"}',
              color: const Color(0xFF16A34A),
              isBold: true,
            ),
            _buildRow(
              'Payment Settlement',
              '🏢 Front Desk (Collect via Cash or UPI when activating admission)',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRemarksCard({required ThemeData theme, required String notes}) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.format_quote_rounded, color: Colors.orange, size: 20),
                ),
                const SizedBox(width: 10),
                Text(
                  'Student Remarks & Special Requests',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3)),
              ),
              child: Text(
                notes,
                style: const TextStyle(fontSize: 13, height: 1.45),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSeatChangeCard({required ThemeData theme, required Map<String, dynamic> data}) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.teal.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.airline_seat_recline_extra_rounded, color: Colors.teal, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Requested Seat Relocation',
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Member desk swap request',
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            _buildRow(
              'Current Seat',
              '${SeatHelper.formatDeskLabel(seatId: data['currentSeatId'] as String?, rawLabel: data['currentSeatLabel'] as String?)} (${data['currentSectionName'] ?? "Current Section"})',
            ),
            _buildRow(
              'Target Seat',
              '${SeatHelper.formatDeskLabel(seatId: data['targetSeatId'] as String?, rawLabel: data['targetSeatLabel'] as String?)} (${data['targetSectionName'] ?? "Target Section"})',
              color: Colors.green,
              isBold: true,
            ),
            if (data['reason'] != null && data['reason'].toString().isNotEmpty)
              _buildRow('Reason for Shift', data['reason'].toString()),
            if (data['studentGender'] != null)
              _buildRow('Student Gender', data['studentGender'].toString().toUpperCase()),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileUpdateCard({required ThemeData theme, required Map<String, dynamic> data}) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.indigo.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.manage_accounts_rounded, color: Colors.indigo, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Requested Profile Updates',
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Compare existing student record with proposed values',
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Builder(builder: (context) {
              final cur = (data['currentData'] as Map?) ?? {};
              final prop = (data['proposedData'] as Map?) ?? {};
              final sId = (data['studentId'] ?? '').toString();
              final liveStudent = sId.isNotEmpty
                  ? (ref.watch(studentsStreamProvider).value ?? []).where((s) => s.id == sId).firstOrNull
                  : null;
              final liveMap = liveStudent?.toJson();
              dynamic liveOrSnap(String key, [String? altStudentKey]) =>
                  liveMap?[altStudentKey ?? key] ?? liveMap?[key] ?? cur[key];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDiffRow('Father / Guardian Name', liveOrSnap('fatherName'), prop['fatherName']),
                  _buildDiffRow('Blood Group', liveOrSnap('bloodGroup'), prop['bloodGroup']),
                  _buildDiffRow('Email Address', liveOrSnap('email'), prop['email']),
                  _buildDiffRow('Emergency Contact', liveOrSnap('emergencyContact'), prop['emergencyContact']),
                  _buildDiffRow('Residential Address', liveOrSnap('address'), prop['address']),
                  _buildDiffRow('Pincode', liveOrSnap('pincode'), prop['pincode']),
                  _buildDiffRow('Target Exam / Goal', liveOrSnap('prep', 'targetExamName'), prop['prep']),
                  _buildDiffRow('College / Institution', liveOrSnap('college'), prop['college']),
                  _buildDiffRow('Course', liveOrSnap('course'), prop['course']),
                  _buildDiffRow('Year / Semester', liveOrSnap('year'), prop['year']),
                  _buildDiffRow('Roll / Enroll No.', liveOrSnap('rollNumber'), prop['rollNumber']),
                  if (prop['customFields'] is Map) ...[
                    ...(prop['customFields'] as Map)
                        .entries
                        .where((e) => !_isInternalKey(e.key.toString()))
                        .map((e) {
                      final liveCustom = liveStudent?.customFields;
                      final curMap = cur['customFields'] as Map?;
                      final curVal = liveCustom?[e.key] ?? curMap?[e.key];
                      final fieldsList = ref.watch(formConfigStreamProvider).value ?? [];
                      final label = FormConfigService.getFieldLabel(fieldsList, e.key.toString(), _formatFieldKey(e.key.toString()));
                      return _buildDiffRow(label, curVal, e.value);
                    }),
                  ],
                ],
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildFreezeDetailsCard({required ThemeData theme, required Map<String, dynamic> data}) {
    final freezeStart = data['freezeStartDate'] != null ? DateTime.tryParse(data['freezeStartDate'].toString()) : null;
    final freezeEnd = data['freezeEndDate'] != null ? DateTime.tryParse(data['freezeEndDate'].toString()) : null;
    final projEnd = data['projectedEndDate'] != null ? DateTime.tryParse(data['projectedEndDate'].toString()) : null;
    final currentEnd = data['currentPlanEndDate'] != null ? DateTime.tryParse(data['currentPlanEndDate'].toString()) : null;
    final freezeDays = data['freezeDays'] ?? 0;
    final reason = data['reason']?.toString() ?? 'None provided';
    final fmt = DateFormat('dd MMM yyyy');

    return Card(
      elevation: 0,
      color: Colors.blue.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.blue.shade300.withValues(alpha: 0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.ac_unit_rounded, color: Colors.blue, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Requested Study Vacation / Freeze',
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Temporary pause to extend membership validity',
                        style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: Colors.blue.shade700, borderRadius: BorderRadius.circular(12)),
                  child: Text('$freezeDays Days', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                ),
              ],
            ),
            const Divider(height: 24),
            if (freezeStart != null && freezeEnd != null)
              _buildDiffRow(
                'Vacation Period',
                null,
                '${fmt.format(freezeStart)} – ${fmt.format(freezeEnd)}',
              ),
            if (currentEnd != null) ...[
              const SizedBox(height: 8),
              _buildDiffRow(
                'Current Expiry',
                null,
                fmt.format(currentEnd),
              ),
            ],
            if (projEnd != null) ...[
              const SizedBox(height: 8),
              _buildDiffRow(
                'Projected Extended Expiry',
                null,
                fmt.format(projEnd),
              ),
            ],
            const SizedBox(height: 8),
            _buildDiffRow(
              'Student Reason',
              null,
              reason,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRequestedSeatCard({
    required ThemeData theme,
    required Map<String, dynamic> data,
    required Map<String, dynamic> studentData,
  }) {
    final seatLabel = (data['requestedSeatLabel'] ??
            studentData['requestedSeatLabel'] ??
            data['requestedSeatId'] ??
            studentData['seatId'] ??
            '')
        .toString();
    final sectionName = (data['requestedSectionName'] ??
            studentData['requestedSectionName'] ??
            'Main Hall')
        .toString();
    final isAuto = seatLabel.toLowerCase().contains('auto') || seatLabel.isEmpty;
    final reqStatus = (data['status'] ?? '').toString().toLowerCase().trim();
    final isApproved = reqStatus == 'approved';
    final isRejected = reqStatus == 'rejected';

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isAuto
                        ? Colors.amber.withValues(alpha: 0.12)
                        : Colors.purple.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    isAuto ? Icons.bolt_rounded : Icons.event_seat_rounded,
                    color: isAuto ? Colors.amber.shade900 : Colors.purple,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Requested Study Desk',
                      maxLines: 1,
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton.icon(
                  onPressed: () => _showChangeDeskSheet(data, studentData),
                  icon: const Icon(Icons.edit_location_alt_rounded, size: 14),
                  label: const FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text('Change Desk', maxLines: 1),
                  ),
                  style: OutlinedButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    foregroundColor: theme.colorScheme.primary,
                    side: BorderSide(color: theme.colorScheme.primary.withValues(alpha: 0.35)),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              isAuto
                  ? 'Student opted for auto-assignment by library staff'
                  : 'Desk preference selected on interactive map',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
            const Divider(height: 24),
            if (isAuto) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.amber.shade300, width: 0.8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.bolt_rounded, color: Colors.amber, size: 22),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            '⚡ Auto-Assign Desk',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Approving will let you allocate any currently vacant desk in $sectionName.',
                            style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ] else ...[
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF8B5CF6), Color(0xFF6D28D9)],
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.stars_rounded, color: Colors.white, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          SeatHelper.formatDeskLabel(rawLabel: seatLabel),
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.green.shade300, width: 0.8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.meeting_room_outlined, size: 16, color: Color(0xFF15803D)),
                        const SizedBox(width: 6),
                        Text(
                          sectionName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: Color(0xFF15803D),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (!isApproved &&
                  !isRejected &&
                  (_isRequestedSeatOccupied ||
                      _isRequestedSeatHeldByOther ||
                      _competingApplicantNames.isNotEmpty))
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: (_isRequestedSeatOccupied ? Colors.red : Colors.amber).withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: _isRequestedSeatOccupied ? Colors.red.shade300 : Colors.amber.shade400,
                      width: 1.2,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.warning_amber_rounded,
                            color: _isRequestedSeatOccupied ? Colors.red : Colors.amber.shade800,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _isRequestedSeatOccupied
                                  ? 'Desk Collision Alert: ${SeatHelper.formatDeskLabel(rawLabel: seatLabel)} is Occupied!'
                                  : 'Desk Hold / Multiple Requests: ${SeatHelper.formatDeskLabel(rawLabel: seatLabel)}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: _isRequestedSeatOccupied ? Colors.red : Colors.amber.shade900,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      if (_isRequestedSeatOccupied)
                        Text(
                          'This desk is currently allocated to ${_occupyingStudentName ?? "another enrolled student"}. Approving now will create an allocation conflict.',
                          style: TextStyle(fontSize: 12, color: Colors.red.shade900),
                        ),
                      if (_isRequestedSeatHeldByOther)
                        Text(
                          'Currently held under an active lock by ${_holdingCandidateName ?? "another applicant"}${_holdingCandidateId != null ? " ($_holdingCandidateId)" : ""}.',
                          style: TextStyle(fontSize: 12, color: Colors.amber.shade900),
                        ),
                      if (_competingApplicantNames.isNotEmpty)
                        Text(
                          'Competing pending applications (${_competingApplicantNames.length}): ${_competingApplicantNames.join(", ")}.',
                          style: TextStyle(fontSize: 12, color: Colors.amber.shade900),
                        ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () => _showChangeDeskSheet(data, studentData),
                            icon: const Icon(Icons.swap_horiz_rounded, size: 16),
                            label: const Text('Pick Another Desk'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: theme.colorScheme.primary,
                              foregroundColor: theme.colorScheme.onPrimary,
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                            ),
                          ),
                          OutlinedButton.icon(
                            onPressed: () => _switchToAutoAssign(data, studentData),
                            icon: const Icon(Icons.bolt_rounded, size: 16),
                            label: const Text('Switch to Auto-Assign'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.red.shade700,
                              side: BorderSide(color: Colors.red.shade300),
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              else if (!isApproved && !isRejected && _isRequestedSeatHoldExpired)
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.amber.shade400),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.timer_off_outlined, size: 16, color: Colors.amber.shade900),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              'Hold Expired — Re-Hold Seat: 24h registration hold expired; this desk is currently unheld.',
                              style: TextStyle(fontSize: 12, color: Colors.amber.shade900, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        onPressed: _isProcessing ? null : () => _reHoldRequestedSeat(data, studentData),
                        icon: const Icon(Icons.lock_clock_rounded, size: 15),
                        label: const Text('Re-Hold Seat (24h)'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.amber.shade900,
                          side: BorderSide(color: Colors.amber.shade600),
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                )
              else
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.check_circle_outline_rounded, size: 14, color: Colors.blue),
                      SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Ready to Allocate: Tapping "Approve" will automatically assign this desk to the student profile.',
                          style: TextStyle(fontSize: 11.5, color: Colors.blue, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatDob(dynamic raw) {
    if (raw == null) return '';
    final s = raw.toString().trim();
    if (s.isEmpty) return '';
    try {
      final dt = DateTime.tryParse(s);
      if (dt != null && dt.year >= 1920 && dt.year <= DateTime.now().year) {
        return DateFormat('dd MMM yyyy').format(dt);
      }
      if (RegExp(r'^\d{1,2}[/\-.]\d{1,2}[/\-.]\d{4}$').hasMatch(s)) {
        final sep = s.contains('/') ? '/' : (s.contains('-') ? '-' : '.');
        final parts = s.split(sep);
        final day = int.tryParse(parts[0]);
        final month = int.tryParse(parts[1]);
        final year = int.tryParse(parts[2]);
        if (day != null && month != null && year != null) {
          if (month >= 1 && month <= 12 && day >= 1 && day <= 31 && year >= 1920 && year <= DateTime.now().year) {
            return DateFormat('dd MMM yyyy').format(DateTime(year, month, day));
          }
        }
      }
    } catch (e) { if (kDebugMode) debugPrint('[request_detail_screen] note: $e'); }
    return ''; // Discard strings that do not represent valid calendar dates
  }

  Future<void> _showChangePlanDialog(Map<String, dynamic> data, Map<String, dynamic> studentData) async {
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    if (libraryId.isEmpty) return;

    final plans = ref.read(plansStreamProvider).value ?? [];
    if (plans.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No active membership plans found in library.')),
      );
      return;
    }

    final currentPlanId = (studentData['planId'] ?? data['planId'])?.toString();
    final theme = Theme.of(context);
    final now = DateTime.now();
    final daysInMonth = DateTime(now.year, now.month + 1, 0).day;
    final daysRemaining = daysInMonth - now.day + 1;

    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.swap_horiz_rounded, color: theme.colorScheme.primary, size: 22),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Text('Change Study Plan & Shift', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
        content: SizedBox(
          width: math.min(MediaQuery.of(context).size.width - 32, 480),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select a new plan. Pro-rata desk fee will be automatically calculated for the remaining $daysRemaining days of this month.',
                style: const TextStyle(fontSize: 12.5, color: Colors.grey),
              ),
              const SizedBox(height: 14),
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 380),
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: plans.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, i) {
                    final plan = plans[i];
                    final isSelected = plan.id == currentPlanId;
                    final double rawProrated = plan.price * (daysRemaining / daysInMonth);
                    final double proratedFee = ((rawProrated / 10).ceil() * 10).toDouble();

                    return InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () async {
                        final scaffoldMessenger = ScaffoldMessenger.of(context);
                        Navigator.pop(ctx);
                        setState(() => _isProcessing = true);
                        try {
                          final updatedStudentData = Map<String, dynamic>.from(studentData);
                          updatedStudentData['planId'] = plan.id;
                          updatedStudentData['planName'] = plan.name;
                          updatedStudentData['planPrice'] = plan.price;
                          updatedStudentData['proratedFee'] = proratedFee;
                          updatedStudentData['isProrated'] = true;

                          await FirebaseFirestore.instance
                              .collection('libraries')
                              .doc(libraryId)
                              .collection('requests')
                              .doc(widget.requestId)
                              .set({
                            'planId': plan.id,
                            'planName': plan.name,
                            'planPrice': plan.price,
                            'originalPrice': plan.price,
                            'proratedFee': proratedFee,
                            'amount': proratedFee,
                            'studentData': updatedStudentData,
                            'updatedAt': FieldValue.serverTimestamp(),
                          }, SetOptions(merge: true));

                          if (mounted) {
                            await _loadRequest();
                            scaffoldMessenger.showSnackBar(
                              SnackBar(
                                content: Text('Plan changed to "${plan.name}" (₹${proratedFee.toStringAsFixed(0)} due at desk).'),
                                backgroundColor: const Color(0xFF16A34A),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          }
                        } catch (e) {
                          if (mounted) {
                            scaffoldMessenger.showSnackBar(
                              SnackBar(
                                content: Text(AppErrorFormatter.toUserFriendly(e, actionContext: 'request')),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        } finally {
                          if (mounted) setState(() => _isProcessing = false);
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? theme.colorScheme.primaryContainer.withValues(alpha: 0.5)
                              : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected ? theme.colorScheme.primary : theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
                            width: isSelected ? 1.5 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                              color: isSelected ? theme.colorScheme.primary : Colors.grey,
                              size: 20,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    plan.name,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                      color: isSelected ? theme.colorScheme.primary : null,
                                    ),
                                  ),
                                  Text(
                                    'Standard: ₹${plan.price.toStringAsFixed(0)}/mo',
                                    style: TextStyle(fontSize: 11.5, color: Colors.grey.shade600),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFF16A34A).withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '₹${proratedFee.toStringAsFixed(0)} Pro-rata',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12.5,
                                  color: Color(0xFF16A34A),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
        ],
      ),
    );
  }

  Future<void> _showChangeDeskSheet(Map<String, dynamic> data, Map<String, dynamic> studentData) async {
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    if (libraryId.isEmpty) return;

    final sections = ref.read(sectionsProvider).value ?? [];
    if (sections.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No hall sections configured in library.')),
      );
      return;
    }

    final currentSeatId = (studentData['seatId'] ?? data['requestedSeatId'])?.toString();

    await showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (sheetCtx) {
        return DefaultTabController(
          length: sections.length,
          child: DraggableScrollableSheet(
            initialChildSize: 0.65,
            minChildSize: 0.4,
            maxChildSize: 0.85,
            expand: false,
            builder: (context, scrollCtrl) {
              return Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 8, bottom: 4),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2)),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                    child: Row(
                      children: [
                        const Icon(Icons.chair_alt_rounded, color: Colors.purple, size: 22),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text('Assign Available Desk', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                        ),
                        FilledButton.tonalIcon(
                          icon: const Icon(Icons.bolt_rounded, size: 16),
                          label: const Text('Auto-Assign'),
                          onPressed: () async {
                            Navigator.pop(sheetCtx);
                            await _saveDeskAssignment(
                              seatId: null,
                              seatLabel: 'Auto-Assign',
                              sectionId: sections.first.id,
                              sectionName: sections.first.name,
                              studentData: studentData,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  TabBar(
                    isScrollable: sections.length > 2,
                    tabs: sections.map((s) => Tab(text: s.name)).toList(),
                  ),
                  Expanded(
                    child: TabBarView(
                      children: sections.map((sec) {
                        return Consumer(
                          builder: (context, ref, _) {
                            final seatsAsync = ref.watch(seatsProvider(sec.id));
                            return seatsAsync.when(
                              data: (seats) {
                                final available = seats.where((s) => s.status == SeatStatus.available).toList()
                                  ..sort(SeatHelper.compareSeats);
                                if (available.isEmpty) {
                                  return Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(24),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(Icons.event_seat_rounded, size: 48, color: Colors.grey.shade400),
                                          const SizedBox(height: 8),
                                          Text('No available seats in ${sec.name}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                        ],
                                      ),
                                    ),
                                  );
                                }

                                return GridView.builder(
                                  controller: scrollCtrl,
                                  scrollCacheExtent: const ScrollCacheExtent.pixels(600),
                                  padding: const EdgeInsets.all(16),
                                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                                    maxCrossAxisExtent: 80,
                                    mainAxisSpacing: 10,
                                    crossAxisSpacing: 10,
                                    childAspectRatio: 1.0,
                                  ),
                                  itemCount: available.length,
                                  itemBuilder: (gridCtx, idx) {
                                    final seat = available[idx];
                                    final isChosen = currentSeatId == seat.id;

                                    return InkWell(
                                      borderRadius: BorderRadius.circular(12),
                                      onTap: () async {
                                        Navigator.pop(sheetCtx);
                                        await _saveDeskAssignment(
                                          seatId: seat.id,
                                          seatLabel: seat.label,
                                          sectionId: sec.id,
                                          sectionName: sec.name,
                                          studentData: studentData,
                                        );
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: isChosen ? Colors.purple : const Color(0xFFD1FAE5),
                                          borderRadius: BorderRadius.circular(12),
                                          border: Border.all(
                                            color: isChosen ? Colors.purple : const Color(0xFF10B981),
                                            width: isChosen ? 2 : 1,
                                          ),
                                        ),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.chair_rounded,
                                              size: 20,
                                              color: isChosen ? Colors.white : const Color(0xFF065F46),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              '#${seat.label}',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 12,
                                                color: isChosen ? Colors.white : const Color(0xFF065F46),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              loading: () => const Center(child: CircularProgressIndicator()),
                              error: (e, _) => Center(child: Text(AppErrorFormatter.toUserFriendly(e), textAlign: TextAlign.center)),
                            );
                          },
                        );
                      }).toList(),
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  Future<void> _saveDeskAssignment({
    required String? seatId,
    required String seatLabel,
    required String sectionId,
    required String sectionName,
    required Map<String, dynamic> studentData,
  }) async {
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    if (libraryId.isEmpty) return;

    setState(() => _isProcessing = true);
    try {
      final updatedStudentData = Map<String, dynamic>.from(studentData);
      updatedStudentData['seatId'] = seatId;
      updatedStudentData['requestedSeatLabel'] = seatLabel;
      updatedStudentData['sectionId'] = sectionId;
      updatedStudentData['requestedSectionName'] = sectionName;

      await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('requests')
          .doc(widget.requestId)
          .set({
        'requestedSeatId': seatId,
        'requestedSeatLabel': seatLabel,
        'requestedSectionId': sectionId,
        'requestedSectionName': sectionName,
        'studentData': updatedStudentData,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      if (mounted) {
        await _loadRequest();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(seatId != null
                  ? 'Desk assigned to Seat #$seatLabel ($sectionName).'
                  : 'Desk assignment set to Auto-Assign.'),
              backgroundColor: const Color(0xFF1E293B),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'request');
      }
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  Future<void> _reHoldRequestedSeat(Map<String, dynamic> data, Map<String, dynamic> studentData) async {
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    final target = _extractTargetDesk(data);
    final seatId = target.seatId;
    final sectionId = target.sectionId;
    if (libraryId.isEmpty || seatId == null || seatId.isEmpty || sectionId == null || sectionId.isEmpty) {
      return;
    }

    setState(() => _isProcessing = true);
    try {
      final candidateId = target.applicantUid.isNotEmpty
          ? target.applicantUid
          : (target.studentId.isNotEmpty ? target.studentId : widget.requestId);
      final candidateName = (studentData['name'] ?? data['studentName'] ?? 'Applicant').toString().trim();
      await ref.read(seatRepositoryProvider).softLockSeat(
        libraryId: libraryId,
        sectionId: sectionId,
        seatId: seatId,
        candidateId: candidateId,
        candidateName: candidateName.isNotEmpty ? candidateName : 'Applicant',
        duration: const Duration(hours: 24),
      );
      if (mounted) {
        setState(() => _isRequestedSeatHoldExpired = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('24h desk hold re-acquired successfully!'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'seat');
      }
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  Future<void> _switchToAutoAssign(Map<String, dynamic> data, Map<String, dynamic> studentData) async {
    final sections = ref.read(sectionsProvider).value ?? [];
    final firstSec = sections.isNotEmpty ? sections.first : null;
    await _saveDeskAssignment(
      seatId: null,
      seatLabel: 'Auto-Assign',
      sectionId: firstSec?.id ?? '',
      sectionName: firstSec?.name ?? 'Main Hall',
      studentData: studentData,
    );
  }

  Future<void> _showEditApplicantDialog(
    Map<String, dynamic> studentData, {
    int initialTab = 0,
  }) async {
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    if (libraryId.isEmpty) return;

    // Personal & Contact Controllers
    final nameCtrl = TextEditingController(text: (studentData['name'] ?? _requestData?['studentName'] ?? '').toString());
    final fatherCtrl = TextEditingController(text: (studentData['fatherName'] ?? '').toString());
    final phoneCtrl = TextEditingController(text: (studentData['phone'] ?? _requestData?['studentPhone'] ?? '').toString());
    final emailCtrl = TextEditingController(text: (studentData['email'] ?? _requestData?['studentEmail'] ?? '').toString());
    final dobCtrl = TextEditingController(text: _formatDob(studentData['dob']));
    final addressCtrl = TextEditingController(text: (studentData['address'] ?? '').toString());
    final pincodeCtrl = TextEditingController(text: (studentData['pincode'] ?? '').toString());
    final emergencyCtrl = TextEditingController(text: (studentData['emergencyContact'] ?? '').toString());

    // Education & Goals Controllers
    final collegeCtrl = TextEditingController(text: (studentData['college'] ?? '').toString());
    final courseCtrl = TextEditingController(text: (studentData['course'] ?? '').toString());
    final yearCtrl = TextEditingController(text: (studentData['year'] ?? '').toString());
    final rollNoCtrl = TextEditingController(text: (studentData['rollNumber'] ?? '').toString());
    final examTargetCtrl = TextEditingController(text: (studentData['examTarget'] ?? '').toString());

    // Identity & Gov ID
    final govIdCtrl = TextEditingController(text: (studentData['govIdNumber'] ?? '').toString());

    String rawGender = (studentData['gender'] ?? 'male').toString().toLowerCase();
    String selectedGender = rawGender.contains('female') ? 'female' : (rawGender.contains('other') ? 'other' : 'male');
    String rawGovIdType = (studentData['govIdType'] ?? 'pan').toString().toLowerCase();
    String selectedGovIdType = ['aadhaar', 'pan', 'driving_license', 'voter_id', 'passport', 'other'].contains(rawGovIdType)
        ? rawGovIdType
        : 'pan';
    String? selectedBloodGroup = studentData['bloodGroup']?.toString();
    DateTime? pickedDob;

    // Document image states
    String? currentFrontUrl = (studentData['govIdImageUrl'] ?? studentData['govIdFrontUrl'] ?? _requestData?['govIdImageUrl'])?.toString();
    String? currentBackUrl = (studentData['govIdBackImageUrl'] ?? studentData['govIdBackUrl'] ?? _requestData?['govIdBackImageUrl'])?.toString();
    String? currentPhotoUrl = (studentData['photoUrl'] ?? _requestData?['photoUrl'])?.toString();

    bool isUploadingPhoto = false;
    bool isUploadingFront = false;
    bool isUploadingBack = false;

    // Plan, Dates, Seat & Fee states
    final activePlans = (ref.read(plansStreamProvider).value ?? []).where((p) => p.isActive).toList();
    String? selectedPlanId = (studentData['planId'] ?? _requestData?['planId'])?.toString();
    if (selectedPlanId != null && selectedPlanId.isEmpty) selectedPlanId = null;
    final customPlanNameCtrl = TextEditingController(
      text: (studentData['customPlanName'] ?? _requestData?['planName'] ?? '').toString(),
    );
    DateTime editStartDate = StudentModel.parseDateStatic(
          studentData['planStartDate'] ?? _requestData?['planStartDate'] ?? studentData['admissionDate'],
        ) ??
        DateTime.now();
    DateTime editEndDate = StudentModel.parseDateStatic(
          studentData['planEndDate'] ?? _requestData?['planEndDate'],
        ) ??
        editStartDate.add(const Duration(days: 30));

    final initialAmount = (studentData['amount'] ?? studentData['proratedFee'] ?? _requestData?['amount']) as num?;
    final amountCtrl = TextEditingController(
      text: initialAmount != null ? initialAmount.toDouble().toStringAsFixed(0) : '',
    );
    final discountCtrl = TextEditingController(
      text: ((_requestData?['discountAmount'] as num?)?.toDouble() ?? 0) > 0
          ? (_requestData!['discountAmount'] as num).toDouble().toStringAsFixed(0)
          : '',
    );
    String selectedPaymentMethod = (_requestData?['paymentMethod'] ?? 'Cash').toString();
    if (!['Cash', 'UPI', 'Bank Transfer', 'Card'].contains(selectedPaymentMethod)) {
      selectedPaymentMethod = 'Cash';
    }

    String? editSeatId = (_requestData?['requestedSeatId'] ?? studentData['seatId'])?.toString();
    String editSeatLabel = (_requestData?['requestedSeatLabel'] ?? studentData['seatLabel'] ?? 'Auto-Assign').toString();
    String? editSectionId = (_requestData?['requestedSectionId'] ?? studentData['sectionId'])?.toString();
    final allSeats = ref.read(allSeatsProvider);
    final availableOrCurrentSeats = allSeats.where((s) => !s.isOccupied || s.id == editSeatId).toList();

    // Dynamic Custom Fields controllers
    final rawCustomFields = studentData['customFields'] is Map
        ? Map<String, dynamic>.from(studentData['customFields'] as Map)
        : <String, dynamic>{};
    final Map<String, TextEditingController> customFieldCtrls = {
      for (final entry in rawCustomFields.entries)
        if (!_isInternalKey(entry.key.toString()))
          entry.key.toString(): TextEditingController(text: (entry.value ?? '').toString()),
    };

    final theme = Theme.of(context);

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => DefaultTabController(
          length: 4,
          initialIndex: initialTab.clamp(0, 3),
          child: AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            contentPadding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            title: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.manage_accounts_rounded, color: theme.colorScheme.primary, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Applicant Verification Studio',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Review & correct any fields, replace blurry documents or capture student photo.',
                        style: TextStyle(fontSize: 11.5, color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded, size: 20),
                  onPressed: () => Navigator.of(ctx).pop(),
                  tooltip: 'Close',
                ),
              ],
            ),
            content: SizedBox(
              width: math.min(MediaQuery.of(context).size.width - 32, 580),
              height: 540,
              child: Column(
                children: [
                  TabBar(
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    labelColor: theme.colorScheme.primary,
                    unselectedLabelColor: Colors.grey.shade600,
                    indicatorColor: theme.colorScheme.primary,
                    indicatorSize: TabBarIndicatorSize.tab,
                    tabs: const [
                      Tab(icon: Icon(Icons.person_rounded, size: 18), text: 'Personal & Contact'),
                      Tab(icon: Icon(Icons.school_rounded, size: 18), text: 'Education & Goals'),
                      Tab(icon: Icon(Icons.badge_rounded, size: 18), text: 'Gov ID & Photos'),
                      Tab(icon: Icon(Icons.event_note_rounded, size: 18), text: 'Plan, Dates & Seat'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: TabBarView(
                      children: [
                        // TAB 1: Personal & Contact
                        SingleChildScrollView(
                          padding: const EdgeInsets.only(top: 8, right: 4),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextField(
                                controller: nameCtrl,
                                decoration: const InputDecoration(
                                  labelText: 'Full Name *',
                                  prefixIcon: Icon(Icons.person_outline_rounded),
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                ),
                              ),
                              const SizedBox(height: 12),
                              TextField(
                                controller: fatherCtrl,
                                decoration: const InputDecoration(
                                  labelText: 'Father / Guardian Name',
                                  prefixIcon: Icon(Icons.family_restroom_rounded),
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: DropdownButtonFormField<String>(
                                      initialValue: selectedGender,
                                      decoration: const InputDecoration(
                                        labelText: 'Gender *',
                                        prefixIcon: Icon(Icons.people_outline_rounded),
                                        border: OutlineInputBorder(),
                                        isDense: true,
                                      ),
                                      items: const [
                                        DropdownMenuItem(value: 'male', child: Text('Male')),
                                        DropdownMenuItem(value: 'female', child: Text('Female')),
                                        DropdownMenuItem(value: 'other', child: Text('Other')),
                                      ],
                                      onChanged: (v) {
                                        if (v != null) setDialogState(() => selectedGender = v);
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: DropdownButtonFormField<String>(
                                      initialValue: ['A+', 'B+', 'O+', 'AB+', 'A-', 'B-', 'O-', 'AB-'].contains(selectedBloodGroup)
                                          ? selectedBloodGroup
                                          : null,
                                      decoration: const InputDecoration(
                                        labelText: 'Blood Group',
                                        prefixIcon: Icon(Icons.water_drop_outlined),
                                        border: OutlineInputBorder(),
                                        isDense: true,
                                      ),
                                      hint: const Text('Select'),
                                      items: const [
                                        DropdownMenuItem(value: 'A+', child: Text('A+')),
                                        DropdownMenuItem(value: 'B+', child: Text('B+')),
                                        DropdownMenuItem(value: 'O+', child: Text('O+')),
                                        DropdownMenuItem(value: 'AB+', child: Text('AB+')),
                                        DropdownMenuItem(value: 'A-', child: Text('A-')),
                                        DropdownMenuItem(value: 'B-', child: Text('B-')),
                                        DropdownMenuItem(value: 'O-', child: Text('O-')),
                                        DropdownMenuItem(value: 'AB-', child: Text('AB-')),
                                      ],
                                      onChanged: (v) => setDialogState(() => selectedBloodGroup = v),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              GestureDetector(
                                onTap: () async {
                                  final now = DateTime.now();
                                  final initial = pickedDob ?? DateTime.tryParse(studentData['dob']?.toString() ?? '') ?? DateTime(2000, 1, 1);
                                  final selected = await showDatePicker(
                                    context: ctx,
                                    initialDate: initial.isBefore(now) ? initial : DateTime(2000, 1, 1),
                                    firstDate: DateTime(1940),
                                    lastDate: now,
                                  );
                                  if (selected != null) {
                                    setDialogState(() {
                                      pickedDob = selected;
                                      dobCtrl.text = DateFormat('dd MMM yyyy').format(selected);
                                    });
                                  }
                                },
                                child: AbsorbPointer(
                                  child: TextField(
                                    controller: dobCtrl,
                                    decoration: const InputDecoration(
                                      labelText: 'Date of Birth',
                                      prefixIcon: Icon(Icons.cake_rounded),
                                      suffixIcon: Icon(Icons.calendar_today_rounded, size: 18),
                                      border: OutlineInputBorder(),
                                      isDense: true,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextField(
                                      controller: phoneCtrl,
                                      keyboardType: TextInputType.phone,
                                      decoration: const InputDecoration(
                                        labelText: 'Mobile Phone *',
                                        prefixIcon: Icon(Icons.phone_outlined),
                                        border: OutlineInputBorder(),
                                        isDense: true,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: TextField(
                                      controller: emergencyCtrl,
                                      keyboardType: TextInputType.phone,
                                      decoration: const InputDecoration(
                                        labelText: 'Emergency Contact',
                                        prefixIcon: Icon(Icons.contact_phone_outlined),
                                        border: OutlineInputBorder(),
                                        isDense: true,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              TextField(
                                controller: emailCtrl,
                                keyboardType: TextInputType.emailAddress,
                                decoration: const InputDecoration(
                                  labelText: 'Email Address',
                                  prefixIcon: Icon(Icons.email_outlined),
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: TextField(
                                      controller: addressCtrl,
                                      decoration: const InputDecoration(
                                        labelText: 'Residential Address',
                                        prefixIcon: Icon(Icons.home_outlined),
                                        border: OutlineInputBorder(),
                                        isDense: true,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    flex: 1,
                                    child: TextField(
                                      controller: pincodeCtrl,
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                        labelText: 'Pincode',
                                        prefixIcon: Icon(Icons.pin_drop_outlined),
                                        border: OutlineInputBorder(),
                                        isDense: true,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // TAB 2: Education & Goals
                        SingleChildScrollView(
                          padding: const EdgeInsets.only(top: 8, right: 4),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextField(
                                controller: collegeCtrl,
                                decoration: const InputDecoration(
                                  labelText: 'College / Institute Name',
                                  prefixIcon: Icon(Icons.account_balance_outlined),
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: TextField(
                                      controller: courseCtrl,
                                      decoration: const InputDecoration(
                                        labelText: 'Course / Degree',
                                        prefixIcon: Icon(Icons.menu_book_rounded),
                                        border: OutlineInputBorder(),
                                        isDense: true,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    flex: 1,
                                    child: TextField(
                                      controller: yearCtrl,
                                      decoration: const InputDecoration(
                                        labelText: 'Year / Semester',
                                        prefixIcon: Icon(Icons.calendar_month_outlined),
                                        border: OutlineInputBorder(),
                                        isDense: true,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              TextField(
                                controller: rollNoCtrl,
                                decoration: const InputDecoration(
                                  labelText: 'Roll / Enrollment Number',
                                  prefixIcon: Icon(Icons.numbers_rounded),
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                ),
                              ),
                              const SizedBox(height: 12),
                              TextField(
                                controller: examTargetCtrl,
                                decoration: const InputDecoration(
                                  labelText: 'Target Exam / Competitive Goal',
                                  prefixIcon: Icon(Icons.flag_outlined),
                                  hintText: 'e.g. UPSC, MPSC, NEET, JEE, CA, Banking...',
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // TAB 3: Gov ID & Photos
                        SingleChildScrollView(
                          padding: const EdgeInsets.only(top: 8, right: 4),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  SizedBox(
                                    width: 150,
                                    child: DropdownButtonFormField<String>(
                                      initialValue: selectedGovIdType,
                                      decoration: const InputDecoration(
                                        labelText: 'Gov ID Type',
                                        border: OutlineInputBorder(),
                                        isDense: true,
                                      ),
                                      items: const [
                                        DropdownMenuItem(value: 'aadhaar', child: Text('Aadhaar')),
                                        DropdownMenuItem(value: 'pan', child: Text('PAN Card')),
                                        DropdownMenuItem(value: 'driving_license', child: Text('License')),
                                        DropdownMenuItem(value: 'voter_id', child: Text('Voter ID')),
                                        DropdownMenuItem(value: 'passport', child: Text('Passport')),
                                        DropdownMenuItem(value: 'other', child: Text('Other')),
                                      ],
                                      onChanged: (v) {
                                        if (v != null) setDialogState(() => selectedGovIdType = v);
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: TextField(
                                      controller: govIdCtrl,
                                      textCapitalization: TextCapitalization.characters,
                                      decoration: const InputDecoration(
                                        labelText: 'Gov ID Number',
                                        prefixIcon: Icon(Icons.badge_outlined),
                                        border: OutlineInputBorder(),
                                        isDense: true,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),

                              // Student Photo Section
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
                                ),
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 28,
                                      backgroundColor: theme.colorScheme.primaryContainer,
                                      backgroundImage: currentPhotoUrl != null && currentPhotoUrl!.isNotEmpty
                                          ? ImageService.getImageProvider(currentPhotoUrl!)
                                          : null,
                                      child: isUploadingPhoto
                                          ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                                          : (currentPhotoUrl == null || currentPhotoUrl!.isEmpty
                                              ? const Icon(Icons.person_rounded, size: 28)
                                              : null),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text('Student Profile Photo', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                          Text(
                                            currentPhotoUrl != null && currentPhotoUrl!.isNotEmpty
                                                ? 'Photo attached to student pass'
                                                : 'No photo uploaded yet',
                                            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                                          ),
                                        ],
                                      ),
                                    ),
                                    FilledButton.tonalIcon(
                                      onPressed: isUploadingPhoto
                                          ? null
                                          : () async {
                                              setDialogState(() => isUploadingPhoto = true);
                                              try {
                                                final url = await ImageService.pickAndUploadImage(
                                                  context: ctx,
                                                  folder: 'student_photos',
                                                  canRemove: currentPhotoUrl != null && currentPhotoUrl!.isNotEmpty,
                                                );
                                                setDialogState(() => currentPhotoUrl = url);
                                              } catch (e) {
                                                if (ctx.mounted) {
                                                  ScaffoldMessenger.of(ctx).showSnackBar(
                                                    SnackBar(content: Text(AppErrorFormatter.toUserFriendly(e))),
                                                  );
                                                }
                                              } finally {
                                                setDialogState(() => isUploadingPhoto = false);
                                              }
                                            },
                                      icon: const Icon(Icons.camera_alt_rounded, size: 16),
                                      label: Text(currentPhotoUrl != null && currentPhotoUrl!.isNotEmpty ? 'Change' : 'Upload'),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 12),

                              // Gov ID Front Section
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 60,
                                      height: 48,
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade200,
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(color: Colors.grey.shade400),
                                        image: (currentFrontUrl != null && currentFrontUrl!.isNotEmpty && ImageService.getImageProvider(currentFrontUrl!) != null)
                                            ? DecorationImage(
                                                image: ImageService.getImageProvider(currentFrontUrl!)!,
                                                fit: BoxFit.cover,
                                              )
                                            : null,
                                      ),
                                      child: isUploadingFront
                                          ? const Center(child: SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)))
                                          : (currentFrontUrl == null || currentFrontUrl!.isEmpty
                                              ? const Icon(Icons.credit_card_rounded, color: Colors.grey)
                                              : null),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text('Gov ID Front Side', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                          Text(
                                            currentFrontUrl != null && currentFrontUrl!.isNotEmpty ? 'Document verified & uploaded' : 'Missing front proof',
                                            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                                          ),
                                        ],
                                      ),
                                    ),
                                    OutlinedButton.icon(
                                      onPressed: isUploadingFront
                                          ? null
                                          : () async {
                                              setDialogState(() => isUploadingFront = true);
                                              try {
                                                final url = await ImageService.pickAndUploadImage(
                                                  context: ctx,
                                                  folder: 'requests_gov_ids',
                                                  canRemove: currentFrontUrl != null && currentFrontUrl!.isNotEmpty,
                                                );
                                                setDialogState(() => currentFrontUrl = url);
                                              } catch (e) {
                                                if (ctx.mounted) {
                                                  ScaffoldMessenger.of(ctx).showSnackBar(
                                                    SnackBar(content: Text(AppErrorFormatter.toUserFriendly(e))),
                                                  );
                                                }
                                              } finally {
                                                setDialogState(() => isUploadingFront = false);
                                              }
                                            },
                                      icon: const Icon(Icons.upload_file_rounded, size: 16),
                                      label: Text(currentFrontUrl != null && currentFrontUrl!.isNotEmpty ? 'Replace' : 'Upload'),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 12),

                              // Gov ID Back Section
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 60,
                                      height: 48,
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade200,
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(color: Colors.grey.shade400),
                                        image: (currentBackUrl != null && currentBackUrl!.isNotEmpty && ImageService.getImageProvider(currentBackUrl!) != null)
                                            ? DecorationImage(
                                                image: ImageService.getImageProvider(currentBackUrl!)!,
                                                fit: BoxFit.cover,
                                              )
                                            : null,
                                      ),
                                      child: isUploadingBack
                                          ? const Center(child: SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)))
                                          : (currentBackUrl == null || currentBackUrl!.isEmpty
                                              ? const Icon(Icons.flip_to_back_rounded, color: Colors.grey)
                                              : null),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text('Gov ID Back / Address Side', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                          Text(
                                            currentBackUrl != null && currentBackUrl!.isNotEmpty ? 'Address proof attached' : 'Optional back side',
                                            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                                          ),
                                        ],
                                      ),
                                    ),
                                    OutlinedButton.icon(
                                      onPressed: isUploadingBack
                                          ? null
                                          : () async {
                                              setDialogState(() => isUploadingBack = true);
                                              try {
                                                final url = await ImageService.pickAndUploadImage(
                                                  context: ctx,
                                                  folder: 'requests_gov_ids',
                                                  canRemove: currentBackUrl != null && currentBackUrl!.isNotEmpty,
                                                );
                                                setDialogState(() => currentBackUrl = url);
                                              } catch (e) {
                                                if (ctx.mounted) {
                                                  ScaffoldMessenger.of(ctx).showSnackBar(
                                                    SnackBar(content: Text(AppErrorFormatter.toUserFriendly(e))),
                                                  );
                                                }
                                              } finally {
                                                setDialogState(() => isUploadingBack = false);
                                              }
                                            },
                                      icon: const Icon(Icons.upload_file_rounded, size: 16),
                                      label: Text(currentBackUrl != null && currentBackUrl!.isNotEmpty ? 'Replace' : 'Upload'),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // TAB 4: Plan, Dates, Seat, Fee & Custom Fields
                        SingleChildScrollView(
                          padding: const EdgeInsets.only(top: 8, right: 4),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              DropdownButtonFormField<String>(
                                initialValue: activePlans.any((p) => p.id == selectedPlanId)
                                    ? selectedPlanId
                                    : (selectedPlanId == '__custom__' ? '__custom__' : null),
                                decoration: const InputDecoration(
                                  labelText: 'Study Plan *',
                                  prefixIcon: Icon(Icons.card_membership_rounded),
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                ),
                                items: [
                                  ...activePlans.map((p) => DropdownMenuItem(
                                        value: p.id,
                                        child: Text('${p.displayName} (₹${p.price.toInt()})'),
                                      )),
                                  const DropdownMenuItem(
                                    value: '__custom__',
                                    child: Text('Custom Plan / Manual Fee'),
                                  ),
                                ],
                                onChanged: (val) {
                                  if (val == null) return;
                                  setDialogState(() {
                                    selectedPlanId = val;
                                    final matched = activePlans.where((p) => p.id == val).firstOrNull;
                                    if (matched != null) {
                                      final calc = PlanCalculatorService.calculateSmartPlan(
                                        plan: matched,
                                        fromDate: editStartDate,
                                      );
                                      editEndDate = calc.endDate;
                                      final disc = double.tryParse(discountCtrl.text.trim()) ?? 0;
                                      final netFee = (calc.proratedPrice - disc).clamp(0, double.infinity);
                                      amountCtrl.text = netFee.toStringAsFixed(0);
                                      customPlanNameCtrl.text = matched.name;
                                    }
                                  });
                                },
                              ),
                              if (selectedPlanId == '__custom__') ...[
                                const SizedBox(height: 10),
                                TextField(
                                  controller: customPlanNameCtrl,
                                  decoration: const InputDecoration(
                                    labelText: 'Custom Plan Name',
                                    border: OutlineInputBorder(),
                                    isDense: true,
                                  ),
                                ),
                              ],
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      onTap: () async {
                                        final picked = await showDatePicker(
                                          context: ctx,
                                          initialDate: editStartDate,
                                          firstDate: DateTime(2020),
                                          lastDate: DateTime(2035),
                                        );
                                        if (picked != null) {
                                          setDialogState(() {
                                            editStartDate = picked;
                                            final matched = activePlans.where((p) => p.id == selectedPlanId).firstOrNull;
                                            if (matched != null) {
                                              final calc = PlanCalculatorService.calculateSmartPlan(
                                                plan: matched,
                                                fromDate: editStartDate,
                                              );
                                              editEndDate = calc.endDate;
                                              final disc = double.tryParse(discountCtrl.text.trim()) ?? 0;
                                              amountCtrl.text = (calc.proratedPrice - disc).clamp(0, double.infinity).toStringAsFixed(0);
                                            }
                                          });
                                        }
                                      },
                                      child: InputDecorator(
                                        decoration: const InputDecoration(
                                          labelText: 'Start Date',
                                          prefixIcon: Icon(Icons.calendar_today_rounded, size: 16),
                                          border: OutlineInputBorder(),
                                          isDense: true,
                                        ),
                                        child: Text(DateFormat('dd MMM yyyy').format(editStartDate)),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: InkWell(
                                      onTap: () async {
                                        final picked = await showDatePicker(
                                          context: ctx,
                                          initialDate: editEndDate.isBefore(editStartDate) ? editStartDate : editEndDate,
                                          firstDate: editStartDate,
                                          lastDate: DateTime(2035),
                                        );
                                        if (picked != null) {
                                          setDialogState(() => editEndDate = picked);
                                        }
                                      },
                                      child: InputDecorator(
                                        decoration: const InputDecoration(
                                          labelText: 'End Date',
                                          prefixIcon: Icon(Icons.event_available_rounded, size: 16),
                                          border: OutlineInputBorder(),
                                          isDense: true,
                                        ),
                                        child: Text(DateFormat('dd MMM yyyy').format(editEndDate)),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextField(
                                      controller: amountCtrl,
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                        labelText: 'Payable Amount (₹) *',
                                        prefixIcon: Icon(Icons.currency_rupee_rounded, size: 18),
                                        border: OutlineInputBorder(),
                                        isDense: true,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: TextField(
                                      controller: discountCtrl,
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                        labelText: 'Discount (₹)',
                                        prefixIcon: Icon(Icons.discount_outlined, size: 18),
                                        border: OutlineInputBorder(),
                                        isDense: true,
                                      ),
                                      onChanged: (val) {
                                        final matched = activePlans.where((p) => p.id == selectedPlanId).firstOrNull;
                                        if (matched != null) {
                                          final calc = PlanCalculatorService.calculateSmartPlan(
                                            plan: matched,
                                            fromDate: editStartDate,
                                          );
                                          final disc = double.tryParse(val.trim()) ?? 0;
                                          amountCtrl.text = (calc.proratedPrice - disc).clamp(0, double.infinity).toStringAsFixed(0);
                                        }
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: DropdownButtonFormField<String>(
                                      initialValue: selectedPaymentMethod,
                                      decoration: const InputDecoration(
                                        labelText: 'Payment Mode',
                                        border: OutlineInputBorder(),
                                        isDense: true,
                                      ),
                                      items: const [
                                        DropdownMenuItem(value: 'Cash', child: Text('Cash at Desk')),
                                        DropdownMenuItem(value: 'UPI', child: Text('UPI')),
                                        DropdownMenuItem(value: 'Bank Transfer', child: Text('Bank Transfer')),
                                        DropdownMenuItem(value: 'Card', child: Text('Card')),
                                      ],
                                      onChanged: (v) {
                                        if (v != null) setDialogState(() => selectedPaymentMethod = v);
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: DropdownButtonFormField<String>(
                                      initialValue: (editSeatId != null && availableOrCurrentSeats.any((s) => s.id == editSeatId))
                                          ? editSeatId
                                          : '__auto__',
                                      decoration: const InputDecoration(
                                        labelText: 'Assigned Desk',
                                        border: OutlineInputBorder(),
                                        isDense: true,
                                      ),
                                      items: [
                                        const DropdownMenuItem(value: '__auto__', child: Text('Auto-Assign')),
                                        ...availableOrCurrentSeats.map((s) => DropdownMenuItem(
                                              value: s.id,
                                              child: Text(SeatHelper.formatDeskLabel(rawLabel: s.label)),
                                            )),
                                      ],
                                      onChanged: (v) {
                                        setDialogState(() {
                                          if (v == null || v == '__auto__') {
                                            editSeatId = null;
                                            editSeatLabel = 'Auto-Assign';
                                            editSectionId = null;
                                          } else {
                                            final s = availableOrCurrentSeats.where((x) => x.id == v).firstOrNull;
                                            editSeatId = v;
                                            editSeatLabel = s?.label ?? v;
                                            editSectionId = s?.sectionId;
                                          }
                                        });
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              if (customFieldCtrls.isNotEmpty) ...[
                                const SizedBox(height: 16),
                                const Text(
                                  'Custom Form Fields',
                                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                ),
                                const SizedBox(height: 8),
                                ...customFieldCtrls.entries.map((e) => Padding(
                                      padding: const EdgeInsets.only(bottom: 10),
                                      child: TextField(
                                        controller: e.value,
                                        decoration: InputDecoration(
                                          labelText: _formatFieldKey(e.key),
                                          border: const OutlineInputBorder(),
                                          isDense: true,
                                        ),
                                      ),
                                    )),
                              ],
                            ],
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
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('Cancel'),
              ),
              FilledButton.icon(
                onPressed: () async {
                  final newName = nameCtrl.text.trim();
                  final newFather = fatherCtrl.text.trim();
                  final newPhone = phoneCtrl.text.trim();
                  final newEmail = emailCtrl.text.trim();
                  final newAddress = addressCtrl.text.trim();
                  final newPincode = pincodeCtrl.text.trim();
                  final newEmergency = emergencyCtrl.text.trim();
                  final newCollege = collegeCtrl.text.trim();
                  final newCourse = courseCtrl.text.trim();
                  final newYear = yearCtrl.text.trim();
                  final newRollNo = rollNoCtrl.text.trim();
                  final newExamTarget = examTargetCtrl.text.trim();
                  final newGovId = govIdCtrl.text.trim().toUpperCase();
                  final newDob = pickedDob != null
                      ? pickedDob!.toIso8601String()
                      : (studentData['dob']?.toString() ?? dobCtrl.text.trim());

                  if (newName.isEmpty) {
                    ScaffoldMessenger.of(ctx).showSnackBar(
                      const SnackBar(content: Text('Full Name cannot be empty')),
                    );
                    return;
                  }

                  if (newPhone.isEmpty) {
                    ScaffoldMessenger.of(ctx).showSnackBar(
                      const SnackBar(content: Text('Mobile Phone cannot be empty')),
                    );
                    return;
                  }

                  Navigator.of(ctx).pop();

                  try {
                    final updatedStudentData = Map<String, dynamic>.from(studentData);
                    updatedStudentData['name'] = newName;
                    updatedStudentData['fatherName'] = newFather;
                    updatedStudentData['gender'] = selectedGender;
                    updatedStudentData['dob'] = newDob;
                    if (selectedBloodGroup != null) updatedStudentData['bloodGroup'] = selectedBloodGroup;
                    updatedStudentData['phone'] = newPhone;
                    updatedStudentData['email'] = newEmail;
                    updatedStudentData['address'] = newAddress;
                    updatedStudentData['pincode'] = newPincode;
                    updatedStudentData['emergencyContact'] = newEmergency;
                    updatedStudentData['college'] = newCollege;
                    updatedStudentData['course'] = newCourse;
                    updatedStudentData['year'] = newYear;
                    updatedStudentData['rollNumber'] = newRollNo;
                    updatedStudentData['examTarget'] = newExamTarget;
                    updatedStudentData['govIdType'] = selectedGovIdType;
                    updatedStudentData['govIdNumber'] = newGovId;
                    if (currentFrontUrl != null) updatedStudentData['govIdImageUrl'] = currentFrontUrl;
                    if (currentBackUrl != null) updatedStudentData['govIdBackImageUrl'] = currentBackUrl;
                    if (currentPhotoUrl != null) updatedStudentData['photoUrl'] = currentPhotoUrl;

                    final matchedPlan = activePlans.where((p) => p.id == selectedPlanId).firstOrNull;
                    final resolvedPlanName = matchedPlan?.name ??
                        (customPlanNameCtrl.text.trim().isNotEmpty
                            ? customPlanNameCtrl.text.trim()
                            : (updatedStudentData['planName'] ?? _requestData?['planName'] ?? '').toString());
                    final parsedAmount = double.tryParse(amountCtrl.text.trim());
                    final parsedDiscount = double.tryParse(discountCtrl.text.trim()) ?? 0;

                    if (selectedPlanId != null && selectedPlanId != '__custom__') {
                      updatedStudentData['planId'] = selectedPlanId;
                    }
                    if (resolvedPlanName.isNotEmpty) {
                      updatedStudentData['planName'] = resolvedPlanName;
                      if (selectedPlanId == '__custom__') {
                        updatedStudentData['customPlanName'] = resolvedPlanName;
                      }
                    }
                    updatedStudentData['planStartDate'] = editStartDate.toIso8601String();
                    updatedStudentData['planEndDate'] = editEndDate.toIso8601String();
                    if (parsedAmount != null) {
                      updatedStudentData['amount'] = parsedAmount;
                      updatedStudentData['proratedFee'] = parsedAmount;
                    }
                    if (editSeatId != null) {
                      updatedStudentData['seatId'] = editSeatId;
                      updatedStudentData['seatLabel'] = editSeatLabel;
                      if (editSectionId != null) updatedStudentData['sectionId'] = editSectionId;
                    }
                    if (customFieldCtrls.isNotEmpty) {
                      updatedStudentData['customFields'] = {
                        ...rawCustomFields,
                        for (final e in customFieldCtrls.entries) e.key: e.value.text.trim(),
                      };
                    }

                    await FirebaseFirestore.instance
                        .collection('libraries')
                        .doc(libraryId)
                        .collection('requests')
                        .doc(widget.requestId)
                        .set({
                      'studentData': updatedStudentData,
                      'studentName': newName,
                      'studentPhone': newPhone,
                      'studentEmail': newEmail,
                      if (selectedPlanId != null && selectedPlanId != '__custom__') ...{
                        'planId': selectedPlanId,
                        'requestedPlanId': selectedPlanId,
                      },
                      if (resolvedPlanName.isNotEmpty) ...{
                        'planName': resolvedPlanName,
                        'requestedPlanName': resolvedPlanName,
                      },
                      'planStartDate': Timestamp.fromDate(editStartDate),
                      'planEndDate': Timestamp.fromDate(editEndDate),
                      'cycleStartDate': editStartDate.toIso8601String(),
                      'cycleEndDate': editEndDate.toIso8601String(),
                      'amount': ?parsedAmount,
                      if (parsedDiscount > 0) 'discountAmount': parsedDiscount,
                      'paymentMethod': selectedPaymentMethod,
                      'requestedSeatId': ?editSeatId,
                      'requestedSeatLabel': editSeatLabel,
                      'requestedSectionId': ?editSectionId,
                      ...currentPhotoUrl != null ? {'photoUrl': currentPhotoUrl} : {},
                      ...currentFrontUrl != null ? {'govIdImageUrl': currentFrontUrl} : {},
                      ...currentBackUrl != null ? {'govIdBackImageUrl': currentBackUrl} : {},
                      'updatedAt': FieldValue.serverTimestamp(),
                    }, SetOptions(merge: true));

                    if (mounted) {
                      await _loadRequest();
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Row(
                              children: [
                                Icon(Icons.check_circle_rounded, color: Colors.greenAccent, size: 20),
                                SizedBox(width: 8),
                                Text('Applicant details & documents updated successfully!'),
                              ],
                            ),
                            backgroundColor: Color(0xFF1E293B),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }
                    }
                  } catch (e) {
                    if (mounted) {
                      AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'request');
                    }
                  }
                },
                icon: const Icon(Icons.save_rounded, size: 18),
                label: const Text('Save Changes'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildApplicantBiodataCard({required ThemeData theme, required Map<String, dynamic> studentData}) {
    final govIdNum = studentData['govIdNumber']?.toString() ?? '';
    final govIdType = studentData['govIdType']?.toString() ?? 'Govt ID';
    final frontUrl = studentData['govIdImageUrl']?.toString() ?? '';
    final backUrl = studentData['govIdBackImageUrl']?.toString() ?? '';

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.brown.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.badge_rounded, color: Colors.brown, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Applicant Biodata & Documents',
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Full student profile details submitted via registration',
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ),
                TextButton.icon(
                  onPressed: () => _showEditApplicantDialog(studentData),
                  icon: const Icon(Icons.edit_note_rounded, size: 18),
                  label: const Text('Edit Info'),
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    foregroundColor: theme.colorScheme.primary,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),

            // Section 1: Personal & Guardian
            _buildSubheading('Personal & Guardian Details'),
            Builder(
              builder: (_) {
                final fn = (studentData['fatherName'] ?? '').toString().trim();
                return _buildRow("Father / Guardian", fn.isNotEmpty ? fn : "— (Not Provided)");
              },
            ),
            if (studentData['gender'] != null && studentData['gender'].toString().trim().isNotEmpty)
              _buildRow("Gender", studentData['gender'].toString().toUpperCase()),
            Builder(
              builder: (_) {
                final dobFormatted = _formatDob(studentData['dob']);
                if (dobFormatted.isNotEmpty) {
                  return _buildRow("Date of Birth", dobFormatted);
                }
                return const SizedBox.shrink();
              },
            ),
            if (studentData['bloodGroup'] != null && studentData['bloodGroup'].toString().trim().isNotEmpty)
              _buildRow("Blood Group", studentData['bloodGroup'].toString()),

            const SizedBox(height: 12),
            // Section 2: Contact & Residence
            _buildSubheading('Contact & Residence'),
            if (studentData['phone'] != null)
              _buildRow("Mobile Phone", studentData['phone'].toString()),
            if (studentData['email'] != null && studentData['email'].toString().isNotEmpty)
              _buildRow("Email Address", studentData['email'].toString()),
            if (studentData['address'] != null && studentData['address'].toString().isNotEmpty)
              _buildRow("Residential Address", studentData['address'].toString()),
            if (studentData['pincode'] != null && studentData['pincode'].toString().isNotEmpty)
              _buildRow("Pincode", studentData['pincode'].toString()),
            if (studentData['emergencyContact'] != null && studentData['emergencyContact'].toString().isNotEmpty)
              _buildRow("Emergency Contact", studentData['emergencyContact'].toString()),

            // Section 3: Education & Goals (Only rendered when at least one field has content)
            Builder(
              builder: (_) {
                final college = (studentData['college'] ?? '').toString().trim();
                final course = (studentData['course'] ?? '').toString().trim();
                final year = (studentData['year'] ?? '').toString().trim();
                final rollNumber = (studentData['rollNumber'] ?? '').toString().trim();
                final examTarget = (studentData['examTarget'] ?? '').toString().trim();
                final hasEducation = college.isNotEmpty ||
                    course.isNotEmpty ||
                    year.isNotEmpty ||
                    rollNumber.isNotEmpty ||
                    examTarget.isNotEmpty;
                if (!hasEducation) return const SizedBox.shrink();

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    _buildSubheading('Education & Target Goals'),
                    if (college.isNotEmpty) _buildRow("College / Institute", college),
                    if (course.isNotEmpty) _buildRow("Course / Degree", course),
                    if (year.isNotEmpty) _buildRow("Year / Semester", year),
                    if (rollNumber.isNotEmpty) _buildRow("Roll / Enroll Number", rollNumber),
                    if (examTarget.isNotEmpty) _buildRow("Target Exam", examTarget),
                  ],
                );
              },
            ),

            // Section 4: Govt ID & Documents
            if (govIdNum.isNotEmpty || frontUrl.isNotEmpty || backUrl.isNotEmpty) ...[
              const SizedBox(height: 12),
              _buildSubheading('Government ID & Documents'),
              if (govIdNum.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 140,
                        child: Text(
                          govIdType,
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                        ),
                      ),
                      Expanded(
                        child: Row(
                          children: [
                            Text(
                              _showGovId ? govIdNum : (govIdNum.length > 4 ? '••••••${govIdNum.substring(govIdNum.length - 4)}' : '••••'),
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, fontFamily: 'monospace'),
                            ),
                            IconButton(
                              icon: Icon(_showGovId ? Icons.visibility_off : Icons.visibility, size: 16),
                              onPressed: () => setState(() => _showGovId = !_showGovId),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

              if (frontUrl.isNotEmpty || backUrl.isNotEmpty) ...[
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.document_scanner_rounded, size: 16, color: Colors.blue),
                    const SizedBox(width: 6),
                    const Text(
                      'Government ID Documents',
                      style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold),
                    ),
                    const Spacer(),
                    TextButton.icon(
                      onPressed: () {
                        AdminDocumentStudioDialog.show(
                          context,
                          documentTitle: 'Govt ID Document Studio',
                          imageUrl: frontUrl.isNotEmpty ? frontUrl : backUrl,
                          backImageUrl: backUrl.isNotEmpty ? backUrl : null,
                          initialGovIdType: govIdType,
                          initialGovIdNumber: govIdNum,
                          libraryId: ref.read(currentLibraryIdProvider) ?? '',
                          requestId: widget.requestId,
                          initialFilterMode: (studentData['govIdFilterMode'] ?? _requestData?['govIdFilterMode']) as String?,
                          initialShowWatermark: (studentData['govIdShowWatermark'] ?? _requestData?['govIdShowWatermark']) as bool?,
                          initialQuarterTurns: ((studentData['govIdRotation'] ?? _requestData?['govIdRotation']) as num?)?.toInt(),
                          initialKycVerified: (studentData['kycVerified'] ?? _requestData?['kycVerified']) as bool? ?? false,
                          onDocumentUpdated: _loadRequest,
                        );
                      },
                      icon: const Icon(Icons.auto_fix_high_rounded, size: 14),
                      label: const Text('Open Document Studio', style: TextStyle(fontSize: 11.5)),
                      style: TextButton.styleFrom(visualDensity: VisualDensity.compact),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    if (frontUrl.isNotEmpty)
                      Expanded(
                        child: _buildDocPreview(
                          title: 'Front ID (Tap to Inspect / Edit)',
                          imageUrl: frontUrl,
                          backUrl: backUrl,
                          govIdType: govIdType,
                          govIdNum: govIdNum,
                          filterMode: (studentData['govIdFilterMode'] ?? _requestData?['govIdFilterMode']) as String?,
                          showWatermark: (studentData['govIdShowWatermark'] ?? _requestData?['govIdShowWatermark']) as bool?,
                          quarterTurns: ((studentData['govIdRotation'] ?? _requestData?['govIdRotation']) as num?)?.toInt(),
                        ),
                      ),
                    if (frontUrl.isNotEmpty && backUrl.isNotEmpty)
                      const SizedBox(width: 12),
                    if (backUrl.isNotEmpty)
                      Expanded(
                        child: _buildDocPreview(
                          title: 'Back ID (Tap to Inspect / Edit)',
                          imageUrl: backUrl,
                          backUrl: backUrl,
                          govIdType: govIdType,
                          govIdNum: govIdNum,
                          filterMode: (studentData['govIdFilterMode'] ?? _requestData?['govIdFilterMode']) as String?,
                          showWatermark: (studentData['govIdShowWatermark'] ?? _requestData?['govIdShowWatermark']) as bool?,
                          quarterTurns: ((studentData['govIdRotation'] ?? _requestData?['govIdRotation']) as num?)?.toInt(),
                        ),
                      ),
                  ],
                ),
              ],
            ],

            // Section 5: Additional Information
            if (studentData['customFields'] is Map) ...[
              () {
                final cfMap = (studentData['customFields'] as Map)
                    .entries
                    .where((e) => !_isInternalKey(e.key.toString()) && e.value != null && e.value.toString().trim().isNotEmpty)
                    .toList();
                if (cfMap.isEmpty) return const SizedBox.shrink();

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    _buildSubheading('Additional Information'),
                    ...cfMap.map((e) => _buildRow(_formatFieldKey(e.key.toString()), e.value.toString())),
                  ],
                );
              }(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDocPreview({
    required String title,
    required String imageUrl,
    String? backUrl,
    required String govIdType,
    required String govIdNum,
    String? filterMode,
    bool? showWatermark,
    int? quarterTurns,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () {
        AdminDocumentStudioDialog.show(
          context,
          documentTitle: title,
          imageUrl: imageUrl,
          backImageUrl: backUrl,
          initialGovIdType: govIdType,
          initialGovIdNumber: govIdNum,
          libraryId: ref.read(currentLibraryIdProvider) ?? '',
          requestId: widget.requestId,
          initialFilterMode: filterMode,
          initialShowWatermark: showWatermark,
          initialQuarterTurns: quarterTurns,
          initialKycVerified: (_requestData?['kycVerified'] ?? (_requestData?['studentData'] as Map?)?['kycVerified']) as bool? ?? false,
          onDocumentUpdated: _loadRequest,
        );
      },
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade300),
          color: Colors.black12,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: StyledDocumentImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                  filterMode: filterMode,
                  quarterTurns: quarterTurns,
                  showWatermark: showWatermark ?? false,
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                color: Colors.black.withValues(alpha: 0.65),
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.touch_app_rounded, color: Colors.white70, size: 12),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        title,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubheading(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6, top: 4),
      child: Text(
        title,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.blueGrey, letterSpacing: 0.4),
      ),
    );
  }

  Widget _buildRow(String label, String value, {Color? color, bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(label, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
                fontSize: 13,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompactRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(label, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiffRow(String field, dynamic oldVal, dynamic newVal) {
    final oldStr = (oldVal ?? '').toString().trim();
    final newStr = (newVal ?? '').toString().trim();
    if (oldStr.isEmpty && newStr.isEmpty) {
      return const SizedBox.shrink();
    }
    final isChanged = oldStr != newStr;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(field, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: (isChanged ? Colors.amber : Colors.grey).withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  isChanged ? 'Changed' : 'Unchanged',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: isChanged ? Colors.amber.shade900 : Colors.grey.shade600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.red.withValues(alpha: 0.25)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Current', style: TextStyle(fontSize: 10, color: Colors.red.shade900, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 2),
                      Text(
                        oldStr.isEmpty ? '—' : oldStr,
                        style: TextStyle(
                          fontSize: 12,
                          decoration: isChanged && oldStr.isNotEmpty ? TextDecoration.lineThrough : null,
                          color: Colors.red.shade800,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 6),
                child: Icon(Icons.arrow_forward_rounded, size: 16, color: Colors.grey),
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.green.withValues(alpha: 0.25)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Proposed', style: TextStyle(fontSize: 10, color: Colors.green.shade900, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 2),
                      Text(
                        newStr.isEmpty ? '—' : newStr,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: isChanged ? FontWeight.bold : FontWeight.normal,
                          color: Colors.green.shade800,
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
    );
  }

  void _promptPaymentAfterApproval(
    String libraryId,
    String studentId,
    String studentUserId,
    String studentName,
    String studentPhone, {
    String? planId,
    DateTime? planStartDate,
    DateTime? planEndDate,
  }) {
    if (!mounted) return;

    final data = _requestData ?? {};
    final studentData = (data['studentData'] as Map<String, dynamic>?) ?? {};
    final effectivePlanId = planId ?? (studentData['planId'] ?? data['planId'])?.toString();

    DateTime curStartDate = planStartDate ??
        StudentModel.parseDateStatic(studentData['planStartDate'] ?? data['planStartDate'] ?? studentData['admissionDate'] ?? data['admissionDate']) ??
        DateTime.now();
    DateTime curEndDate = planEndDate ??
        StudentModel.parseDateStatic(studentData['planEndDate'] ?? data['planEndDate']) ??
        curStartDate.add(const Duration(days: 30));

    double defaultAmount = (data['amount'] as num?)?.toDouble() ?? 0.0;
    if (defaultAmount <= 0 && effectivePlanId != null && effectivePlanId.isNotEmpty) {
      final plans = ref.read(plansStreamProvider).value ?? [];
      final matchedPlan = plans.where((p) => p.id == effectivePlanId).firstOrNull;
      if (matchedPlan != null) {
        final smartCalc = PlanCalculatorService.calculateSmartPlan(
          plan: matchedPlan,
          fromDate: curStartDate,
        );
        defaultAmount = smartCalc.proratedPrice;
        if (planEndDate == null) {
          curEndDate = smartCalc.endDate;
        }
      }
    }
    if (defaultAmount <= 0) {
      final proratedFee = (data['proratedFee'] as num?)?.toDouble() ??
          (studentData['proratedFee'] as num?)?.toDouble();
      if (proratedFee != null && proratedFee > 0) {
        defaultAmount = proratedFee;
      }
    }

    final amountController = TextEditingController(
      text: defaultAmount > 0 ? defaultAmount.toStringAsFixed(0) : '',
    );

    final reqMethod = (data['paymentMethod'] ?? data['paymentModeLabel'] ?? '').toString().toLowerCase();
    String paymentMethod = 'Cash';
    if (reqMethod.contains('upi')) {
      paymentMethod = 'UPI';
    } else if (reqMethod.contains('bank')) {
      paymentMethod = 'Bank Transfer';
    } else if (reqMethod.contains('card')) {
      paymentMethod = 'Card';
    }

    final studentRef = (data['referenceNumber'] ?? '').toString().trim();
    final referenceController = TextEditingController(text: studentRef);
    final bankNameController = TextEditingController();
    final cashNotesController = TextEditingController(text: 'Paid at reception desk');
    bool announceSoundbox = true;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDs) {
          final int cycleDurationDays = curEndDate.difference(curStartDate).inDays + 1;
          final durationLabel = '$cycleDurationDays Days (${DateFormat('dd MMM yyyy').format(curStartDate)} → ${DateFormat('dd MMM yyyy').format(curEndDate)})';

          return AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            icon: const Icon(Icons.celebration_rounded, color: Colors.green, size: 36),
            title: const Text('Registration Approved! 🎉', textAlign: TextAlign.center),
            content: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(ctx).size.height * 0.75,
                maxWidth: 480,
              ),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('$studentName has been approved. Configure validity period & record payment to activate pass.'),
                    const SizedBox(height: 12),

                    // 1. Interactive Validity Period Box
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.green.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.green.withValues(alpha: 0.25)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.calendar_month_rounded, size: 16, color: Colors.green),
                              const SizedBox(width: 6),
                              const Expanded(
                                child: Text(
                                  'Pass Validity Period',
                                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.green),
                                ),
                              ),
                              Text(
                                '$cycleDurationDays d',
                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Colors.green),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            durationLabel,
                            style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  icon: const Icon(Icons.edit_calendar_rounded, size: 14),
                                  label: Text('Start: ${DateFormat('dd MMM').format(curStartDate)}'),
                                  onPressed: () async {
                                    final picked = await showDatePicker(
                                      context: ctx,
                                      initialDate: curStartDate,
                                      firstDate: DateTime(2020),
                                      lastDate: DateTime(2035),
                                      helpText: 'SELECT PLAN START DATE',
                                    );
                                    if (picked != null) {
                                      setDs(() {
                                        final diff = picked.difference(curStartDate);
                                        curStartDate = picked;
                                        curEndDate = curEndDate.add(diff);
                                      });
                                    }
                                  },
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: OutlinedButton.icon(
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  icon: const Icon(Icons.event_available_rounded, size: 14),
                                  label: Text('End: ${DateFormat('dd MMM').format(curEndDate)}'),
                                  onPressed: () async {
                                    final picked = await showDatePicker(
                                      context: ctx,
                                      initialDate: curEndDate,
                                      firstDate: DateTime(2020),
                                      lastDate: DateTime(2035),
                                      helpText: 'SELECT PLAN EXPIRY DATE',
                                    );
                                    if (picked != null) {
                                      setDs(() => curEndDate = DateTime(picked.year, picked.month, picked.day, 23, 59, 59));
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // 2. Amount Field
                    TextField(
                      controller: amountController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Payment Amount (₹)',
                        prefixText: '₹ ',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // 3. Payment Method Dropdown
                    if ((_requestData?['paymentProofUrl'] ?? '').toString().trim().isNotEmpty) ...[
                      Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFECFDF5),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFF10B981).withValues(alpha: 0.4)),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.verified_outlined, size: 16, color: Color(0xFF059669)),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Payment screenshot proof attached by student (scroll Request Details to inspect full image).',
                                style: TextStyle(fontSize: 11.5, color: Color(0xFF065F46), fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    DropdownButtonFormField<String>(
                      initialValue: paymentMethod,
                      decoration: const InputDecoration(labelText: 'Payment Method', border: OutlineInputBorder(), isDense: true),
                      items: const [
                        DropdownMenuItem(value: 'Cash', child: Text('Cash at Reception')),
                        DropdownMenuItem(value: 'UPI', child: Text('UPI / QR')),
                        DropdownMenuItem(value: 'Card', child: Text('Debit/Credit Card')),
                        DropdownMenuItem(value: 'Bank Transfer', child: Text('Bank Transfer (NEFT/IMPS)')),
                      ],
                      onChanged: (v) => setDs(() => paymentMethod = v ?? 'Cash'),
                    ),
                    const SizedBox(height: 12),

                    // 4. Dynamic Conditional Fields Based on Payment Method
                    if (paymentMethod == 'UPI') ...[
                      Builder(builder: (context) {
                        final utrSrc = (_requestData?['utrSource'] ?? '').toString().toLowerCase();
                        final (String badgeText, Color badgeColor, IconData badgeIcon) = switch (utrSrc) {
                          'upi_intent' => ('Auto-captured via UPI App', const Color(0xFF059669), Icons.verified_rounded),
                          'clipboard' => ('Auto-pasted from Clipboard', const Color(0xFF0284C7), Icons.content_paste_rounded),
                          _ => ('Manually Entered UTR', const Color(0xFFD97706), Icons.edit_note_rounded),
                        };
                        if (studentRef.isEmpty) return const SizedBox.shrink();
                        return Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: badgeColor.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: badgeColor.withValues(alpha: 0.35)),
                          ),
                          child: Row(
                            children: [
                              Icon(badgeIcon, size: 15, color: badgeColor),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  badgeText,
                                  style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: badgeColor),
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  Clipboard.setData(ClipboardData(text: studentRef));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('UTR copied to clipboard!'),
                                      duration: Duration(seconds: 2),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                  child: Text(
                                    'Copy',
                                    style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: badgeColor),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                      TextField(
                        controller: referenceController,
                        decoration: InputDecoration(
                          labelText: 'UPI / UTR Transaction ID',
                          hintText: 'e.g. 432156789012',
                          prefixIcon: const Icon(Icons.qr_code_rounded, size: 20),
                          border: const OutlineInputBorder(),
                          isDense: true,
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.content_paste_rounded, size: 18),
                            tooltip: 'Paste from clipboard',
                            onPressed: () async {
                              final clipData = await Clipboard.getData('text/plain');
                              if (clipData?.text != null && clipData!.text!.trim().isNotEmpty) {
                                referenceController.text = clipData.text!.trim();
                                setDs(() {});
                              }
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                    ] else if (paymentMethod == 'Bank Transfer') ...[
                      TextField(
                        controller: bankNameController,
                        decoration: const InputDecoration(
                          labelText: 'Bank Name',
                          hintText: 'e.g. SBI, HDFC, ICICI',
                          prefixIcon: Icon(Icons.account_balance_rounded, size: 20),
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: referenceController,
                        decoration: const InputDecoration(
                          labelText: 'NEFT / IMPS / Cheque Reference #',
                          hintText: 'e.g. CMS123456789',
                          prefixIcon: Icon(Icons.receipt_long_rounded, size: 20),
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 10),
                    ] else if (paymentMethod == 'Card') ...[
                      TextField(
                        controller: referenceController,
                        decoration: const InputDecoration(
                          labelText: 'Card Details & Auth Slip #',
                          hintText: 'e.g. Card ending 4242 / AUTH-9812',
                          prefixIcon: Icon(Icons.credit_card_rounded, size: 20),
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 10),
                    ] else ...[
                      TextField(
                        controller: cashNotesController,
                        decoration: const InputDecoration(
                          labelText: 'Cash Notes / Received By',
                          hintText: 'e.g. Cash collected at reception desk',
                          prefixIcon: Icon(Icons.payments_rounded, size: 20),
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],

                    // 5. Soundbox Counter Announcement Toggle
                    CheckboxListTile(
                      value: announceSoundbox,
                      contentPadding: EdgeInsets.zero,
                      visualDensity: VisualDensity.compact,
                      onChanged: (val) => setDs(() => announceSoundbox = val ?? true),
                      title: const Text('🔊 Announce Payment on Soundbox Speaker', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      subtitle: const Text('Plays chime & voice readout on reception counter speaker', style: TextStyle(fontSize: 10.5)),
                      controlAffinity: ListTileControlAffinity.leading,
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(ctx).pop();
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('$studentName remains inactive until fee payment is recorded.'),
                        backgroundColor: Colors.orange.shade800,
                      ),
                    );
                    if (studentPhone.isNotEmpty) {
                      _offerWhatsAppWelcome(studentId, studentName, studentPhone, 0, 'None', planEndDate: curEndDate);
                    }
                  }
                },
                child: const Text('Skip Payment'),
              ),
              FilledButton.icon(
                icon: const Icon(Icons.receipt_long_rounded, size: 16),
                label: const Text('Confirm & Generate Receipt'),
                onPressed: () async {
                  final amount = double.tryParse(amountController.text.trim()) ?? defaultAmount;
                  final refVal = paymentMethod == 'Cash'
                      ? cashNotesController.text.trim()
                      : (paymentMethod == 'Bank Transfer'
                          ? '${bankNameController.text.trim().isNotEmpty ? "${bankNameController.text.trim()} - " : ""}${referenceController.text.trim()}'
                          : referenceController.text.trim());
                  final notesVal = paymentMethod == 'Cash' ? cashNotesController.text.trim() : null;

                  Navigator.of(ctx).pop();
                  DateTime? recordedEnd = curEndDate;
                  final double reqWalletApplied = (_requestData?['walletApplied'] as num?)?.toDouble() ?? 0.0;
                  if (amount > 0 || reqWalletApplied > 0) {
                    recordedEnd = await _recordPaymentAndReceipt(
                      libraryId,
                      studentId,
                      studentUserId,
                      studentName,
                      studentPhone,
                      amount,
                      paymentMethod,
                      planId: effectivePlanId,
                      planStartDate: curStartDate,
                      planEndDate: curEndDate,
                      referenceNumber: refVal,
                      notes: notesVal,
                      enableSoundbox: announceSoundbox,
                    );
                  }
                  if (mounted && studentPhone.isNotEmpty) {
                    _offerWhatsAppWelcome(
                      studentId,
                      studentName,
                      studentPhone,
                      amount,
                      paymentMethod,
                      planEndDate: recordedEnd ?? curEndDate,
                    );
                  }
                },
              ),
            ],
          );
        },
      ),
    );
  }

  void _promptRenewalPaymentAfterApproval(
    String libraryId,
    String studentId,
    String studentUserId,
    String studentName,
    String studentPhone,
    double renewalAmount, {
    String? planId,
    DateTime? planStartDate,
    DateTime? planEndDate,
  }) {
    if (!mounted) return;
    final amountController = TextEditingController(text: renewalAmount > 0 ? renewalAmount.toStringAsFixed(0) : '');

    final reqMethod = (_requestData?['paymentMethod'] ?? _requestData?['paymentModeLabel'] ?? '').toString().toLowerCase();
    String paymentMethod = 'UPI';
    if (reqMethod.contains('cash')) {
      paymentMethod = 'Cash';
    } else if (reqMethod.contains('bank')) {
      paymentMethod = 'Bank Transfer';
    } else if (reqMethod.contains('card')) {
      paymentMethod = 'Card';
    }

    final studentRef = (_requestData?['referenceNumber'] ?? '').toString().trim();
    final referenceController = TextEditingController(text: studentRef);
    final bankNameController = TextEditingController();
    final cashNotesController = TextEditingController(text: 'Renewal fee paid at desk');
    bool announceSoundbox = true;

    final DateTime initialStart = planStartDate ?? DateTime.now();
    final DateTime initialEnd = planEndDate ?? initialStart.add(const Duration(days: 30));
    DateTime curStartDate = initialStart;
    DateTime curEndDate = initialEnd;
    bool autoRecalcPrice = true;
    bool isStartFreshMode = false;
    final int initialDays = (initialEnd.difference(initialStart).inDays + 1).clamp(1, 366);
    final double baseMonthlyRate = renewalAmount > 0
        ? (initialDays >= 28 && initialDays <= 31 ? renewalAmount : (renewalAmount / initialDays) * 30.0)
        : 700.0;

    void recalcPriceForDates(DateTime start, DateTime end) {
      if (!autoRecalcPrice) return;
      final days = end.difference(DateTime(start.year, start.month, start.day)).inDays + 1;
      if (days <= 0) return;
      if (days >= 28 && days <= 31 && renewalAmount > 0 && initialDays >= 28 && initialDays <= 31) {
        amountController.text = renewalAmount.toStringAsFixed(0);
      } else {
        final calc = PlanCalculatorService.calculateCustomRangePlan(
          plan: PlanModel(
            id: planId ?? 'custom',
            libraryId: libraryId,
            name: 'Custom Plan',
            price: baseMonthlyRate,
            duration: 1,
            durationUnit: DurationUnit.months,
            description: '',
            gracePeriodDays: 0,
            isActive: true,
            isFeatured: false,
            displayOrder: 0,
          ),
          startDate: start,
          endDate: end,
        );
        amountController.text = calc.proratedPrice.toStringAsFixed(0);
      }
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDs) {
          final int cycleDurationDays = curEndDate.difference(DateTime(curStartDate.year, curStartDate.month, curStartDate.day)).inDays + 1;
          final durationLabel = '$cycleDurationDays Days (${DateFormat('dd MMM yyyy').format(curStartDate)} → ${DateFormat('dd MMM yyyy').format(curEndDate)})';
          final curEnteredAmount = double.tryParse(amountController.text.trim()) ?? renewalAmount;
          final priceDiff = renewalAmount - curEnteredAmount;

          return AlertDialog(
            insetPadding: MediaQuery.of(ctx).size.width < 600
                ? const EdgeInsets.symmetric(horizontal: 10, vertical: 12)
                : const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            icon: const Icon(Icons.autorenew_rounded, color: Colors.blue, size: 36),
            title: const Text('Renewal Approved! 🔄', textAlign: TextAlign.center),
            content: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(ctx).size.height * 0.78,
                maxWidth: 520,
              ),
              child: SingleChildScrollView(
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('$studentName\'s renewal request has been approved. Record payment to extend their validity and generate receipt.'),
                    const SizedBox(height: 12),

                    // 1. Interactive Validity Period Box
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blue.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.blue.withValues(alpha: 0.25)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.event_repeat_rounded, size: 16, color: Colors.blue),
                              const SizedBox(width: 6),
                              const Expanded(
                                child: Text(
                                  'Renewed Validity Cycle',
                                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.blue),
                                ),
                              ),
                              Text(
                                '$cycleDurationDays d',
                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Colors.blue),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            durationLabel,
                            style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              ChoiceChip(
                                label: const Text('Continuous (Grace)', style: TextStyle(fontSize: 11)),
                                selected: !isStartFreshMode,
                                visualDensity: VisualDensity.compact,
                                onSelected: (_) {
                                  setDs(() {
                                    isStartFreshMode = false;
                                    curStartDate = initialStart;
                                    curEndDate = initialEnd;
                                    recalcPriceForDates(curStartDate, curEndDate);
                                  });
                                },
                              ),
                              ChoiceChip(
                                label: const Text('Start Fresh (Today)', style: TextStyle(fontSize: 11)),
                                selected: isStartFreshMode,
                                visualDensity: VisualDensity.compact,
                                onSelected: (_) {
                                  setDs(() {
                                    isStartFreshMode = true;
                                    final now = DateTime.now();
                                    curStartDate = DateTime(now.year, now.month, now.day);
                                    curEndDate = DateTime(now.year, now.month + 1, 0, 23, 59, 59);
                                    if (curEndDate.difference(curStartDate).inDays < 5) {
                                      curEndDate = curStartDate.add(const Duration(days: 29, hours: 23, minutes: 59));
                                    }
                                    recalcPriceForDates(curStartDate, curEndDate);
                                  });
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  icon: const Icon(Icons.edit_calendar_rounded, size: 14),
                                  label: Text('Start: ${DateFormat('dd MMM').format(curStartDate)}'),
                                  onPressed: () async {
                                    final picked = await showDatePicker(
                                      context: ctx,
                                      initialDate: curStartDate,
                                      firstDate: DateTime(2020),
                                      lastDate: DateTime(2035),
                                      helpText: 'SELECT RENEWAL START DATE',
                                    );
                                    if (picked != null) {
                                      setDs(() {
                                        curStartDate = picked;
                                        if (curEndDate.isBefore(curStartDate)) {
                                          curEndDate = DateTime(picked.year, picked.month + 1, 0, 23, 59, 59);
                                        }
                                        recalcPriceForDates(curStartDate, curEndDate);
                                      });
                                    }
                                  },
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: OutlinedButton.icon(
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  icon: const Icon(Icons.event_available_rounded, size: 14),
                                  label: Text('End: ${DateFormat('dd MMM').format(curEndDate)}'),
                                  onPressed: () async {
                                    final picked = await showDatePicker(
                                      context: ctx,
                                      initialDate: curEndDate,
                                      firstDate: DateTime(2020),
                                      lastDate: DateTime(2035),
                                      helpText: 'SELECT RENEWAL EXPIRY DATE',
                                    );
                                    if (picked != null) {
                                      setDs(() {
                                        curEndDate = DateTime(picked.year, picked.month, picked.day, 23, 59, 59);
                                        recalcPriceForDates(curStartDate, curEndDate);
                                      });
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // 2. Amount Field (with auto-recalc toggle & diff indicator)
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: amountController,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => setDs(() => autoRecalcPrice = false),
                            decoration: InputDecoration(
                              labelText: 'Renewal Amount (₹)',
                              prefixText: '₹ ',
                              helperText: autoRecalcPrice
                                  ? 'Auto-calculated for $cycleDurationDays days'
                                  : 'Manual price override active',
                              border: const OutlineInputBorder(),
                              isDense: true,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          tooltip: autoRecalcPrice ? 'Auto-pricing active' : 'Re-sync price to dates',
                          icon: Icon(
                            autoRecalcPrice ? Icons.auto_awesome_rounded : Icons.refresh_rounded,
                            color: autoRecalcPrice ? Colors.blue : Colors.orange,
                          ),
                          onPressed: () => setDs(() {
                            autoRecalcPrice = true;
                            recalcPriceForDates(curStartDate, curEndDate);
                          }),
                        ),
                      ],
                    ),
                    if (renewalAmount > 0 && priceDiff.abs() >= 1) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                        decoration: BoxDecoration(
                          color: (priceDiff > 0 ? Colors.green : Colors.amber).withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: (priceDiff > 0 ? Colors.green : Colors.amber).withValues(alpha: 0.4),
                          ),
                        ),
                        child: Text(
                          priceDiff > 0
                              ? 'Student requested ₹${renewalAmount.toStringAsFixed(0)} → ₹${priceDiff.toStringAsFixed(0)} excess can be credited to Wallet.'
                              : 'Requested ₹${renewalAmount.toStringAsFixed(0)} → ₹${(-priceDiff).toStringAsFixed(0)} shortfall vs adjusted fee.',
                          style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),

                    // 3. Payment Method Dropdown
                    if ((_requestData?['paymentProofUrl'] ?? '').toString().trim().isNotEmpty) ...[
                      Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFECFDF5),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFF10B981).withValues(alpha: 0.4)),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.verified_outlined, size: 16, color: Color(0xFF059669)),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Payment screenshot proof attached by student (scroll Request Details to inspect full image).',
                                style: TextStyle(fontSize: 11.5, color: Color(0xFF065F46), fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    DropdownButtonFormField<String>(
                      initialValue: paymentMethod,
                      decoration: const InputDecoration(labelText: 'Payment Method', border: OutlineInputBorder(), isDense: true),
                      items: const [
                        DropdownMenuItem(value: 'UPI', child: Text('UPI / QR')),
                        DropdownMenuItem(value: 'Cash', child: Text('Cash at Desk')),
                        DropdownMenuItem(value: 'Card', child: Text('Debit/Credit Card')),
                        DropdownMenuItem(value: 'Bank Transfer', child: Text('Bank Transfer (NEFT/IMPS)')),
                      ],
                      onChanged: (v) => setDs(() => paymentMethod = v ?? 'UPI'),
                    ),
                    const SizedBox(height: 12),

                    // 4. Dynamic Conditional Fields Based on Payment Method
                    if (paymentMethod == 'UPI') ...[
                      Builder(builder: (context) {
                        final utrSrc = (_requestData?['utrSource'] ?? '').toString().toLowerCase();
                        final (String badgeText, Color badgeColor, IconData badgeIcon) = switch (utrSrc) {
                          'upi_intent' => ('Auto-captured via UPI App', const Color(0xFF059669), Icons.verified_rounded),
                          'clipboard' => ('Auto-pasted from Clipboard', const Color(0xFF0284C7), Icons.content_paste_rounded),
                          _ => ('Manually Entered UTR', const Color(0xFFD97706), Icons.edit_note_rounded),
                        };
                        if (studentRef.isEmpty) return const SizedBox.shrink();
                        return Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: badgeColor.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: badgeColor.withValues(alpha: 0.35)),
                          ),
                          child: Row(
                            children: [
                              Icon(badgeIcon, size: 15, color: badgeColor),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  badgeText,
                                  style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: badgeColor),
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  Clipboard.setData(ClipboardData(text: studentRef));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('UTR copied to clipboard!'),
                                      duration: Duration(seconds: 2),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                  child: Text(
                                    'Copy',
                                    style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: badgeColor),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                      TextField(
                        controller: referenceController,
                        decoration: InputDecoration(
                          labelText: 'UPI / UTR Transaction ID',
                          hintText: 'e.g. 432156789012',
                          prefixIcon: const Icon(Icons.qr_code_rounded, size: 20),
                          border: const OutlineInputBorder(),
                          isDense: true,
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.content_paste_rounded, size: 18),
                            tooltip: 'Paste from clipboard',
                            onPressed: () async {
                              final clipData = await Clipboard.getData('text/plain');
                              if (clipData?.text != null && clipData!.text!.trim().isNotEmpty) {
                                referenceController.text = clipData.text!.trim();
                                setDs(() {});
                              }
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                    ] else if (paymentMethod == 'Bank Transfer') ...[
                      TextField(
                        controller: bankNameController,
                        decoration: const InputDecoration(
                          labelText: 'Bank Name',
                          hintText: 'e.g. SBI, HDFC, ICICI',
                          prefixIcon: Icon(Icons.account_balance_rounded, size: 20),
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: referenceController,
                        decoration: const InputDecoration(
                          labelText: 'NEFT / IMPS / Cheque Reference #',
                          hintText: 'e.g. CMS123456789',
                          prefixIcon: Icon(Icons.receipt_long_rounded, size: 20),
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 10),
                    ] else if (paymentMethod == 'Card') ...[
                      TextField(
                        controller: referenceController,
                        decoration: const InputDecoration(
                          labelText: 'Card Details & Auth Slip #',
                          hintText: 'e.g. Card ending 4242 / AUTH-9812',
                          prefixIcon: Icon(Icons.credit_card_rounded, size: 20),
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 10),
                    ] else ...[
                      TextField(
                        controller: cashNotesController,
                        decoration: const InputDecoration(
                          labelText: 'Cash Notes / Received By',
                          hintText: 'e.g. Cash collected at desk',
                          prefixIcon: Icon(Icons.payments_rounded, size: 20),
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],

                    // 5. Soundbox Counter Announcement Toggle
                    CheckboxListTile(
                      value: announceSoundbox,
                      contentPadding: EdgeInsets.zero,
                      visualDensity: VisualDensity.compact,
                      onChanged: (val) => setDs(() => announceSoundbox = val ?? true),
                      title: const Text('🔊 Announce Payment on Soundbox Speaker', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      subtitle: const Text('Plays chime & voice readout on reception counter speaker', style: TextStyle(fontSize: 10.5)),
                      controlAffinity: ListTileControlAffinity.leading,
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(ctx).pop();
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Renewal kept in payment pending. $studentName will activate once payment is recorded.'),
                        backgroundColor: Colors.orange.shade800,
                      ),
                    );
                  }
                },
                child: const Text('Record Later'),
              ),
              FilledButton.icon(
                icon: const Icon(Icons.receipt_long_rounded, size: 16),
                label: const Text('Record Payment & Receipt'),
                onPressed: () async {
                  final amount = double.tryParse(amountController.text.trim()) ?? renewalAmount;
                  final refVal = paymentMethod == 'Cash'
                      ? cashNotesController.text.trim()
                      : (paymentMethod == 'Bank Transfer'
                          ? '${bankNameController.text.trim().isNotEmpty ? "${bankNameController.text.trim()} - " : ""}${referenceController.text.trim()}'
                          : referenceController.text.trim());
                  final notesVal = paymentMethod == 'Cash' ? cashNotesController.text.trim() : null;

                  Navigator.of(ctx).pop();
                  DateTime? recordedEnd = curEndDate;
                  final double reqWalletApplied = (_requestData?['walletApplied'] as num?)?.toDouble() ?? 0.0;
                  if (amount > 0 || reqWalletApplied > 0) {
                    recordedEnd = await _recordPaymentAndReceipt(
                      libraryId,
                      studentId,
                      studentUserId,
                      studentName,
                      studentPhone,
                      amount,
                      paymentMethod,
                      planId: planId,
                      planStartDate: curStartDate,
                      planEndDate: curEndDate,
                      referenceNumber: refVal,
                      notes: notesVal,
                      enableSoundbox: announceSoundbox,
                    );
                  }
                  if (mounted && studentPhone.isNotEmpty) {
                    _offerWhatsAppWelcome(
                      studentId,
                      studentName,
                      studentPhone,
                      amount,
                      paymentMethod,
                      planEndDate: recordedEnd ?? curEndDate,
                    );
                  }
                },
              ),
            ],
          );
        },
      ),
    );
  }

  Future<DateTime?> _recordPaymentAndReceipt(
    String libraryId,
    String studentId,
    String studentUserId,
    String studentName,
    String studentPhone,
    double amount,
    String paymentMethod, {
    String? planId,
    DateTime? planStartDate,
    DateTime? planEndDate,
    String? referenceNumber,
    String? notes,
    bool enableSoundbox = true,
  }) async {
    try {
      final receiptRepo = ReceiptRepository();
      final receiptNum = await receiptRepo.getNextReceiptNumber(libraryId);

      final effectiveRef = (referenceNumber != null && referenceNumber.trim().isNotEmpty)
          ? referenceNumber.trim()
          : ((_requestData?['referenceNumber'] ?? '').toString().trim());
      if (effectiveRef.isNotEmpty) {
        final ok = await _confirmIfDuplicateUtr(libraryId, effectiveRef);
        if (!ok || !mounted) return null;
      }

      DateTime effectiveStartDate = planStartDate ?? DateTime.now();
      DateTime? effectiveEndDate = planEndDate;
      String effectivePlanId = planId ?? '';

      final studentDoc = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('students')
          .doc(studentId)
          .get();

      if (studentDoc.exists) {
        final sData = studentDoc.data() ?? {};
        if (effectivePlanId.isEmpty) {
          effectivePlanId = (sData['planId'] ?? '').toString();
        }

        if (effectiveEndDate == null && effectivePlanId.isNotEmpty) {
          final plans = ref.read(plansStreamProvider).value ?? [];
          final matchedPlan = plans.where((p) => p.id == effectivePlanId).firstOrNull;
          if (matchedPlan != null) {
            final currentEnd = StudentModel.parseDateStatic(sData['planEndDate']);
            if (currentEnd != null && currentEnd.isAfter(DateTime.now())) {
              effectiveStartDate = currentEnd.add(const Duration(days: 1));
            }
            if (matchedPlan.durationUnit == DurationUnit.months) {
              final smartCalc = PlanCalculatorService.calculateSmartPlan(
                plan: matchedPlan,
                fromDate: effectiveStartDate,
              );
              effectiveEndDate = smartCalc.endDate;
            } else {
              effectiveEndDate = effectiveStartDate.add(Duration(days: matchedPlan.duration));
            }
          } else {
            effectiveEndDate = effectiveStartDate.add(const Duration(days: 30));
          }
        }
      }

      effectiveEndDate ??= effectiveStartDate.add(const Duration(days: 30));

      // Auto-seat allocation & retention engine upon renewal payment
      String? assignedSeatId;
      String? assignedSectionId;

      final bool retainSeatRequested = _requestData?['retainSeat'] ?? true;
      final requestedDesk = (_requestData?['currentSeatId'] ??
              _requestData?['requestedSeatId'] ??
              _requestData?['seatId'] ??
              (studentDoc.exists ? (studentDoc.data()?['seatId'] ?? studentDoc.data()?['previousSeatId']) : null))
          ?.toString();

      if (retainSeatRequested && requestedDesk != null && requestedDesk.trim().isNotEmpty) {
        String? targetSecId = (_requestData?['sectionId'] ??
                _requestData?['requestedSectionId'] ??
                (studentDoc.exists ? (studentDoc.data()?['sectionId'] ?? studentDoc.data()?['previousSectionId']) : null))
            ?.toString();

        try {
          final seatRepo = ref.read(seatRepositoryProvider);
          final resolved = await seatRepo.findSeatInLibrary(
            libraryId,
            requestedDesk,
            preferredSectionId: targetSecId,
          );
          if (resolved != null) {
            targetSecId = resolved.sectionId;
            final seatData = resolved.data;
            final occupant = (seatData['studentId'] ?? '').toString();
            final seatStatus = (seatData['status'] ?? 'available').toString();
            final resExpiresRaw = seatData['reservationExpiresAt'];
            DateTime? resExpires;
            if (resExpiresRaw is Timestamp) {
              resExpires = resExpiresRaw.toDate();
            } else if (resExpiresRaw is String) {
              resExpires = DateTime.tryParse(resExpiresRaw);
            }
            final isExpiredReservation = seatStatus == 'reserved' &&
                (resExpires == null || resExpires.isBefore(DateTime.now()));

            if (occupant.isEmpty || occupant == studentId || seatStatus == 'available' || isExpiredReservation) {
              await seatRepo.assignStudent(
                libraryId,
                targetSecId,
                requestedDesk,
                studentId,
                studentUserId: studentUserId,
                overrideSoftLock: true,
              );
              assignedSeatId = requestedDesk;
              assignedSectionId = targetSecId;
            }
          }
        } catch (seatErr) {
          debugPrint('Error auto-retaining seat during renewal payment: $seatErr');
        }
      }

      // Compute GST if enabled on library, then atomically save receipt + payment + aggregate via ReceiptRepository
      final currentLib = ref.read(currentLibraryProvider).value;
      final gst = ReceiptRepository.calculateGstBreakdown(
        amount: amount,
        isGstBilling: currentLib?.enableGstBilling == true,
        gstRate: currentLib?.effectiveGstRate ?? 18.0,
        sacCode: currentLib?.effectiveSacCode ?? '999293',
        gstin: currentLib?.effectiveGstin ?? '',
      );

      final receiptModel = ReceiptModel(
        id: '',
        libraryId: libraryId,
        receiptNumber: receiptNum,
        studentId: studentId,
        studentUserId: studentUserId.isNotEmpty ? studentUserId : null,
        planId: effectivePlanId,
        amount: amount,
        totalFee: amount,
        paidAmount: amount,
        remainingDue: 0.0,
        paymentMethod: paymentMethod,
        validFrom: effectiveStartDate,
        validTo: effectiveEndDate,
        isGstInvoice: gst.isGstInvoice,
        gstin: gst.gstin.isNotEmpty ? gst.gstin : null,
        sacCode: gst.isGstInvoice ? gst.sacCode : null,
        gstRate: gst.isGstInvoice ? gst.gstRate : null,
        taxableAmount: gst.taxableAmount,
        cgstAmount: gst.cgstAmount,
        sgstAmount: gst.sgstAmount,
        customFields: {
          if (effectiveRef.isNotEmpty) 'reference': effectiveRef,
          'notes': ?(notes != null && notes.isNotEmpty ? notes : null),
          if (gst.isGstInvoice) ...{
            'isGstInvoice': true,
            'gstin': gst.gstin,
            'sacCode': gst.sacCode,
            'gstRate': gst.gstRate,
            'taxableAmount': gst.taxableAmount,
            'cgstAmount': gst.cgstAmount,
            'sgstAmount': gst.sgstAmount,
          },
        },
        status: ReceiptStatus.active,
        createdAt: DateTime.now(),
      );

      final createdReceiptId = await receiptRepo.generateReceipt(
        libraryId,
        receiptModel,
        recordMatchingPayment: true,
        extraPaymentFields: {
          if (effectiveRef.isNotEmpty) 'referenceNumber': effectiveRef,
          'notes': ?notes,
          'recordedBy': FirebaseAuth.instance.currentUser?.email ?? 'admin',
        },
      );

      final double walletApplied = (_requestData?['walletApplied'] as num?)?.toDouble() ?? 0.0;
      final double currentWallet = (studentDoc.data()?['walletBalance'] as num?)?.toDouble() ?? 0.0;
      final double remainingWallet = (currentWallet - walletApplied).clamp(0.0, double.infinity);

      // Activate student and clear stale grace / reminder / settled due fields
      final Map<String, dynamic> studentUpdates = {
        'membershipStatus': MembershipStatus.active.name,
        'planStartDate': Timestamp.fromDate(effectiveStartDate),
        'planEndDate': Timestamp.fromDate(effectiveEndDate),
        'graceEndDate': FieldValue.delete(),
        'remindedStages': FieldValue.delete(),
        if (_requestData?['clearedDue'] == true || (_requestData?['pendingDueAmount'] as num?)?.toDouble() != null) ...{
          'pendingDueBalance': 0.0,
          'dueCycleLabel': FieldValue.delete(),
          'dueCycleStart': FieldValue.delete(),
          'dueCycleEnd': FieldValue.delete(),
          'dueReason': FieldValue.delete(),
        },
        if (walletApplied > 0)
          'walletBalance': remainingWallet > 0 ? remainingWallet : FieldValue.delete(),
        if (effectivePlanId.isNotEmpty) 'planId': effectivePlanId,
        'updatedAt': FieldValue.serverTimestamp(),
      };
      if (assignedSeatId != null) {
        studentUpdates['seatId'] = assignedSeatId;
        studentUpdates['sectionId'] = assignedSectionId;
        studentUpdates['previousSeatId'] = assignedSeatId;
        studentUpdates['previousSectionId'] = assignedSectionId;
      } else if (requestedDesk != null && requestedDesk.trim().isNotEmpty) {
        studentUpdates['previousSeatId'] = requestedDesk;
        if (studentDoc.exists && studentDoc.data()?['previousSectionId'] != null) {
          studentUpdates['previousSectionId'] = studentDoc.data()?['previousSectionId'];
        }
      }

      await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('students')
          .doc(studentId)
          .update(studentUpdates);

      if ((_requestData?['type'] ?? '').toString().toLowerCase() == 'renewal') {
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(libraryId)
            .collection('requests')
            .doc(widget.requestId)
            .update({
          'status': 'approved',
          'paymentStatus': 'paid',
          'receiptId': createdReceiptId,
          'receiptNumber': receiptNum,
          'approvedAt': FieldValue.serverTimestamp(),
          'resolvedAt': FieldValue.serverTimestamp(),
        });
        await _loadRequest();
      }

      AuditLogger().log(
        action: AuditAction.created,
        entityType: AuditEntity.payment,
        libraryId: libraryId,
        entityId: createdReceiptId,
        entityName: studentName,
        details: {
          'amount': amount,
          'method': paymentMethod,
          'receiptId': createdReceiptId,
          'receiptNumber': receiptNum,
          'referenceNumber': effectiveRef,
          'planStartDate': effectiveStartDate.toIso8601String(),
          'planEndDate': effectiveEndDate.toIso8601String(),
        },
      ).ignore();

      ref.invalidate(studentsStreamProvider);
      ref.invalidate(unifiedFinancialLedgerProvider);

      // Soundbox counter announcement ONLY on verified positive payment recording
      if (enableSoundbox && amount > 0) {
        try {
          final libModel = ref.read(currentLibraryProvider).value;
          ref.read(soundboxServiceProvider).announcePayment(
            amount: amount,
            studentName: studentName,
            seatLabel: assignedSeatId != null ? SeatHelper.formatSeatLabel(seatId: assignedSeatId) : null,
            libraryName: libModel?.name,
          );
        } catch (e) { if (kDebugMode) debugPrint('[request_detail_screen] note: $e'); }
      }

      // Dispatch in-app notification to student for confirmed renewal payment
      final rTarget = (studentId.isNotEmpty && studentId != 'pending') ? studentId : studentUserId;
      if (rTarget.isNotEmpty) {
        AppNotificationService.sendNotification(
          libraryId: libraryId,
          title: 'Plan Renewal Confirmed! 🎉',
          body: 'Hello $studentName! Your membership has been renewed until ${DateFormat('dd MMM yyyy').format(effectiveEndDate)}. Receipt #$receiptNum generated.',
          type: 'renewal',
          targetRole: 'student',
          targetUserId: rTarget,
          actionRoute: Routes.studentHome,
          metadata: {
            'studentId': studentId,
            'studentUserId': studentUserId,
            'userId': studentUserId,
            'receiptId': createdReceiptId,
            'receiptNumber': receiptNum,
            'amount': amount,
            'validTo': effectiveEndDate.toIso8601String(),
            'seatId': assignedSeatId ?? requestedDesk,
          },
        ).ignore();
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Payment recorded & Receipt $receiptNum generated ✓ Student is now Active!'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ));
      }
      return effectiveEndDate;
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'payment');
      }
      return planEndDate;
    }
  }

  String _formatFriendlySeatLabel(String? rawLabel, String? rawSeatId) {
    String label = (rawLabel ?? '').trim();
    if (label.isEmpty || label.toLowerCase() == 'null' || label.toLowerCase().contains('auto')) {
      if (rawSeatId != null && rawSeatId.isNotEmpty) {
        label = rawSeatId.trim();
      }
    }

    if (label.contains('_r') && label.contains('_c')) {
      // E.g. "1790647291016_r0_c6" -> row 0, col 6 -> Desk #7
      final colPart = label.split('_c').last;
      final colNum = int.tryParse(colPart);
      if (colNum != null) {
        return SeatHelper.formatDeskLabel(rawLabel: '${colNum + 1}');
      }
    }

    if (label.isNotEmpty && !label.toLowerCase().startsWith('desk') && !label.toLowerCase().startsWith('seat')) {
      final isDigits = RegExp(r'^\d+$').hasMatch(label);
      if (isDigits) {
        return SeatHelper.formatDeskLabel(rawLabel: label);
      }
    }

    return label.isNotEmpty ? label : 'To be assigned';
  }

  Future<void> _offerWhatsAppWelcome(
    String studentId,
    String studentName,
    String studentPhone,
    double amount,
    String paymentMethod, {
    DateTime? planEndDate,
  }) async {
    if (!mounted) return;

    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    LibraryModel? library = ref.read(currentLibraryProvider).value;

    // Guaranteed fallback if library provider was not yet loaded into memory
    if (library == null && libraryId.isNotEmpty) {
      try {
        final libDoc = await FirebaseFirestore.instance.collection('libraries').doc(libraryId).get();
        if (libDoc.exists && libDoc.data() != null) {
          library = LibraryModel.fromJson({...libDoc.data()!, 'id': libDoc.id});
        }
      } catch (e) { if (kDebugMode) debugPrint('[request_detail_screen] note: $e'); }
    }

    final data = _requestData ?? {};
    final studentData = (data['studentData'] as Map<String, dynamic>?) ?? {};

    // 1. Resolve student record from Firestore if available
    Map<String, dynamic> liveStudentData = {};
    if (libraryId.isNotEmpty && studentId.isNotEmpty) {
      try {
        final sDoc = await FirebaseFirestore.instance
            .collection('libraries')
            .doc(libraryId)
            .collection('students')
            .doc(studentId)
            .get();
        if (sDoc.exists && sDoc.data() != null) {
          liveStudentData = sDoc.data()!;
        }
      } catch (e) { if (kDebugMode) debugPrint('[request_detail_screen] note: $e'); }
    }

    // 2. Resolve Admission / Member ID (prefer clean official membership number e.g. CC20260014)
    final membershipId = (liveStudentData['membershipNumber'] ??
            liveStudentData['rollNumber'] ??
            studentData['membershipNumber'] ??
            studentId)
        .toString();

    // 3. Resolve Human-Readable Seat Label (prevent raw Firestore database doc IDs)
    String? rawSeatLabel = (data['requestedSeatLabel'] ??
            studentData['requestedSeatLabel'] ??
            liveStudentData['seatNumber'] ??
            liveStudentData['seatLabel'] ??
            data['seatLabel'])
        ?.toString();
    final rawSeatId = (studentData['seatId'] ?? liveStudentData['seatId'] ?? data['requestedSeatId'])?.toString();
    final rawSecId = (studentData['sectionId'] ?? liveStudentData['sectionId'] ?? data['requestedSectionId'] ?? data['sectionId'])?.toString();

    if ((rawSeatLabel == null || rawSeatLabel.isEmpty || rawSeatLabel.contains('_r')) &&
        libraryId.isNotEmpty &&
        rawSeatId != null &&
        rawSeatId.isNotEmpty &&
        rawSecId != null &&
        rawSecId.isNotEmpty) {
      try {
        final seatDoc = await FirebaseFirestore.instance
            .collection('libraries')
            .doc(libraryId)
            .collection('sections')
            .doc(rawSecId)
            .collection('seats')
            .doc(rawSeatId)
            .get();
        if (seatDoc.exists && seatDoc.data() != null) {
          final sLabel = seatDoc.data()!['label']?.toString();
          if (sLabel != null && sLabel.isNotEmpty) {
            rawSeatLabel = sLabel;
          }
        }
      } catch (e) { if (kDebugMode) debugPrint('[request_detail_screen] note: $e'); }
    }
    final friendlySeatLabel = _formatFriendlySeatLabel(rawSeatLabel, rawSeatId);

    // 4. Resolve Plan Name
    final rawPlanId = (studentData['planId'] ?? liveStudentData['planId'] ?? data['planId'])?.toString();
    String resolvedPlanName = (liveStudentData['customPlanName'] ??
            data['planName'] ??
            studentData['planName'])
        ?.toString()
        .trim() ?? '';

    if (resolvedPlanName.isEmpty && rawPlanId != null && rawPlanId.isNotEmpty) {
      final plans = ref.read(plansStreamProvider).value ?? [];
      resolvedPlanName = plans.where((p) => p.id == rawPlanId).firstOrNull?.name ?? '';
      if (resolvedPlanName.isEmpty && libraryId.isNotEmpty) {
        try {
          final planDoc = await FirebaseFirestore.instance
              .collection('libraries')
              .doc(libraryId)
              .collection('plans')
              .doc(rawPlanId)
              .get();
          if (planDoc.exists && planDoc.data() != null) {
            resolvedPlanName = (planDoc.data()!['name'] ?? '').toString();
          }
        } catch (e) { if (kDebugMode) debugPrint('[request_detail_screen] note: $e'); }
      }
    }
    if (resolvedPlanName.isEmpty) {
      resolvedPlanName = 'Study Plan';
    }

    // 5. Resolve Expiry Date
    DateTime? effectiveEnd = planEndDate;
    if (effectiveEnd == null && liveStudentData['planEndDate'] != null) {
      effectiveEnd = StudentModel.parseDateStatic(liveStudentData['planEndDate']);
    }
    if (effectiveEnd == null && liveStudentData['validTo'] != null) {
      effectiveEnd = StudentModel.parseDateStatic(liveStudentData['validTo']);
    }
    effectiveEnd ??= DateTime.now().add(const Duration(days: 30));
    final formattedExpiry = DateFormat('dd MMM yyyy').format(effectiveEnd);

    // 6. Resolve Library Details & Pending Due
    final double rawDue = (liveStudentData['pendingDueBalance'] as num?)?.toDouble() ??
        (studentData['pendingDueBalance'] as num?)?.toDouble() ??
        (data['pendingDueBalance'] as num?)?.toDouble() ??
        (data['remainingDue'] as num?)?.toDouble() ??
        0.0;
    final libraryUpiId = library?.upiId ?? '';

    final libraryName = (library?.name != null && library!.name.trim().isNotEmpty)
        ? library.name.trim()
        : 'Study Library';
    final libraryAddress = (library?.address != null && library!.address.trim().isNotEmpty)
        ? library.address.trim()
        : '';
    final libraryHelpline = (library?.helplineNumber != null && library!.helplineNumber.trim().isNotEmpty)
        ? library.helplineNumber.trim()
        : ((library?.contact != null && library!.contact.trim().isNotEmpty)
            ? library.contact.trim()
            : '');

    // 7. Dispatch via WhatsAppService with interactive preview sheet and clean UTF-8
    if (!mounted) return;
    await WhatsAppService().sendWelcomeMessage(
      studentPhone,
      studentName,
      libraryName,
      membershipId: membershipId,
      planName: resolvedPlanName,
      seatLabel: friendlySeatLabel,
      expiryDate: formattedExpiry,
      amount: amount > 0 ? amount.toStringAsFixed(0) : '0',
      dueAmount: rawDue > 0 ? rawDue.toStringAsFixed(0) : '0',
      libraryUpiId: libraryUpiId,
      paymentMethod: paymentMethod.isNotEmpty ? paymentMethod : 'Cash',
      libraryAddress: libraryAddress,
      libraryHelpline: libraryHelpline,
      adminTemplate: library?.whatsappWelcomeTemplate ?? '',
      context: context,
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
}

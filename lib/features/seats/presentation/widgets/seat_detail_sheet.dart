import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/utils/external_link_helper.dart';
import 'package:study_library/models/seat_model.dart';
import 'package:study_library/models/section_model.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/models/waiting_list_model.dart';
import 'package:study_library/services/waiting_list_promotion_service.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/core/constants/amenity_catalog.dart';
import 'package:study_library/core/error/error_handler.dart';
import 'package:study_library/core/utils/error_formatter.dart';
import 'package:study_library/features/students/presentation/providers/student_providers.dart';
import 'package:study_library/services/app_notification_service.dart';
import 'package:study_library/core/utils/seat_helper.dart';

import '../providers/seat_providers.dart';

class SeatDetailSheet extends ConsumerStatefulWidget {
  final SeatModel seat;
  final String sectionId;
  final StudentModel? preloadedStudent;

  const SeatDetailSheet({
    super.key,
    required this.seat,
    required this.sectionId,
    this.preloadedStudent,
  });

  @override
  ConsumerState<SeatDetailSheet> createState() => _SeatDetailSheetState();
}

class _SeatDetailSheetState extends ConsumerState<SeatDetailSheet> {
  String? studentName;
  String? resolvedStudentId;
  String? _resolvedHolderName;
  String? _resolvedHolderRoute;
  String _resolvedHolderActionLabel = 'View Holder';
  bool _isResolvingHolder = false;
  bool isStaleInactiveStudent = false;
  bool isLoading = false;
  bool _isResolvingStudent = false;

  @override
  void initState() {
    super.initState();
    if (widget.preloadedStudent != null) {
      resolvedStudentId = widget.preloadedStudent!.id;
      studentName = widget.preloadedStudent!.name.isNotEmpty
          ? widget.preloadedStudent!.name
          : 'Assigned Student';
      isStaleInactiveStudent = !widget.seat.isOccupied &&
          (widget.preloadedStudent!.membershipStatus == MembershipStatus.inactive ||
              widget.preloadedStudent!.membershipStatus == MembershipStatus.archived);
    } else if (widget.seat.studentId != null && widget.seat.studentId!.isNotEmpty) {
      resolvedStudentId = widget.seat.studentId;
      _loadStudentName();
    } else {
      _lookupStudentBySeat();
    }

    final candidateId = widget.seat.reservedCandidateId?.trim() ?? '';
    if (!widget.seat.isOccupied && candidateId.isNotEmpty) {
      _resolveReservedHolder(candidateId);
    }
  }

  Future<void> _resolveReservedHolder(String candidateId) async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || libraryId.isEmpty) return;
    if (mounted) setState(() => _isResolvingHolder = true);

    final firestore = FirebaseFirestore.instance;
    final libRef = firestore.collection('libraries').doc(libraryId);

    try {
      // 1. Check students by direct doc ID
      final directStudent = await libRef.collection('students').doc(candidateId).get();
      if (directStudent.exists && directStudent.data() != null) {
        final d = directStudent.data()!;
        if (mounted) {
          setState(() {
            _resolvedHolderName = (d['name'] ?? '').toString().trim();
            _resolvedHolderRoute = '/admin/students/${directStudent.id}';
            _resolvedHolderActionLabel = 'View Student';
            _isResolvingHolder = false;
          });
        }
        return;
      }

      // 2. Check students by userId (Firebase Auth UID)
      final byUidStudent = await libRef
          .collection('students')
          .where('userId', isEqualTo: candidateId)
          .limit(1)
          .get();
      if (byUidStudent.docs.isNotEmpty) {
        final doc = byUidStudent.docs.first;
        final d = doc.data();
        if (mounted) {
          setState(() {
            _resolvedHolderName = (d['name'] ?? '').toString().trim();
            _resolvedHolderRoute = '/admin/students/${doc.id}';
            _resolvedHolderActionLabel = 'View Student';
            _isResolvingHolder = false;
          });
        }
        return;
      }

      // 3. Check pending/recent requests by studentId or userId
      final reqByStudentId = await libRef
          .collection('requests')
          .where('studentId', isEqualTo: candidateId)
          .limit(1)
          .get();
      final reqDoc = reqByStudentId.docs.isNotEmpty
          ? reqByStudentId.docs.first
          : (await libRef.collection('requests').where('userId', isEqualTo: candidateId).limit(1).get()).docs.firstOrNull;
      if (reqDoc != null) {
        final d = reqDoc.data();
        final sData = d['studentData'] is Map ? Map<String, dynamic>.from(d['studentData'] as Map) : const {};
        final name = (d['studentName'] ?? sData['name'] ?? '').toString().trim();
        if (mounted) {
          setState(() {
            _resolvedHolderName = name;
            _resolvedHolderRoute = '/admin/requests/${reqDoc.id}';
            _resolvedHolderActionLabel = 'View Request';
            _isResolvingHolder = false;
          });
        }
        return;
      }

      // 4. Check waiting_list by doc ID or userId
      final directWait = await libRef.collection('waiting_list').doc(candidateId).get();
      final waitDoc = directWait.exists
          ? directWait
          : (await libRef.collection('waiting_list').where('userId', isEqualTo: candidateId).limit(1).get()).docs.firstOrNull;
      if (waitDoc != null && waitDoc.exists) {
        final d = waitDoc.data() ?? {};
        if (mounted) {
          setState(() {
            _resolvedHolderName = (d['name'] ?? d['studentName'] ?? '').toString().trim();
            _resolvedHolderRoute = '/admin/waiting-queue';
            _resolvedHolderActionLabel = 'View Waitlist';
            _isResolvingHolder = false;
          });
        }
        return;
      }
    } catch (_) {}

    if (mounted) {
      setState(() => _isResolvingHolder = false);
    }
  }

  Future<void> _lookupStudentBySeat() async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null) return;
    if (mounted) setState(() => _isResolvingStudent = true);

    try {
      final snap = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('students')
          .where('seatId', isEqualTo: widget.seat.id)
          .get();
      if (!mounted) return;

      DocumentSnapshot<Map<String, dynamic>>? activeDoc;
      DocumentSnapshot<Map<String, dynamic>>? staleDoc;
      for (final doc in snap.docs) {
        final d = doc.data();
        if (d['deletedAt'] != null) continue;
        final status = (d['membershipStatus'] ?? '').toString().toLowerCase();
        if (status == 'inactive' || status == 'archived') {
          staleDoc ??= doc;
        } else {
          activeDoc ??= doc;
        }
      }

      final chosen = activeDoc ?? staleDoc;
      if (chosen != null && mounted) {
        setState(() {
          resolvedStudentId = chosen.id;
          studentName = (chosen.data()?['name'] ?? 'Assigned Student').toString();
          isStaleInactiveStudent = activeDoc == null && staleDoc != null;
          _isResolvingStudent = false;
        });
      } else if (mounted) {
        setState(() {
          _isResolvingStudent = false;
          if (widget.seat.isOccupied && (studentName == null || studentName!.isEmpty)) {
            studentName = widget.seat.studentName?.trim().isNotEmpty == true
                ? widget.seat.studentName!.trim()
                : 'Assigned Student';
          }
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _isResolvingStudent = false;
          if (widget.seat.isOccupied && (studentName == null || studentName!.isEmpty)) {
            studentName = widget.seat.studentName?.trim().isNotEmpty == true
                ? widget.seat.studentName!.trim()
                : 'Assigned Student';
          }
        });
      }
    }
  }

  Future<void> _loadStudentName() async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null) return;
    if (mounted) setState(() => _isResolvingStudent = true);

    try {
      final doc = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('students')
          .doc(widget.seat.studentId)
          .get();
      if (doc.exists && mounted) {
        final d = doc.data();
        final status = (d?['membershipStatus'] ?? '').toString().toLowerCase();
        setState(() {
          resolvedStudentId = doc.id;
          studentName = (d?['name'] ?? 'Assigned Student').toString();
          isStaleInactiveStudent =
              !widget.seat.isOccupied && (status == 'inactive' || status == 'archived');
          _isResolvingStudent = false;
        });
        return;
      }
    } catch (_) {}

    // Doc missing or lookup failed — fall back to seatId query instead of spinning on "Loading..." forever
    await _lookupStudentBySeat();
  }

  void _showRenameSeatDialog() {
    final controller = TextEditingController(text: widget.seat.label);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Rename Seat'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Seat Name / Number',
            border: OutlineInputBorder(),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              final newName = controller.text.trim();
              if (newName.isEmpty) return;
              final libraryId = ref.read(currentLibraryIdProvider);
              if (libraryId == null) return;

              await ref.read(seatRepositoryProvider).updateSeatLabel(
                    libraryId,
                    widget.sectionId,
                    widget.seat.id,
                    newName,
                  );

              if (ctx.mounted) Navigator.pop(ctx);
              if (mounted) {
                final messenger = ScaffoldMessenger.of(context);
                Navigator.pop(context);
                messenger.showSnackBar(
                  SnackBar(content: Text('Seat renamed to "$newName"')),
                );
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _changeStatus(SeatStatus newStatus, {String? reason}) async {
    setState(() => isLoading = true);
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null) return;

    try {
      final updates = <String, dynamic>{
        'status': newStatus.name,
        'updatedAt': FieldValue.serverTimestamp(),
      };

      if (reason != null && reason.trim().isNotEmpty) {
        updates['statusReason'] = reason.trim();
      } else if (newStatus == SeatStatus.available) {
        updates['statusReason'] = FieldValue.delete();
      }

      if (newStatus == SeatStatus.available) {
        updates['studentId'] = null;
        updates['studentName'] = FieldValue.delete();
        updates['assignedAt'] = FieldValue.delete();
        updates['vacatedAt'] = FieldValue.serverTimestamp();
        updates['reservationType'] = FieldValue.delete();
        updates['reservedCandidateId'] = FieldValue.delete();
        updates['reservedCandidateName'] = FieldValue.delete();
        updates['reservationExpiresAt'] = FieldValue.delete();
      } else if (newStatus == SeatStatus.maintenance) {
        updates['reservationType'] = FieldValue.delete();
        updates['reservedCandidateId'] = FieldValue.delete();
        updates['reservedCandidateName'] = FieldValue.delete();
        updates['reservationExpiresAt'] = FieldValue.delete();
      }

      String? notifiedOccupantId;
      final firestore = FirebaseFirestore.instance;
      final seatRef = firestore
          .collection('libraries')
          .doc(libraryId)
          .collection('sections')
          .doc(widget.sectionId)
          .collection('seats')
          .doc(widget.seat.id);

      await firestore.runTransaction((tx) async {
        final seatSnap = await tx.get(seatRef);
        final currentOccupantId = (seatSnap.data()?['studentId'] as String?) ?? widget.seat.studentId;
        final currentStatus = seatSnap.data()?['status'] as String? ?? widget.seat.status.name;

        if (currentStatus == SeatStatus.occupied.name && newStatus != SeatStatus.occupied) {
          updates['studentId'] = null;
          updates['studentName'] = FieldValue.delete();
          updates['assignedAt'] = FieldValue.delete();
          updates['vacatedAt'] = FieldValue.serverTimestamp();

          if (currentOccupantId != null && currentOccupantId.isNotEmpty) {
            final studentRef = firestore
                .collection('libraries')
                .doc(libraryId)
                .collection('students')
                .doc(currentOccupantId);
            final studentSnap = await tx.get(studentRef);
            if (studentSnap.exists) {
              tx.update(studentRef, {
                'seatId': null,
                'sectionId': null,
                'previousSeatId': widget.seat.id,
                'updatedAt': FieldValue.serverTimestamp(),
              });
            }
            if (newStatus == SeatStatus.maintenance) {
              notifiedOccupantId = currentOccupantId;
            }
          }
        }

        tx.update(seatRef, updates);
      });

      if (notifiedOccupantId != null) {
        AppNotificationService.sendNotification(
          libraryId: libraryId,
          title: 'Desk Maintenance Notice',
          body: '${SeatHelper.formatDeskLabel(seatId: widget.seat.id, rawLabel: widget.seat.label)} has been placed under maintenance. Please visit reception for immediate temporary desk reallocation.',
          type: 'seat',
          targetRole: 'student',
          targetUserId: notifiedOccupantId!,
          actionRoute: '/student/home',
        );
      }

      WaitingListEntry? candidate;
      if (newStatus == SeatStatus.available) {
        final promoService = ref.read(waitingListPromotionServiceProvider);
        candidate = await promoService.findNextEligibleCandidate(
          libraryId: libraryId,
          sectionId: widget.sectionId,
          seatGender: widget.seat.genderRestriction.name,
        );
      }

      if (mounted) {
        if (candidate != null) {
          await _showWaitingListPromotionDialog(libraryId, candidate);
        }
        if (mounted) {
          final messenger = ScaffoldMessenger.of(context);
          Navigator.pop(context);
          messenger.showSnackBar(
            SnackBar(
              content: Text('Seat ${widget.seat.label} → ${newStatus.name}'),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        AppSnackbar.showError(context, e);
      }
    }
    if (mounted) setState(() => isLoading = false);
  }

  Future<void> _showWaitingListPromotionDialog(
    String libraryId,
    WaitingListEntry candidate,
  ) async {
    final libraryAsync = ref.read(currentLibraryProvider);
    final libraryName = libraryAsync.value?.name.isNotEmpty == true ? libraryAsync.value!.name : 'Study Library';
    final promoService = ref.read(waitingListPromotionServiceProvider);

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogCtx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        titlePadding: EdgeInsets.zero,
        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: Theme.of(dialogCtx).colorScheme.primary,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
          ),
          child: const Row(
            children: [
              Icon(Icons.queue_play_next, color: Colors.amber, size: 24),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Waiting List Match Found!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Seat ${widget.seat.label} is now available. The next candidate in queue matches this seat:',
              style: TextStyle(fontSize: 13, color: Theme.of(dialogCtx).colorScheme.onSurface),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(dialogCtx).brightness == Brightness.dark
                    ? Colors.white.withValues(alpha: 0.06)
                    : const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Theme.of(dialogCtx).brightness == Brightness.dark
                      ? Colors.white.withValues(alpha: 0.16)
                      : const Color(0xFFE2E8F0),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.person, size: 16, color: Theme.of(dialogCtx).colorScheme.primary),
                      const SizedBox(width: 6),
                      Text(
                        candidate.studentName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.phone, size: 14, color: Colors.grey),
                      const SizedBox(width: 6),
                      Text(
                        candidate.studentPhone,
                        style: TextStyle(fontSize: 12, color: Theme.of(dialogCtx).colorScheme.onSurface),
                      ),
                    ],
                  ),
                  if (candidate.notes != null && candidate.notes!.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Note: ${candidate.notes}',
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Would you like to assign this seat directly or alert them on WhatsApp?',
              style: TextStyle(fontSize: 12, color: Theme.of(dialogCtx).colorScheme.onSurfaceVariant),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: const Text('Keep Available', style: TextStyle(color: Colors.grey)),
          ),
          if (candidate.studentPhone.trim().isNotEmpty)
            OutlinedButton.icon(
              icon: const Icon(Icons.phone_outlined, size: 16),
              label: const Text('Call'),
              onPressed: () {
                ExternalLinkHelper.dialPhone(
                  dialogCtx,
                  phone: candidate.studentPhone,
                );
              },
            ),
          OutlinedButton.icon(
            icon: const Icon(Icons.chat, size: 16, color: Color(0xFF25D366)),
            label: const Text('WhatsApp', style: TextStyle(color: Color(0xFF25D366))),
            onPressed: () async {
              await WaitingListPromotionService.launchWhatsAppNotification(
                entry: candidate,
                seatLabel: widget.seat.label,
                libraryName: libraryName,
                sectionName: widget.sectionId,
                libraryHelpline: libraryAsync.value?.phone,
                libraryAddress: libraryAsync.value?.address,
                adminTemplate: libraryAsync.value?.waitingListNotificationTemplate,
                context: context,
              );
            },
          ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(dialogCtx).colorScheme.primary,
              foregroundColor: Colors.white,
            ),
            icon: const Icon(Icons.check_circle, size: 16),
            label: const Text('Assign Now'),
            onPressed: () async {
              Navigator.pop(dialogCtx);
              try {
                await promoService.assignSeatToCandidate(
                  libraryId: libraryId,
                  entry: candidate,
                  sectionId: widget.sectionId,
                  seatId: widget.seat.id,
                  seatLabel: widget.seat.label,
                );
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Seat ${widget.seat.label} assigned to ${candidate.studentName}!'),
                      backgroundColor: Colors.green[800],
                    ),
                  );
                }
              } catch (e) {
                if (mounted) {
                  AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'seat');
                }
              }
            },
          ),
        ],
      ),
    );
  }

  Future<void> _vacateSeat() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Vacate Seat'),
        content: Text(
          'Remove ${studentName ?? "student"} from seat ${widget.seat.label}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Vacate'),
          ),
        ],
      ),
    );
    if (confirm == true) {
      await _changeStatus(SeatStatus.available);
    }
  }

  void _showTransferSheet() {
    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => _SeatTransferSheet(
        sourceSeat: widget.seat,
        sourceSectionId: widget.sectionId,
        studentName: studentName,
        onTransferred: () {
          if (mounted) {
            Navigator.pop(context);
          }
        },
      ),
    );
  }

  void _showDirectSwapSheet() {
    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => _SeatDirectSwapSheet(
        sourceSeat: widget.seat,
        sourceSectionId: widget.sectionId,
        studentName: studentName,
        onSwapped: () {
          if (mounted) {
            Navigator.pop(context);
          }
        },
      ),
    );
  }

  void _showAssignStudentSheet() {
    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => _SeatAssignStudentSheet(
        seat: widget.seat,
        sectionId: widget.sectionId,
        onAssigned: () {
          if (mounted) {
            Navigator.pop(context);
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final library = ref.watch(currentLibraryProvider).value;
    final sections = ref.watch(sectionsProvider).value ?? const <SectionModel>[];
    SectionModel? currentSection;
    for (final s in sections) {
      if (s.id == widget.sectionId) {
        currentSection = s;
        break;
      }
    }
    final resolvedAmenities = AmenityCatalog.resolveEffectiveAmenities(
      library: library,
      section: currentSection,
      seat: widget.seat,
    );
    final subtitleParts = <String>[
      currentSection?.name ?? 'Study Hall',
      if (currentSection?.floor?.isNotEmpty == true) currentSection!.floor!,
      if (widget.seat.genderRestriction == GenderRestriction.male) 'Boys Zone',
      if (widget.seat.genderRestriction == GenderRestriction.female) 'Girls Zone',
    ];

    final isOccupied = widget.seat.isOccupied ||
        (!isStaleInactiveStudent && studentName != null && studentName!.isNotEmpty);
    final effectiveStatus = isOccupied ? SeatStatus.occupied : widget.seat.effectiveStatus;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16,
        right: 16,
        top: 24,
      ),
      child: isLoading
          ? const SizedBox(
              height: 100,
              child: Center(child: CircularProgressIndicator()),
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: _getStatusColor(effectiveStatus)
                                .withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.event_seat,
                            color: _getStatusColor(effectiveStatus),
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  SeatHelper.formatDeskLabel(
                                    seatId: widget.seat.id,
                                    rawLabel: widget.seat.label,
                                  ),
                                  style: theme.textTheme.headlineSmall
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(width: 4),
                                IconButton(
                                  icon: const Icon(
                                    Icons.edit_outlined,
                                    size: 18,
                                  ),
                                  tooltip: 'Rename Seat',
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                  onPressed: _showRenameSeatDialog,
                                ),
                              ],
                            ),
                            Text(
                              subtitleParts.join(' • '),
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Chip(
                      label: Text(
                        effectiveStatus.name.toUpperCase(),
                        style: TextStyle(
                          color: _getStatusColor(effectiveStatus),
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                      backgroundColor: _getStatusColor(effectiveStatus)
                          .withValues(alpha: 0.15),
                    ),
                  ],
                ),
                if (widget.seat.statusReason?.isNotEmpty == true) ...[
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: _getStatusColor(effectiveStatus).withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: _getStatusColor(effectiveStatus).withValues(alpha: 0.3),
                      ),
                    ),
                    child: Text(
                      widget.seat.statusReason!,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _getStatusColor(effectiveStatus),
                      ),
                    ),
                  ),
                ],
                if (resolvedAmenities.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: resolvedAmenities.map((item) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(item.icon, size: 13, color: theme.colorScheme.primary),
                            const SizedBox(width: 5),
                            Text(item.shortLabel, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ],
                const SizedBox(height: 20),

                // Stale inactive link warning (seat doc is available, but an inactive student still points to it)
                if (!isOccupied && isStaleInactiveStudent && studentName != null && resolvedStudentId != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF3C7),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFF59E0B)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.warning_amber_rounded, color: Color(0xFFD97706)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Inactive Student Linked: $studentName',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: Color(0xFF92400E),
                                ),
                              ),
                              const Text(
                                'This desk is Available, but this inactive profile still references it.',
                                style: TextStyle(fontSize: 11.5, color: Color(0xFF78350F)),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFFD97706),
                            foregroundColor: Colors.white,
                            visualDensity: VisualDensity.compact,
                          ),
                          onPressed: () async {
                            final libraryId = ref.read(currentLibraryIdProvider);
                            if (libraryId == null) return;
                            final messenger = ScaffoldMessenger.of(context);
                            setState(() => isLoading = true);
                            try {
                              await ref.read(seatRepositoryProvider).unassignStudent(
                                    libraryId: libraryId,
                                    sectionId: widget.sectionId,
                                    seatId: widget.seat.id,
                                    studentId: resolvedStudentId!,
                                  );
                              if (mounted) {
                                setState(() {
                                  studentName = null;
                                  resolvedStudentId = null;
                                  isStaleInactiveStudent = false;
                                  isLoading = false;
                                });
                                messenger.showSnackBar(
                                  const SnackBar(
                                    content: Text('Released stale seat link.'),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                              }
                            } catch (e) {
                              if (mounted) {
                                setState(() => isLoading = false);
                                messenger.showSnackBar(
                                  SnackBar(
                                    content: Text('Failed to release seat link: $e'),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            }
                          },
                          child: const Text('Release'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],

                // Reservation Details Card (when desk is RESERVED)
                if (!isOccupied && effectiveStatus == SeatStatus.reserved) ...[
                  Builder(
                    builder: (context) {
                      final candidateId = widget.seat.reservedCandidateId?.trim() ?? '';
                      final holderName = (_resolvedHolderName != null && _resolvedHolderName!.isNotEmpty)
                          ? _resolvedHolderName!
                          : (widget.seat.reservedCandidateName?.trim().isNotEmpty == true
                              ? widget.seat.reservedCandidateName!.trim()
                              : (widget.seat.statusReason?.trim().isNotEmpty == true
                                  ? widget.seat.statusReason!.trim()
                                  : (candidateId.isNotEmpty
                                      ? (_isResolvingHolder ? 'Resolving holder...' : 'Applicant Hold (Unregistered)')
                                      : 'Manual Admin Hold')));
                      final rawType = (widget.seat.reservationType ?? '').toLowerCase();
                      final typeLabel = (rawType.contains('registration') || rawType.contains('soft') || rawType.contains('hold'))
                          ? 'Registration Hold'
                          : (rawType.contains('waitlist')
                              ? 'Waitlist Hold'
                              : ((rawType.contains('freeze') || rawType.contains('leave'))
                                  ? 'Study Leave Hold'
                                  : (candidateId.isNotEmpty ? 'Candidate Hold' : 'Admin Reserved')));
                      final expiresAt = widget.seat.reservationExpiresAt;
                      String expiryText = 'No auto-expiry (Manual Hold)';
                      if (expiresAt != null) {
                        final diff = expiresAt.difference(DateTime.now());
                        final timeStr = DateFormat('hh:mm a').format(expiresAt);
                        if (diff.isNegative) {
                          expiryText = 'Expired at $timeStr';
                        } else if (diff.inHours >= 1) {
                          expiryText = 'Expires in ${diff.inHours}h ${diff.inMinutes.remainder(60)}m ($timeStr)';
                        } else {
                          expiryText = 'Expires in ${diff.inMinutes.clamp(1, 59)}m ($timeStr)';
                        }
                      }
                      final isDarkCard = Theme.of(context).brightness == Brightness.dark;

                      return Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: isDarkCard ? const Color(0xFF451A03).withValues(alpha: 0.45) : const Color(0xFFFFFBEB),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: const Color(0xFFF59E0B).withValues(alpha: 0.6)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 18,
                                  backgroundColor: const Color(0xFFF59E0B).withValues(alpha: 0.2),
                                  child: const Icon(Icons.bookmark_added_rounded, color: Color(0xFFD97706), size: 20),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Reserved for: $holderName',
                                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '$typeLabel • $expiryText',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: isDarkCard ? Colors.amber.shade200 : const Color(0xFF92400E),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                FilledButton.tonalIcon(
                                  onPressed: isLoading ? null : () => _changeStatus(SeatStatus.available),
                                  icon: const Icon(Icons.lock_open_rounded, size: 16),
                                  label: const Text('Release Hold', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold)),
                                  style: FilledButton.styleFrom(
                                    visualDensity: VisualDensity.compact,
                                    backgroundColor: const Color(0xFFFEF3C7),
                                    foregroundColor: const Color(0xFF92400E),
                                  ),
                                ),
                                if (_resolvedHolderRoute != null)
                                  OutlinedButton.icon(
                                    onPressed: () {
                                      final targetRoute = _resolvedHolderRoute!;
                                      Navigator.pop(context);
                                      context.go(targetRoute);
                                    },
                                    icon: const Icon(Icons.person_search_rounded, size: 16),
                                    label: Text(_resolvedHolderActionLabel, style: const TextStyle(fontSize: 12.5)),
                                    style: OutlinedButton.styleFrom(visualDensity: VisualDensity.compact),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                ],

                // Student info (if occupied)
                if (isOccupied) ...[
                  Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        child: Text(
                          studentName != null
                              ? studentName![0].toUpperCase()
                              : '?',
                        ),
                      ),
                      title: Text(
                        studentName ?? (_isResolvingStudent ? 'Loading...' : 'Assigned Student'),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: widget.seat.reservationType == 'study_leave' || widget.seat.reservationType == 'freeze'
                          ? const Text('🟡 On Study Vacation / Leave (Pass Frozen)', style: TextStyle(color: Color(0xFFD97706), fontWeight: FontWeight.bold))
                          : const Text('Currently assigned'),
                      trailing: (resolvedStudentId ?? widget.seat.studentId) != null
                          ? TextButton(
                              onPressed: () {
                                final targetId = resolvedStudentId ?? widget.seat.studentId!;
                                Navigator.pop(context);
                                context.go('/admin/students/$targetId');
                              },
                              child: const Text('View'),
                            )
                          : null,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],

                // Actions
                const Text(
                  'Actions',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 8),

                // Change Status
                ListTile(
                  leading: const Icon(Icons.swap_horiz_rounded),
                  title: const Text('Change Status'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => _showStatusPicker(),
                ),

                ListTile(
                  leading: const Icon(
                    Icons.checklist_rounded,
                    color: Colors.brown,
                  ),
                  title: const Text('Select for Bulk Actions'),
                  trailing: const Icon(Icons.check_box_outline_blank, size: 16),
                  onTap: () {
                    Navigator.pop(context);
                    ref
                        .read(selectedSeatsProvider.notifier)
                        .toggleSelection(widget.seat.id, widget.sectionId);
                  },
                ),

                if (widget.seat.isOccupied) ...[
                  ListTile(
                    leading: const Icon(
                      Icons.touch_app_rounded,
                      color: Colors.indigo,
                    ),
                    title: const Text('2-Tap Move / Swap on Map'),
                    subtitle: const Text('Tap destination desk directly on the floor plan'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      final sId = widget.seat.studentId ?? widget.preloadedStudent?.id ?? '';
                      if (sId.isEmpty) return;
                      final sName = widget.preloadedStudent?.name ?? widget.seat.studentName ?? 'Student';
                      ref.read(pendingSeatMoveProvider.notifier).startMove(
                            PendingSeatMove(
                              sourceSeat: widget.seat,
                              sourceSectionId: widget.sectionId,
                              studentId: sId,
                              studentName: sName,
                            ),
                          );
                      Navigator.pop(context);
                    },
                  ),
                  ListTile(
                    leading: const Icon(
                      Icons.drive_file_move_outline,
                      color: Colors.teal,
                    ),
                    title: const Text('Transfer to Another Seat'),
                    subtitle: const Text('Move student to an available seat'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: _showTransferSheet,
                  ),
                  ListTile(
                    leading: Icon(
                      Icons.swap_horiz_rounded,
                      color: Colors.deepPurple.shade600,
                    ),
                    title: const Text('Direct Swap with Occupant (A ⇄ B)'),
                    subtitle: const Text('Exchange desks with another enrolled student'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: _showDirectSwapSheet,
                  ),
                  ListTile(
                    leading: Icon(
                      Icons.person_remove_rounded,
                      color: theme.colorScheme.error,
                    ),
                    title: Text(
                      'Vacate Seat',
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                    onTap: _vacateSeat,
                  ),
                ],

                if (effectiveStatus == SeatStatus.available) ...[
                  _buildRestorePreviousOccupantCard(context, theme),
                  ListTile(
                    leading: const Icon(Icons.person_add_rounded, color: Color(0xFF10B981)),
                    title: const Text('Assign Student'),
                    subtitle: const Text('Pick and allocate an active student to this desk'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: _showAssignStudentSheet,
                  ),
                ],

                ListTile(
                  leading: Icon(Icons.tune_rounded, color: theme.colorScheme.primary),
                  title: const Text('Desk-Specific Amenities'),
                  subtitle: Text(
                    widget.seat.amenities.isEmpty
                        ? 'Inheriting section & library amenities'
                        : '${widget.seat.amenities.length} extra desk amenities tagged',
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: _showDeskAmenitiesDialog,
                ),

                const SizedBox(height: 24),
              ],
            ),
    );
  }

  Widget _buildRestorePreviousOccupantCard(BuildContext context, ThemeData theme) {
    final allStudents = ref.watch(studentsStreamProvider).value ?? const <StudentModel>[];
    final previousMatches = allStudents.where((s) {
      if (s.membershipStatus == MembershipStatus.archived ||
          s.membershipStatus == MembershipStatus.blocked) {
        return false;
      }
      final hasSeat = s.seatId != null && s.seatId!.isNotEmpty;
      if (hasSeat) return false;
      return s.previousSeatId == widget.seat.id;
    }).toList()
      ..sort((a, b) {
        final aDt = a.updatedAt ?? a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final bDt = b.updatedAt ?? b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return bDt.compareTo(aDt);
      });

    if (previousMatches.isEmpty) return const SizedBox.shrink();
    final prev = previousMatches.first;
    final statusLabel = prev.membershipStatus.name.toUpperCase();
    final isExpired = prev.membershipStatus == MembershipStatus.expired ||
        prev.membershipStatus == MembershipStatus.inactive;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF0D9488).withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFF0D9488).withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: const Color(0xFF0D9488).withValues(alpha: 0.16),
            child: const Icon(Icons.history_rounded, color: Color(0xFF0D9488), size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        prev.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                      decoration: BoxDecoration(
                        color: (isExpired ? Colors.orange : const Color(0xFF10B981))
                            .withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        statusLabel,
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          color: isExpired ? Colors.orange.shade800 : const Color(0xFF047857),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  'Previously on this desk${prev.phone.isNotEmpty ? " • ${prev.phone}" : ""}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          FilledButton.tonalIcon(
            onPressed: isLoading ? null : () => _restorePreviousOccupant(prev),
            icon: const Icon(Icons.restore_rounded, size: 16),
            label: const Text('Restore'),
          ),
        ],
      ),
    );
  }

  Future<void> _restorePreviousOccupant(StudentModel student) async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || libraryId.isEmpty) return;

    final isExpired = student.membershipStatus == MembershipStatus.expired ||
        student.membershipStatus == MembershipStatus.inactive;
    final deskLabel = SeatHelper.formatDeskLabel(
      seatId: widget.seat.id,
      rawLabel: widget.seat.label,
    );

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Restore Previous Desk'),
        content: Text(
          'Restore ${student.name} back to $deskLabel?'
          '${isExpired ? "\n\nNote: This student's membership is currently ${student.membershipStatus.name.toUpperCase()}." : ""}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Restore Desk'),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;
    setState(() => isLoading = true);
    try {
      await ref.read(seatRepositoryProvider).assignStudent(
            libraryId,
            widget.sectionId,
            widget.seat.id,
            student.id,
            studentUserId: student.userId,
          );
      if (mounted) {
        final messenger = ScaffoldMessenger.of(context);
        Navigator.pop(context);
        messenger.showSnackBar(
          SnackBar(
            content: Text('${student.name} restored to $deskLabel!'),
            backgroundColor: const Color(0xFF10B981),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'seat');
      }
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void _showDeskAmenitiesDialog() {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null) return;
    final selectedIds = widget.seat.amenities.map(AmenityCatalog.normalizeId).toSet();

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Desk-Specific Amenities'),
          content: SingleChildScrollView(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: AmenityCatalog.canonicalItems.map((item) {
                final isSelected = selectedIds.contains(item.id);
                return FilterChip(
                  avatar: Icon(item.icon, size: 15),
                  label: Text(item.shortLabel),
                  selected: isSelected,
                  onSelected: (val) {
                    setDialogState(() {
                      if (val) {
                        selectedIds.add(item.id);
                      } else {
                        selectedIds.remove(item.id);
                      }
                    });
                  },
                );
              }).toList(),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            FilledButton(
              onPressed: () async {
                Navigator.pop(ctx);
                await ref.read(seatRepositoryProvider).updateSeatAmenities(
                      libraryId: libraryId,
                      sectionId: widget.sectionId,
                      seatId: widget.seat.id,
                      amenities: selectedIds.toList(),
                    );
                if (mounted) {
                  final messenger = ScaffoldMessenger.of(context);
                  Navigator.pop(context);
                  messenger.showSnackBar(
                    const SnackBar(content: Text('Desk amenities updated.')),
                  );
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  void _showStatusPicker() {
    showDialog(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: const Text('Change Status'),
        children: SeatStatus.values
            .where((status) => status != SeatStatus.occupied)
            .map((status) {
          final isCurrentStatus = status == widget.seat.status;
          return SimpleDialogOption(
            onPressed: isCurrentStatus
                ? null
                : () async {
                    Navigator.pop(ctx);
                    if (status == SeatStatus.reserved || status == SeatStatus.maintenance) {
                      final reasonCtrl = TextEditingController(text: widget.seat.statusReason ?? '');
                      final confirmed = await showDialog<String>(
                        context: context,
                        builder: (rCtx) => AlertDialog(
                          title: Text(
                            status == SeatStatus.maintenance
                                ? 'Maintenance Notice'
                                : 'Reservation Note',
                          ),
                          content: TextField(
                            controller: reasonCtrl,
                            decoration: InputDecoration(
                              labelText: 'Reason / Note (Optional)',
                              hintText: status == SeatStatus.maintenance
                                  ? 'e.g., Power socket repair'
                                  : 'e.g., Held for evening admission',
                              border: const OutlineInputBorder(),
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(rCtx, ''),
                              child: const Text('Skip'),
                            ),
                            FilledButton(
                              onPressed: () => Navigator.pop(rCtx, reasonCtrl.text.trim()),
                              child: const Text('Confirm'),
                            ),
                          ],
                        ),
                      );
                      await _changeStatus(status, reason: confirmed);
                    } else {
                      await _changeStatus(status);
                    }
                  },
            child: Row(
              children: [
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: _getStatusColor(status),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  status.name.toUpperCase(),
                  style: TextStyle(
                    fontWeight: isCurrentStatus
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: isCurrentStatus ? Colors.grey : null,
                  ),
                ),
                if (isCurrentStatus) ...[
                  const SizedBox(width: 8),
                  const Text(
                    '(current)',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Color _getStatusColor(SeatStatus status) {
    switch (status) {
      case SeatStatus.available:
        return Colors.green;
      case SeatStatus.occupied:
        return Colors.red;
      case SeatStatus.reserved:
        return Colors.amber;
      case SeatStatus.maintenance:
        return Colors.grey;
    }
  }
}

class _SeatTransferSheet extends ConsumerStatefulWidget {
  final SeatModel sourceSeat;
  final String sourceSectionId;
  final String? studentName;
  final VoidCallback onTransferred;

  const _SeatTransferSheet({
    required this.sourceSeat,
    required this.sourceSectionId,
    required this.studentName,
    required this.onTransferred,
  });

  @override
  ConsumerState<_SeatTransferSheet> createState() => _SeatTransferSheetState();
}

class _SeatTransferSheetState extends ConsumerState<_SeatTransferSheet> {
  bool _isTransferring = false;

  Future<void> _transferTo(SeatModel targetSeat, SectionModel targetSection) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirm Transfer'),
        content: Text(
          'Transfer ${widget.studentName ?? "student"} from Seat ${widget.sourceSeat.label} to Seat ${targetSeat.label} in ${targetSection.name}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Transfer'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || widget.sourceSeat.studentId == null) return;

    setState(() => _isTransferring = true);
    try {
      await ref.read(seatRepositoryProvider).transferStudent(
        libraryId,
        widget.sourceSectionId,
        widget.sourceSeat.id,
        targetSection.id,
        targetSeat.id,
        widget.sourceSeat.studentId!,
      );

      if (mounted) {
        final messenger = ScaffoldMessenger.of(context);
        Navigator.pop(context);
        widget.onTransferred();
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              'Transferred to Seat ${targetSeat.label} (${targetSection.name})',
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'seat');
      }
    } finally {
      if (mounted) setState(() => _isTransferring = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final sectionsAsync = ref.watch(sectionsProvider);

    return DraggableScrollableSheet(
      initialChildSize: 0.65,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 12, bottom: 8),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  const Icon(Icons.swap_horiz, color: Colors.teal),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Transfer to Available Seat',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Student: ${widget.studentName ?? "Assigned Student"} (Current: ${widget.sourceSeat.label})',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Divider(),
            if (_isTransferring)
              const Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 16),
                      Text('Transferring seat...'),
                    ],
                  ),
                ),
              )
            else
              Expanded(
                child: sectionsAsync.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (err, _) =>
                      Center(child: Text('Error loading sections: $err')),
                  data: (sections) {
                    if (sections.isEmpty) {
                      return const Center(
                        child: Text('No sections configured.'),
                      );
                    }
                    return ListView.builder(
                      controller: scrollController,
                      itemCount: sections.length,
                      itemBuilder: (ctx, index) {
                        final section = sections[index];
                        return _TransferSectionTile(
                          section: section,
                          sourceSeatId: widget.sourceSeat.id,
                          onSeatSelected: (seat) => _transferTo(seat, section),
                        );
                      },
                    );
                  },
                ),
              ),
          ],
        );
      },
    );
  }
}

class _TransferSectionTile extends ConsumerWidget {
  final SectionModel section;
  final String sourceSeatId;
  final ValueChanged<SeatModel> onSeatSelected;

  const _TransferSectionTile({
    required this.section,
    required this.sourceSeatId,
    required this.onSeatSelected,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seatsAsync = ref.watch(seatsProvider(section.id));

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ExpansionTile(
        initiallyExpanded: true,
        leading: Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: Color(section.color),
            shape: BoxShape.circle,
          ),
        ),
        title: Text(
          section.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: seatsAsync.when(
              loading: () => const Center(
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
              error: (err, _) => Text('Failed to load seats: $err'),
              data: (seats) {
                final availableSeats = seats
                    .where((s) =>
                        s.status == SeatStatus.available &&
                        s.id != sourceSeatId &&
                        !s.id.startsWith('missing_'))
                    .toList()
                  ..sort(SeatHelper.compareSeats);

                if (availableSeats.isEmpty) {
                  return const Text(
                    'No available seats in this section.',
                    style: TextStyle(
                      fontSize: 13,
                      fontStyle: FontStyle.italic,
                      color: Colors.grey,
                    ),
                  );
                }

                return Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: availableSeats.map((seat) {
                    return ActionChip(
                      avatar: const Icon(
                        Icons.event_seat,
                        size: 16,
                        color: Colors.green,
                      ),
                      label: Text(
                        seat.label,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      onPressed: () => onSeatSelected(seat),
                    );
                  }).toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SeatDirectSwapSheet extends ConsumerStatefulWidget {
  final SeatModel sourceSeat;
  final String sourceSectionId;
  final String? studentName;
  final VoidCallback onSwapped;

  const _SeatDirectSwapSheet({
    required this.sourceSeat,
    required this.sourceSectionId,
    required this.studentName,
    required this.onSwapped,
  });

  @override
  ConsumerState<_SeatDirectSwapSheet> createState() => _SeatDirectSwapSheetState();
}

class _SeatDirectSwapSheetState extends ConsumerState<_SeatDirectSwapSheet> {
  bool _isSwapping = false;

  Future<void> _swapWith(SeatModel targetSeat, SectionModel targetSection, String? targetStudentName) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirm Direct Seat Swap'),
        content: Text(
          'Directly swap desks between:\n\n'
          '• ${widget.studentName ?? "Student A"} (Seat ${widget.sourceSeat.label})\n'
          '  ⇅\n'
          '• ${targetStudentName ?? "Student B"} (Seat ${targetSeat.label} in ${targetSection.name})?\n\n'
          'Both students and seats will be updated atomically.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.deepPurple),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Confirm Swap'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null ||
        widget.sourceSeat.studentId == null ||
        targetSeat.studentId == null) {
      return;
    }

    setState(() => _isSwapping = true);
    try {
      await ref.read(seatRepositoryProvider).swapStudents(
        libraryId: libraryId,
        sectionAId: widget.sourceSectionId,
        seatAId: widget.sourceSeat.id,
        studentAId: widget.sourceSeat.studentId!,
        sectionBId: targetSection.id,
        seatBId: targetSeat.id,
        studentBId: targetSeat.studentId!,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Swapped Seat ${widget.sourceSeat.label} and Seat ${targetSeat.label} successfully!',
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
        widget.onSwapped();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to swap desks: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSwapping = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final sectionsAsync = ref.watch(sectionsProvider);

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.3,
      maxChildSize: 0.85,
      expand: false,
      builder: (ctx, scrollController) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Direct Occupant Swap (A ⇄ B)',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Exchange Seat ${widget.sourceSeat.label} with another occupied desk',
                          style: const TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Divider(),
            if (_isSwapping)
              const Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 16),
                      Text('Executing atomic seat swap...'),
                    ],
                  ),
                ),
              )
            else
              Expanded(
                child: sectionsAsync.when(
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (err, _) => Center(child: Text(AppErrorFormatter.toUserFriendly(err), textAlign: TextAlign.center)),
                  data: (sections) {
                    if (sections.isEmpty) {
                      return const Center(child: Text('No sections available.'));
                    }
                    return ListView.builder(
                      controller: scrollController,
                      itemCount: sections.length,
                      itemBuilder: (ctx, index) {
                        final section = sections[index];
                        return _SwapSectionTile(
                          section: section,
                          sourceSeatId: widget.sourceSeat.id,
                          onSeatSelected: (seat, targetName) => _swapWith(seat, section, targetName),
                        );
                      },
                    );
                  },
                ),
              ),
          ],
        );
      },
    );
  }
}

class _SwapSectionTile extends ConsumerWidget {
  final SectionModel section;
  final String sourceSeatId;
  final void Function(SeatModel seat, String? studentName) onSeatSelected;

  const _SwapSectionTile({
    required this.section,
    required this.sourceSeatId,
    required this.onSeatSelected,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seatsAsync = ref.watch(seatsProvider(section.id));
    final studentsList = ref.watch(studentsStreamProvider).value ?? [];

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ExpansionTile(
        initiallyExpanded: true,
        leading: Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: Color(section.color),
            shape: BoxShape.circle,
          ),
        ),
        title: Text(
          section.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: seatsAsync.when(
              loading: () => const Center(
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
              error: (err, _) => Text('Failed to load seats: $err'),
              data: (seats) {
                final occupiedSeats = seats
                    .where((s) =>
                        s.isOccupied &&
                        s.id != sourceSeatId &&
                        s.studentId != null &&
                        s.studentId!.isNotEmpty &&
                        !s.id.startsWith('missing_'))
                    .toList()
                  ..sort(SeatHelper.compareSeats);

                if (occupiedSeats.isEmpty) {
                  return const Text(
                    'No other occupied seats in this section.',
                    style: TextStyle(
                      fontSize: 13,
                      fontStyle: FontStyle.italic,
                      color: Colors.grey,
                    ),
                  );
                }

                return Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: occupiedSeats.map((seat) {
                    final student = studentsList.where((st) => st.id == seat.studentId).firstOrNull;
                    final studentName = student?.name ?? 'Student';
                    final shortName = studentName.split(' ').first;

                    return ActionChip(
                      avatar: const Icon(
                        Icons.swap_horiz_rounded,
                        size: 16,
                        color: Colors.deepPurple,
                      ),
                      label: Text(
                        '${seat.label} ($shortName)',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      onPressed: () => onSeatSelected(seat, studentName),
                    );
                  }).toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SeatAssignStudentSheet extends ConsumerStatefulWidget {
  final SeatModel seat;
  final String sectionId;
  final VoidCallback onAssigned;

  const _SeatAssignStudentSheet({
    required this.seat,
    required this.sectionId,
    required this.onAssigned,
  });

  @override
  ConsumerState<_SeatAssignStudentSheet> createState() => _SeatAssignStudentSheetState();
}

class _SeatAssignStudentSheetState extends ConsumerState<_SeatAssignStudentSheet> {
  String _searchQuery = '';
  bool _onlyUnassigned = true;
  bool _isAssigning = false;

  @override
  Widget build(BuildContext context) {
    final libraryId = ref.watch(currentLibraryIdProvider);
    final studentsAsync = ref.watch(studentsStreamProvider);
    final theme = Theme.of(context);

    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.45,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 12, bottom: 8),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                children: [
                  const Icon(Icons.person_add_rounded, color: Color(0xFF10B981)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Assign Student to ${SeatHelper.formatDeskLabel(seatId: widget.seat.id, rawLabel: widget.seat.label)}',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Pick an enrolled student to allocate this seat',
                          style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search student by name or phone...',
                  prefixIcon: const Icon(Icons.search, size: 20),
                  isDense: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                ),
                onChanged: (val) => setState(() => _searchQuery = val.trim().toLowerCase()),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _onlyUnassigned ? 'Showing unassigned students' : 'Showing all students',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  FilterChip(
                    label: const Text('Unassigned Only', style: TextStyle(fontSize: 11)),
                    selected: _onlyUnassigned,
                    onSelected: (val) => setState(() => _onlyUnassigned = val),
                  ),
                ],
              ),
            ),
            const Divider(height: 12),
            Expanded(
              child: studentsAsync.when(
                data: (allStudents) {
                  final filtered = allStudents.where((s) {
                    if (s.membershipStatus == MembershipStatus.archived ||
                        s.membershipStatus == MembershipStatus.blocked) {
                      return false;
                    }
                    if (_onlyUnassigned && (s.seatId != null && s.seatId!.isNotEmpty)) {
                      return false;
                    }
                    if (_searchQuery.isNotEmpty) {
                      final nameMatch = s.name.toLowerCase().contains(_searchQuery);
                      final phoneMatch = s.phone.contains(_searchQuery);
                      return nameMatch || phoneMatch;
                    }
                    return true;
                  }).toList()
                    ..sort((a, b) {
                      final aPrev = a.previousSeatId == widget.seat.id ? 0 : 1;
                      final bPrev = b.previousSeatId == widget.seat.id ? 0 : 1;
                      if (aPrev != bPrev) return aPrev.compareTo(bPrev);
                      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
                    });

                  if (filtered.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Text(
                          _searchQuery.isNotEmpty
                              ? 'No students found matching "$_searchQuery".'
                              : 'No unassigned students found. Toggle filter to reassign existing students.',
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ),
                    );
                  }

                  return ListView.separated(
                    controller: scrollController,
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (ctx, idx) {
                      final student = filtered[idx];
                      final hasSeat = student.seatId != null && student.seatId!.isNotEmpty;
                      final wasPreviouslyHere = student.previousSeatId == widget.seat.id && !hasSeat;

                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: student.gender == Gender.female
                              ? Colors.pink.shade100
                              : Colors.blue.shade100,
                          child: Text(
                            student.name.isNotEmpty ? student.name[0].toUpperCase() : '?',
                            style: TextStyle(
                              color: student.gender == Gender.female
                                  ? Colors.pink.shade800
                                  : Colors.blue.shade800,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        title: Row(
                          children: [
                            Flexible(
                              child: Text(
                                student.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ),
                            if (wasPreviouslyHere) ...[
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF0D9488).withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text(
                                  'Previously Here',
                                  style: TextStyle(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF0D9488),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        subtitle: Text(
                          '${student.phone} • ${hasSeat ? "Currently ${SeatHelper.formatDeskLabel(seatId: student.seatId)}" : "No desk"}',
                          style: TextStyle(
                            fontSize: 12,
                            color: hasSeat ? Colors.amber.shade800 : Colors.green.shade700,
                          ),
                        ),
                        trailing: _isAssigning
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : FilledButton.tonal(
                                onPressed: () => _assignToStudent(libraryId, student),
                                child: const Text('Assign'),
                              ),
                      );
                    },
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Error loading students: $e')),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _assignToStudent(String? libraryId, StudentModel student) async {
    if (libraryId == null) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirm Seat Assignment'),
        content: Text(
          'Assign ${student.name} to ${SeatHelper.formatDeskLabel(seatId: widget.seat.id, rawLabel: widget.seat.label)}?\n\n'
          '${(student.seatId != null && student.seatId!.isNotEmpty) ? "Note: Student will be moved from previous ${SeatHelper.formatDeskLabel(seatId: student.seatId)}." : ""}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Confirm Assignment'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    setState(() => _isAssigning = true);
    try {
      await ref.read(seatRepositoryProvider).assignStudent(
        libraryId,
        widget.sectionId,
        widget.seat.id,
        student.id,
        studentUserId: student.userId,
      );

      if (mounted) {
        final messenger = ScaffoldMessenger.of(context);
        Navigator.pop(context);
        widget.onAssigned();
        messenger.showSnackBar(
          SnackBar(
            content: Text('${student.name} assigned to ${SeatHelper.formatDeskLabel(seatId: widget.seat.id, rawLabel: widget.seat.label)}!'),
            backgroundColor: const Color(0xFF10B981),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'seat');
      }
    } finally {
      if (mounted) setState(() => _isAssigning = false);
    }
  }
}



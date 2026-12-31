import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/features/requests/presentation/widgets/bulk_renewal_batch_sheet.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:study_library/services/badge_service.dart';
import 'package:study_library/services/app_notification_service.dart';
import 'package:study_library/services/student_provisioning_service.dart';
import 'package:study_library/features/requests/presentation/providers/request_providers.dart';
import 'package:study_library/features/seats/presentation/providers/seat_providers.dart';
import 'package:study_library/services/image_service.dart';
import 'package:study_library/services/soundbox_service.dart';
import 'package:study_library/services/whatsapp_service.dart';
import 'package:study_library/core/utils/error_formatter.dart';
import 'package:study_library/core/utils/student_ledger_helper.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'request_detail_screen.dart';

/// Data representation of a student request from raw Firestore data.
class StudentRequestItem {
  final String id;
  final String type;
  final String message;
  final String studentName;
  final String studentId;
  final String? studentPhone;
  final String? studentEmail;
  final String? membershipNumber;
  final String? currentSeatLabel;
  final String? currentSectionName;
  final String? targetSeatLabel;
  final String? targetSectionName;
  final String? targetSeatId;
  final String? targetSectionId;
  final String? reason;
  final String status;
  final DateTime? createdAt;
  final String? rejectionReason;
  final String? requestedPlanName;
  final String? requestedPlanId;
  final double? amount;
  final String? paymentMethod;
  final String? paymentModeLabel;
  final String? referenceNumber;
  final String? studentUserId;
  final String? photoUrl;
  final DateTime? cycleStartDate;
  final DateTime? cycleEndDate;

  bool get isPending {
    final s = status.toLowerCase().trim();
    return s == 'pending' ||
        s == 'new' ||
        s == 'desk_payment_pending' ||
        s == 'payment_pending' ||
        s == 'submitted' ||
        s == 'open' ||
        s == 'waiting' ||
        s == 'review' ||
        s == 'under_review' ||
        s.contains('pending');
  }

  const StudentRequestItem({
    required this.id,
    required this.type,
    required this.message,
    required this.studentName,
    required this.studentId,
    this.studentPhone,
    this.studentEmail,
    this.membershipNumber,
    this.currentSeatLabel,
    this.currentSectionName,
    this.targetSeatLabel,
    this.targetSectionName,
    this.targetSeatId,
    this.targetSectionId,
    this.reason,
    required this.status,
    this.createdAt,
    this.rejectionReason,
    this.requestedPlanName,
    this.requestedPlanId,
    this.amount,
    this.paymentMethod,
    this.paymentModeLabel,
    this.referenceNumber,
    this.studentUserId,
    this.photoUrl,
    this.cycleStartDate,
    this.cycleEndDate,
  });

  static String? _asStr(dynamic val) {
    if (val == null) return null;
    final s = val.toString();
    return s;
  }

  factory StudentRequestItem.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? {};
    final rawStudentData = data['studentData'];
    final studentData = rawStudentData is Map
        ? rawStudentData.map((k, v) => MapEntry(k.toString(), v))
        : <String, dynamic>{};

    // Support both direct fields and nested studentData fallback
    String studentName = 'Student';
    final rawName = _asStr(data['studentName'])?.trim();
    final rawNestedName = _asStr(studentData['name'])?.trim();
    if (rawName != null && rawName.isNotEmpty) {
      studentName = rawName;
    } else if (rawNestedName != null && rawNestedName.isNotEmpty) {
      studentName = rawNestedName;
    }

    final rawCurrentSeat = _asStr(data['currentSeatLabel'] ?? data['currentSeatId'] ?? studentData['currentSeatId']);
    final rawTargetSeat = _asStr(data['targetSeatLabel'] ?? data['requestedSeatLabel'] ?? data['targetSeatId'] ?? data['requestedSeatId'] ?? data['seatId'] ?? studentData['targetSeatId'] ?? studentData['seatId']);
    final rawPhoto = _asStr(data['photoUrl'] ?? studentData['photoUrl'] ?? data['photo'] ?? studentData['photo']);

    return StudentRequestItem(
      id: doc.id,
      type: _asStr(data['type']) ?? 'General Request',
      message: _asStr(data['message'] ?? data['reason']) ?? '',
      studentName: studentName,
      studentId: _asStr(data['studentId']) ?? '',
      studentPhone: _asStr(data['studentPhone'] ?? studentData['phone']),
      studentEmail: _asStr(data['email'] ?? data['studentEmail'] ?? studentData['email']),
      membershipNumber: _asStr(data['membershipNumber'] ?? studentData['membershipNumber']),
      currentSeatLabel: rawCurrentSeat != null ? SeatHelper.formatDeskLabel(rawLabel: rawCurrentSeat) : null,
      currentSectionName: _asStr(data['currentSectionName'] ?? studentData['currentSectionName']),
      targetSeatLabel: rawTargetSeat != null ? SeatHelper.formatDeskLabel(rawLabel: rawTargetSeat) : null,
      targetSectionName: _asStr(data['targetSectionName'] ?? data['requestedSectionName'] ?? studentData['targetSectionName'] ?? studentData['requestedSectionName']),
      targetSeatId: _asStr(data['targetSeatId'] ?? data['requestedSeatId'] ?? data['seatId'] ?? studentData['targetSeatId'] ?? studentData['seatId']),
      targetSectionId: _asStr(data['targetSectionId'] ?? data['requestedSectionId'] ?? data['sectionId'] ?? studentData['targetSectionId'] ?? studentData['sectionId']),
      reason: _asStr(data['reason'] ?? data['message']),
      status: (_asStr(data['status']) ?? 'pending').trim().toLowerCase(),
      createdAt: _parseDate(data['createdAt']),
      rejectionReason: _asStr(data['rejectionReason'] ?? data['rejectReason']),
      requestedPlanName: _asStr(data['requestedPlanName'] ?? studentData['requestedPlanName'] ?? data['planName'] ?? studentData['planName']),
      requestedPlanId: _asStr(data['requestedPlanId'] ?? data['planId'] ?? studentData['planId']),
      amount: _asDouble(data['amount'] ?? studentData['amount'] ?? data['proratedFee'] ?? studentData['proratedFee'] ?? data['totalPayable'] ?? data['planPrice'] ?? studentData['planPrice']),
      paymentMethod: _asStr(data['paymentMethod'] ?? data['paymentMode'] ?? data['method']),
      paymentModeLabel: _asStr(data['paymentModeLabel'] ?? data['paymentMode'] ?? data['paymentMethod']),
      referenceNumber: _asStr(data['referenceNumber'] ?? data['reference']),
      studentUserId: _asStr(data['studentUserId'] ?? data['userId'] ?? studentData['userId']),
      photoUrl: rawPhoto,
      cycleStartDate: _parseDate(data['cycleStartDate'] ?? studentData['cycleStartDate']),
      cycleEndDate: _parseDate(data['cycleEndDate'] ?? studentData['cycleEndDate']),
    );
  }

  static double? _asDouble(dynamic val) {
    if (val == null) return null;
    if (val is num) return val.toDouble();
    return double.tryParse(val.toString().trim());
  }

  static DateTime? _parseDate(dynamic date) {
    if (date == null) return null;
    if (date is Timestamp) return date.toDate();
    if (date is DateTime) return date;
    if (date is int) return DateTime.fromMillisecondsSinceEpoch(date);
    if (date is String) return DateTime.tryParse(date);
    return null;
  }
}

/// Stream provider for student requests, sorted in Dart (newest first).
final requestsStreamProvider = StreamProvider.autoDispose<List<StudentRequestItem>>((ref) {
  final libraryId = ref.watch(currentLibraryIdProvider);
  if (libraryId == null || libraryId.isEmpty) {
    return Stream<List<StudentRequestItem>>.value([]).asBroadcastStream();
  }

  return FirebaseFirestore.instance
      .collection('libraries')
      .doc(libraryId)
      .collection('requests')
      .orderBy('createdAt', descending: true)
      .limit(150)
      .snapshots()
      .map((snapshot) {
    final list = <StudentRequestItem>[];
    for (final doc in snapshot.docs) {
      try {
        list.add(StudentRequestItem.fromFirestore(doc));
      } catch (e) {
        debugPrint('Skipping malformed request doc ${doc.id}: $e');
      }
    }

    // Sort in Dart by createdAt descending (no composite index needed)
    list.sort((a, b) {
      final aDate = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      final bDate = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      return bDate.compareTo(aDate);
    });

    return list;
  });
});

/// Screen to view and manage student requests with module-based categorization.
class RequestListScreen extends ConsumerStatefulWidget {
  final String? initialCategory;
  const RequestListScreen({super.key, this.initialCategory});

  @override
  ConsumerState<RequestListScreen> createState() => _RequestListScreenState();
}

class _RequestListScreenState extends ConsumerState<RequestListScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late String _selectedCategory;
  String? _desktopSelectedRequestId;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory ?? 'all';
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant RequestListScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialCategory != null && widget.initialCategory != oldWidget.initialCategory) {
      _selectedCategory = widget.initialCategory!;
    }
  }

  String _categoryLabel(String cat) {
    switch (cat.toLowerCase()) {
      case 'registration':
      case 'admissions':
        return 'Admissions';
      case 'seat_change':
      case 'seats':
        return 'Seat Shifts';
      case 'renewal':
      case 'renewals':
        return 'Plan Renewals';
      case 'due_payment':
      case 'dues':
        return 'Fee Dues';
      case 'profile_update':
      case 'profile':
        return 'Profile Edits';
      default:
        return 'All Types';
    }
  }

  List<StudentRequestItem> _filterByCategory(List<StudentRequestItem> list) {
    if (_selectedCategory == 'all') return list;
    return list.where((item) {
      final t = item.type.toLowerCase().trim();
      switch (_selectedCategory) {
        case 'registration':
        case 'admissions':
          return t == 'registration' ||
              t == 'newregistration' ||
              t == 'new_registration' ||
              t == 'admission';
        case 'seat_change':
        case 'seats':
          return t == 'seat_change' ||
              t == 'seatchange' ||
              t == 'seat_shift' ||
              t == 'desk_change';
        case 'renewal':
        case 'renewals':
          return t == 'renewal' ||
              t == 'plan_renewal' ||
              t == 'planrenewal' ||
              t == 'renewmembership';
        case 'due_payment':
        case 'dues':
          return t == 'due_payment' ||
              t == 'due_clearance' ||
              t == 'duepayment' ||
              t == 'fee_due';
        case 'profile_update':
        case 'profile':
          return t == 'profile_update' || t == 'profileupdate';
        default:
          return true;
      }
    }).toList();
  }

  Widget _buildCategoryChip({
    required String label,
    required int count,
    required bool isSelected,
    required VoidCallback onTap,
    IconData? icon,
    Color? color,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final activeColor = color ?? theme.colorScheme.primary;

    return InkWell(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected
              ? activeColor.withValues(alpha: isDark ? 0.3 : 0.15)
              : (isDark ? Colors.white.withValues(alpha: 0.05) : const Color(0xFFF1F5F9)),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? activeColor : (isDark ? Colors.white10 : const Color(0xFFE2E8F0)),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 14, color: isSelected ? activeColor : theme.colorScheme.onSurfaceVariant),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                color: isSelected ? activeColor : theme.colorScheme.onSurface,
              ),
            ),
            if (count > 0) ...[
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                decoration: BoxDecoration(
                  color: isSelected ? activeColor : (isDark ? Colors.white12 : const Color(0xFFE2E8F0)),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$count',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCrossModuleChip({
    required BuildContext context,
    required String label,
    required IconData icon,
    required int count,
    required Color color,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return InkWell(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: count > 0 ? color.withValues(alpha: 0.5) : (isDark ? Colors.white10 : const Color(0xFFE2E8F0)),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: theme.colorScheme.onSurface),
            ),
            if (count > 0) ...[
              const SizedBox(width: 5),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
                child: Text('$count', style: const TextStyle(fontSize: 9.5, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ],
            const SizedBox(width: 4),
            Icon(Icons.arrow_outward_rounded, size: 11, color: theme.colorScheme.outline),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChips(BuildContext context, List<StudentRequestItem> requests, RequestModuleCounts counts) {
    final theme = Theme.of(context);
    final total = requests.length;
    final admissions = requests.where((r) => r.type.toLowerCase() == 'registration' || r.type.toLowerCase() == 'newregistration').length;
    final seatChanges = requests.where((r) => r.type.toLowerCase() == 'seat_change' || r.type.toLowerCase() == 'seatchange').length;
    final renewals = requests.where((r) => r.type.toLowerCase() == 'renewal' || r.type.toLowerCase() == 'plan_renewal').length;
    final dues = requests.where((r) => r.type.toLowerCase() == 'due_payment' || r.type.toLowerCase() == 'due_clearance').length;
    final profile = requests.where((r) => r.type.toLowerCase() == 'profile_update').length;

    return Container(
      width: double.infinity,
      color: theme.colorScheme.surface,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: [
            _buildCategoryChip(
              label: 'All Modules',
              count: total,
              isSelected: _selectedCategory == 'all',
              onTap: () => setState(() => _selectedCategory = 'all'),
            ),
            const SizedBox(width: 8),
            _buildCategoryChip(
              label: 'Admissions',
              icon: Icons.school_rounded,
              count: admissions,
              color: const Color(0xFF2563EB),
              isSelected: _selectedCategory == 'registration' || _selectedCategory == 'admissions',
              onTap: () => setState(() => _selectedCategory = 'registration'),
            ),
            const SizedBox(width: 8),
            _buildCategoryChip(
              label: 'Seat Shifts',
              icon: Icons.event_seat_rounded,
              count: seatChanges,
              color: const Color(0xFFD97706),
              isSelected: _selectedCategory == 'seat_change' || _selectedCategory == 'seats',
              onTap: () => setState(() => _selectedCategory = 'seat_change'),
            ),
            const SizedBox(width: 8),
            _buildCategoryChip(
              label: 'Plan Renewals',
              icon: Icons.autorenew_rounded,
              count: renewals,
              color: const Color(0xFF059669),
              isSelected: _selectedCategory == 'renewal' || _selectedCategory == 'renewals',
              onTap: () => setState(() => _selectedCategory = 'renewal'),
            ),
            if (dues > 0 || _selectedCategory == 'due_payment') ...[
              const SizedBox(width: 8),
              _buildCategoryChip(
                label: 'Fee Dues',
                icon: Icons.payments_outlined,
                count: dues,
                color: const Color(0xFFD97706),
                isSelected: _selectedCategory == 'due_payment' || _selectedCategory == 'dues',
                onTap: () => setState(() => _selectedCategory = 'due_payment'),
              ),
            ],
            if (profile > 0 || _selectedCategory == 'profile_update') ...[
              const SizedBox(width: 8),
              _buildCategoryChip(
                label: 'Profile Edits',
                icon: Icons.person_outline_rounded,
                count: profile,
                color: const Color(0xFF7C3AED),
                isSelected: _selectedCategory == 'profile_update',
                onTap: () => setState(() => _selectedCategory = 'profile_update'),
              ),
            ],
            // Cross-module quick jump shortcuts to Feedback & Waiting List
            const SizedBox(width: 12),
            Container(width: 1, height: 20, color: theme.dividerColor.withValues(alpha: 0.4)),
            const SizedBox(width: 12),
            _buildCrossModuleChip(
              context: context,
              label: 'Feedback',
              icon: Icons.feedback_outlined,
              count: counts.openFeedbackCount,
              color: const Color(0xFF7C3AED),
              onTap: () => context.push(Routes.adminFeedback),
            ),
            const SizedBox(width: 8),
            _buildCrossModuleChip(
              context: context,
              label: 'Waiting List',
              icon: Icons.hourglass_top_rounded,
              count: counts.waitingListCount,
              color: const Color(0xFF6366F1),
              onTap: () => context.push(Routes.adminWaitingList),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModuleBreakdownBanner(BuildContext context, RequestModuleCounts counts) {
    if (counts.totalPending == 0) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark ? Colors.white12 : const Color(0xFFE2E8F0),
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFF2563EB).withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.hub_rounded, size: 16, color: Color(0xFF2563EB)),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${counts.totalPending} ${counts.totalPending == 1 ? "Request" : "Requests"} Across Modules',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    Text(
                      'Tap a module pill below to focus on specific request types',
                      style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              if (counts.admissionsPending > 0)
                _buildBreakdownPill(
                  label: '${counts.admissionsPending} ${counts.admissionsPending == 1 ? "Admission" : "Admissions"}',
                  icon: Icons.school_rounded,
                  color: const Color(0xFF2563EB),
                  onTap: () => setState(() => _selectedCategory = 'registration'),
                ),
              if (counts.seatChangesPending > 0)
                _buildBreakdownPill(
                  label: '${counts.seatChangesPending} ${counts.seatChangesPending == 1 ? "Seat Shift" : "Seat Shifts"}',
                  icon: Icons.event_seat_rounded,
                  color: const Color(0xFFD97706),
                  onTap: () => setState(() => _selectedCategory = 'seat_change'),
                ),
              if (counts.renewalsPending > 0)
                _buildBreakdownPill(
                  label: '${counts.renewalsPending} ${counts.renewalsPending == 1 ? "Plan Renewal" : "Plan Renewals"}',
                  icon: Icons.autorenew_rounded,
                  color: const Color(0xFF059669),
                  onTap: () => setState(() => _selectedCategory = 'renewal'),
                ),
              if (counts.profileUpdatesPending > 0)
                _buildBreakdownPill(
                  label: '${counts.profileUpdatesPending} ${counts.profileUpdatesPending == 1 ? "Profile Edit" : "Profile Edits"}',
                  icon: Icons.person_outline_rounded,
                  color: const Color(0xFF7C3AED),
                  onTap: () => setState(() => _selectedCategory = 'profile_update'),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBreakdownPill({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 5),
            Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Clear badge when admin opens requests screen (they're seeing the requests)
    BadgeService.clearBadge();

    final libraryId = ref.watch(currentLibraryIdProvider);
    final requestsAsync = ref.watch(requestsStreamProvider);
    final moduleCounts = ref.watch(requestModuleCountsProvider);

    Widget buildBackButton() {
      return IconButton(
        icon: const Icon(Icons.arrow_back),
        tooltip: 'Back',
        onPressed: () {
          if (context.canPop()) {
            context.pop();
          } else {
            context.go(Routes.adminHome);
          }
        },
      );
    }

    return requestsAsync.when(
      loading: () => Scaffold(
        appBar: AppBar(
          leading: buildBackButton(),
          title: Text(AppLocalizations.of(context)?.requestsHubTitle ?? 'Requests Hub'),
        ),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (error, _) => Scaffold(
        appBar: AppBar(
          leading: buildBackButton(),
          title: Text(AppLocalizations.of(context)?.requestsHubTitle ?? 'Requests Hub'),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.error_outline_rounded,
                  size: 56,
                  color: Theme.of(context).colorScheme.error,
                ),
                const SizedBox(height: 16),
                Text(
                  'Failed to load requests',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  error.toString(),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: () => ref.refresh(requestsStreamProvider),
                  icon: const Icon(Icons.refresh_rounded),
                  label: Text(AppLocalizations.of(context)?.retry ?? 'Retry'),
                ),
              ],
            ),
          ),
        ),
      ),
      data: (requests) {
        final pending = requests.where((r) => r.isPending).toList();
        final approved = requests.where((r) => r.status == 'approved').toList();
        final rejected = requests.where((r) => r.status == 'rejected' || r.status == 'superseded' || r.status == 'cancelled').toList();

        List<StudentRequestItem> currentTabRequests;
        switch (_tabController.index) {
          case 0:
            currentTabRequests = pending;
            break;
          case 1:
            currentTabRequests = approved;
            break;
          case 2:
            currentTabRequests = rejected;
            break;
          case 3:
          default:
            currentTabRequests = requests;
            break;
        }

        return PopScope(
          canPop: context.canPop(),
          onPopInvokedWithResult: (didPop, result) {
            if (!didPop) {
              context.go(Routes.adminHome);
            }
          },
          child: Scaffold(
            appBar: AppBar(
              leading: buildBackButton(),
              title: Text(AppLocalizations.of(context)?.requestsHubTitle ?? 'Requests Hub'),
              actions: [
                if (pending.any((r) => r.type == 'renewal'))
                  IconButton(
                    icon: const Icon(Icons.playlist_add_check_rounded),
                    tooltip: 'Bulk Renewal Batch Mode',
                    onPressed: () {
                      final libId = ref.read(currentLibraryIdProvider) ?? '';
                      if (libId.isEmpty) return;
                      final renewalItems = pending
                          .where((r) => r.type == 'renewal')
                          .map((r) => BulkRenewalItem(
                                id: r.id,
                                studentName: r.studentName,
                                amount: r.amount ?? 0.0,
                                referenceNumber: (r.referenceNumber ?? '').trim(),
                                status: r.status,
                              ))
                          .toList();
                      BulkRenewalBatchSheet.show(
                        context,
                        libraryId: libId,
                        items: renewalItems,
                        onCompleted: () => ref.invalidate(requestsStreamProvider),
                      );
                    },
                  ),
              ],
              bottom: TabBar(
                controller: _tabController,
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                tabs: [
                  Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Pending'),
                        if (pending.isNotEmpty) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.error,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '${pending.length}',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.onError,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Approved'),
                        if (approved.isNotEmpty) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.green.shade700,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '${approved.length}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Rejected'),
                        if (rejected.isNotEmpty) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.outline,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '${rejected.length}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('All'),
                        if (requests.isNotEmpty) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '${requests.length}',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.onPrimary,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            body: LayoutBuilder(
              builder: (context, constraints) {
                final theme = Theme.of(context);
                final isSplitDesktop = constraints.maxWidth >= 1024;
                final currentFilteredItems = _filterByCategory(currentTabRequests);
                if (isSplitDesktop &&
                    (_desktopSelectedRequestId == null ||
                        !currentFilteredItems.any((r) => r.id == _desktopSelectedRequestId))) {
                  _desktopSelectedRequestId =
                      currentFilteredItems.isNotEmpty ? currentFilteredItems.first.id : null;
                }

                final listPane = Column(
                  children: [
                    // 1. Module Category Filter Ribbon
                    _buildCategoryChips(context, currentTabRequests, moduleCounts),
                    const Divider(height: 1),

                    // 2. Active Filter indicator (if not 'all')
                    if (_selectedCategory != 'all')
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.35),
                        child: Row(
                          children: [
                            Icon(Icons.filter_alt_rounded, size: 14, color: theme.colorScheme.onPrimaryContainer),
                            const SizedBox(width: 6),
                            Text(
                              'Filtered by Module: ${_categoryLabel(_selectedCategory)}',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.bold,
                                color: theme.colorScheme.onPrimaryContainer,
                              ),
                            ),
                            const Spacer(),
                            InkWell(
                              onTap: () {
                                HapticFeedback.lightImpact();
                                setState(() => _selectedCategory = 'all');
                              },
                              child: Row(
                                children: [
                                  Text(
                                    'Clear Filter',
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.bold,
                                      color: theme.colorScheme.onPrimaryContainer,
                                    ),
                                  ),
                                  const SizedBox(width: 2),
                                  Icon(Icons.close_rounded, size: 14, color: theme.colorScheme.onPrimaryContainer),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                    // 3. Tab Contents — use IndexedStack to avoid stale cached renders
                    // that occur when TabBarView pre-builds all 4 children and category
                    // filter state doesn't re-trigger child rebuilds reliably.
                    Expanded(
                      child: _buildActiveTabList(
                        context, ref, libraryId,
                        pending: pending,
                        approved: approved,
                        rejected: rejected,
                        all: requests,
                        moduleCounts: moduleCounts,
                        selectedRequestId: isSplitDesktop ? _desktopSelectedRequestId : null,
                        onSelectRequest: isSplitDesktop
                            ? (req) => setState(() => _desktopSelectedRequestId = req.id)
                            : null,
                      ),
                    ),
                  ],
                );

                if (isSplitDesktop) {
                  return Row(
                    children: [
                      SizedBox(width: 420, child: listPane),
                      VerticalDivider(width: 1, thickness: 1, color: theme.dividerColor.withValues(alpha: 0.5)),
                      Expanded(
                        child: _desktopSelectedRequestId != null
                            ? RequestDetailScreen(
                                key: ValueKey(_desktopSelectedRequestId),
                                requestId: _desktopSelectedRequestId!,
                                isEmbeddedInSplitView: true,
                              )
                            : _buildDesktopEmptyWorkbench(theme),
                      ),
                    ],
                  );
                }

                return listPane;
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildDesktopEmptyWorkbench(ThemeData theme) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer.withValues(alpha: 0.35),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.inbox_rounded,
                size: 48,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Select a Request to Review',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              'Choose any request from the queue on the left to inspect payment proof, seat selection, and student details.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveTabList(
    BuildContext context,
    WidgetRef ref,
    String? libraryId, {
    required List<StudentRequestItem> pending,
    required List<StudentRequestItem> approved,
    required List<StudentRequestItem> rejected,
    required List<StudentRequestItem> all,
    required RequestModuleCounts moduleCounts,
    String? selectedRequestId,
    ValueChanged<StudentRequestItem>? onSelectRequest,
  }) {
    // Determine which list to show based on current tab index.
    // Using a direct switch + single widget build avoids the stale state bug
    // where TabBarView pre-renders all 4 children and category filter changes
    // don't re-trigger child rebuilds reliably across tab transitions.
    switch (_tabController.index) {
      case 0:
        return _buildRequestList(
          context, ref, libraryId, pending,
          isPendingTab: true,
          moduleCounts: moduleCounts,
          selectedRequestId: selectedRequestId,
          onSelectRequest: onSelectRequest,
          emptyTitle: 'All caught up! 🎉',
          emptySubtitle: pending.isEmpty
              ? 'No pending requests right now. Great work!'
              : 'No requests match the selected filter.',
          emptyIcon: Icons.check_circle_outline_rounded,
        );
      case 1:
        return _buildRequestList(
          context, ref, libraryId, approved,
          moduleCounts: moduleCounts,
          selectedRequestId: selectedRequestId,
          onSelectRequest: onSelectRequest,
          emptyTitle: 'No approved requests',
          emptySubtitle: 'Approved requests will appear here.',
          emptyIcon: Icons.task_alt_rounded,
        );
      case 2:
        return _buildRequestList(
          context, ref, libraryId, rejected,
          moduleCounts: moduleCounts,
          selectedRequestId: selectedRequestId,
          onSelectRequest: onSelectRequest,
          emptyTitle: 'No rejected requests',
          emptySubtitle: 'Rejected requests will appear here.',
          emptyIcon: Icons.cancel_outlined,
        );
      case 3:
      default:
        return _buildRequestList(
          context, ref, libraryId, all,
          moduleCounts: moduleCounts,
          selectedRequestId: selectedRequestId,
          onSelectRequest: onSelectRequest,
          emptyTitle: 'No requests yet',
          emptySubtitle: 'Student requests across all modules will appear here.',
          emptyIcon: Icons.inbox_outlined,
        );
    }
  }

  Widget _buildRequestList(
    BuildContext context,
    WidgetRef ref,
    String? libraryId,
    List<StudentRequestItem> rawItems, {
    required String emptyTitle,
    required String emptySubtitle,
    required IconData emptyIcon,
    bool isPendingTab = false,
    required RequestModuleCounts moduleCounts,
    String? selectedRequestId,
    ValueChanged<StudentRequestItem>? onSelectRequest,
  }) {
    final items = _filterByCategory(rawItems);

    if (items.isEmpty) {
      return RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(requestsStreamProvider);
          await Future.delayed(const Duration(milliseconds: 500));
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(32.0, 32.0, 32.0, MediaQuery.of(context).padding.bottom + 48.0),
          children: [
            Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.4),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      emptyIcon,
                      size: 56,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    _selectedCategory != 'all' && rawItems.isNotEmpty
                        ? 'No ${_categoryLabel(_selectedCategory)} Requests'
                        : emptyTitle,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _selectedCategory != 'all' && rawItems.isNotEmpty
                        ? 'There are no requests matching "${_categoryLabel(_selectedCategory)}" in this tab.'
                        : emptySubtitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                  if (_selectedCategory != 'all') ...[
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: () => setState(() => _selectedCategory = 'all'),
                      icon: const Icon(Icons.clear_all_rounded),
                      label: Text(AppLocalizations.of(context)?.actionClearFilter ?? 'Clear Filter'),
                    ),
                  ],
                  if (isPendingTab && rawItems.isEmpty) ...[
                    const SizedBox(height: 16),
                    FilledButton.tonalIcon(
                      onPressed: () {
                        HapticFeedback.lightImpact();
                        _tabController.animateTo(1);
                      },
                      icon: const Icon(Icons.task_alt_rounded),
                      label: const Text('View Approved Requests'),
                    ),
                    const SizedBox(height: 8),
                    TextButton.icon(
                      onPressed: () {
                        HapticFeedback.lightImpact();
                        _tabController.animateTo(3);
                      },
                      icon: const Icon(Icons.all_inbox_rounded),
                      label: const Text('View All Requests History'),
                    ),
                  ],
                ],
              ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(requestsStreamProvider);
        await Future.delayed(const Duration(milliseconds: 500));
      },
      child: ListView.separated(
        padding: EdgeInsets.fromLTRB(16, 12, 16, MediaQuery.of(context).padding.bottom + 110),
        itemCount: (isPendingTab && _selectedCategory == 'all' && items.isNotEmpty)
            ? items.length + 1
            : items.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          // If pending tab with 'all' filter, inject module breakdown banner at top
          if (isPendingTab && _selectedCategory == 'all' && items.isNotEmpty) {
            if (index == 0) {
              return _buildModuleBreakdownBanner(context, moduleCounts);
            }
            final item = items[index - 1];
            return _buildDismissibleCard(
              context,
              libraryId,
              item,
              isSelected: selectedRequestId == item.id,
              onSelect: onSelectRequest != null ? () => onSelectRequest(item) : null,
            );
          }

          final item = items[index];
          return _buildDismissibleCard(
            context,
            libraryId,
            item,
            isSelected: selectedRequestId == item.id,
            onSelect: onSelectRequest != null ? () => onSelectRequest(item) : null,
          );
        },
      ),
    );
  }

  Widget _buildDismissibleCard(
    BuildContext context,
    String? libraryId,
    StudentRequestItem item, {
    bool isSelected = false,
    VoidCallback? onSelect,
  }) {
    final card = _RequestCard(
      request: item,
      isSelected: isSelected,
      onSelect: onSelect,
      onApprove: () => _updateRequestStatus(context, libraryId, item.id, 'approved', requestItem: item),
      onReject: () => _promptReject(context, libraryId, item),
      onDelete: () => _confirmDelete(context, libraryId, item.id),
    );

    if (!item.isPending) {
      return card;
    }

    return Dismissible(
      key: ValueKey('req_dismiss_${item.id}'),
      direction: DismissDirection.horizontal,
      background: Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.green.shade600,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Row(
          children: [
            Icon(Icons.check_circle_rounded, color: Colors.white, size: 26),
            SizedBox(width: 8),
            Text('Quick Approve', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
          ],
        ),
      ),
      secondaryBackground: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.red.shade600,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text('Reject Request', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
            SizedBox(width: 8),
            Icon(Icons.cancel_rounded, color: Colors.white, size: 26),
          ],
        ),
      ),
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          HapticFeedback.mediumImpact();
          await _updateRequestStatus(context, libraryId, item.id, 'approved', requestItem: item);
        } else if (direction == DismissDirection.endToStart) {
          HapticFeedback.lightImpact();
          await _promptReject(context, libraryId, item);
        }
        return false; // Retain card state until Firestore stream updates the list
      },
      child: card,
    );
  }

  Future<void> _updateRequestStatus(
    BuildContext context,
    String? libraryId,
    String requestId,
    String newStatus, {
    String? reason,
    StudentRequestItem? requestItem,
  }) async {
    if (libraryId == null || libraryId.isEmpty) return;

    if (newStatus == 'approved') {
      final reqTypeLower = requestItem?.type.toLowerCase().trim() ?? '';
      final isRenewal = reqTypeLower == 'renewal' || reqTypeLower == 'plan_renewal';
      final isDuePayment = reqTypeLower == 'due_payment' || reqTypeLower == 'due_clearance';
      final isAdmissionOrSeat = reqTypeLower == 'registration' ||
          reqTypeLower == 'newregistration' ||
          reqTypeLower == 'seat_change' ||
          reqTypeLower == 'seatchange';

      // Pre-check live desk collision & competing pending requests before approving
      if (isAdmissionOrSeat && requestItem != null) {
        final targetSeatId = requestItem.targetSeatId;
        final targetSectionId = requestItem.targetSectionId;
        if (targetSeatId != null &&
            targetSeatId.isNotEmpty &&
            targetSectionId != null &&
            targetSectionId.isNotEmpty &&
            !targetSeatId.toLowerCase().contains('auto')) {
          try {
            final seatSnap = await FirebaseFirestore.instance
                .collection('libraries')
                .doc(libraryId)
                .collection('sections')
                .doc(targetSectionId)
                .collection('seats')
                .doc(targetSeatId)
                .get();

            final seatData = seatSnap.data() ?? {};
            final seatStatus = (seatData['status'] ?? 'available').toString().toLowerCase();
            final occupant = (seatData['studentId'] ?? '').toString();
            final reservedCand = (seatData['reservedCandidateId'] ?? '').toString();
            final resExpiresRaw = seatData['reservationExpiresAt'];
            DateTime? resExpires;
            if (resExpiresRaw is Timestamp) {
              resExpires = resExpiresRaw.toDate();
            } else if (resExpiresRaw is String) {
              resExpires = DateTime.tryParse(resExpiresRaw);
            }
            final isReservedByOther = seatStatus == 'reserved' &&
                (resExpires == null || resExpires.isAfter(DateTime.now())) &&
                reservedCand.isNotEmpty &&
                reservedCand != requestItem.studentId &&
                reservedCand != requestItem.studentUserId;
            final isOccupiedByOther = seatStatus == 'occupied' &&
                occupant.isNotEmpty &&
                occupant != requestItem.studentId &&
                occupant != requestItem.studentUserId;

            if (isOccupiedByOther || isReservedByOther) {
              if (context.mounted) {
                await showDialog<void>(
                  context: context,
                  builder: (dCtx) => AlertDialog(
                    title: const Text('Desk Conflict Detected'),
                    content: Text(
                      isOccupiedByOther
                          ? '${SeatHelper.formatDeskLabel(rawLabel: requestItem.targetSeatLabel ?? targetSeatId)} is already occupied by another student. Open Request Details to pick an available desk or switch to Auto-Assign.'
                          : '${SeatHelper.formatDeskLabel(rawLabel: requestItem.targetSeatLabel ?? targetSeatId)} is currently held by another applicant. Open Request Details to resolve the conflict.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(dCtx).pop(),
                        child: const Text('Close'),
                      ),
                      FilledButton(
                        onPressed: () {
                          Navigator.of(dCtx).pop();
                          if (MediaQuery.sizeOf(context).width >= 1024) {
                            setState(() => _desktopSelectedRequestId = requestId);
                          } else {
                            context.push('/admin/requests/$requestId');
                          }
                        },
                        child: const Text('Open Details'),
                      ),
                    ],
                  ),
                );
              }
              return;
            }
          } catch (e) { if (kDebugMode) debugPrint('[request_list_screen] note: $e'); }
        }
      }

      final amount = requestItem?.amount ?? 0.0;
      final planName = requestItem?.requestedPlanName ?? 'Standard Plan';
      final studentName = requestItem?.studentName ?? 'Student';
      final phone = requestItem?.studentPhone ?? '';
      String selectedPaymentMethod = (requestItem?.paymentMethod != null &&
              requestItem!.paymentMethod!.isNotEmpty &&
              requestItem.paymentMethod != 'Other')
          ? requestItem.paymentMethod!
          : 'UPI';

      final payingAmountController = TextEditingController(
        text: (isRenewal || isDuePayment) && amount > 0 ? amount.toStringAsFixed(0) : '0',
      );
      final refController = TextEditingController(
        text: requestItem?.referenceNumber ?? '',
      );
      bool sendWhatsAppReceipt = true;
      double enteredAmount = (isRenewal || isDuePayment) ? amount : 0.0;
      double remainingDue = 0.0;

      bool isSubmitting = false;

      if (!context.mounted) return;
      final confirmed = await showModalBottomSheet<bool>(
        useRootNavigator: true,
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setModalState) {
            final isElectronicPayment = selectedPaymentMethod == 'UPI' ||
                selectedPaymentMethod == 'Bank Transfer' ||
                selectedPaymentMethod == 'Cheque';

            return Container(
              decoration: BoxDecoration(
                color: Theme.of(ctx).colorScheme.surface,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              ),
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(ctx).viewInsets.bottom + MediaQuery.of(ctx).viewPadding.bottom + 16,
                left: 20,
                right: 20,
                top: 12,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Theme.of(ctx).colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.check_circle_rounded, color: Colors.green, size: 22),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            isRenewal ? 'Collect Payment & Approve Renewal' : 'Approve Request',
                            style: Theme.of(ctx).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    if (isRenewal) ...[
                      // Summary Details Card
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Theme.of(ctx).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Theme.of(ctx).colorScheme.outlineVariant.withValues(alpha: 0.5)),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Student:', style: TextStyle(color: Theme.of(ctx).colorScheme.onSurfaceVariant, fontSize: 13)),
                                Text(studentName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Plan:', style: TextStyle(color: Theme.of(ctx).colorScheme.onSurfaceVariant, fontSize: 13)),
                                Text(planName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                              ],
                            ),
                            if (requestItem?.currentSeatLabel != null) ...[
                              const SizedBox(height: 6),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('Assigned Desk:', style: TextStyle(color: Theme.of(ctx).colorScheme.onSurfaceVariant, fontSize: 13)),
                                  Text(
                                    '${SeatHelper.formatDeskLabel(rawLabel: requestItem!.currentSeatLabel)} • ${requestItem.currentSectionName ?? "Main Hall"}',
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF059669)),
                                  ),
                                ],
                              ),
                            ],
                            if (requestItem?.cycleStartDate != null && requestItem?.cycleEndDate != null) ...[
                              const SizedBox(height: 6),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('Validity Cycle:', style: TextStyle(color: Theme.of(ctx).colorScheme.onSurfaceVariant, fontSize: 13)),
                                  Text(
                                    '${DateFormat('dd MMM yyyy').format(requestItem!.cycleStartDate!)} ➔ ${DateFormat('dd MMM yyyy').format(requestItem.cycleEndDate!)}',
                                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
                                  ),
                                ],
                              ),
                            ],
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Total Plan Fee:', style: TextStyle(color: Theme.of(ctx).colorScheme.onSurfaceVariant, fontSize: 13)),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.green.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    '₹${amount.toStringAsFixed(0)}',
                                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 14),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Editable Paying Amount Field
                      TextFormField(
                        controller: payingAmountController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        decoration: InputDecoration(
                          labelText: 'Collected Fee Amount (₹)',
                          prefixIcon: const Icon(Icons.currency_rupee_rounded, size: 20),
                          border: const OutlineInputBorder(),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                          helperText: remainingDue > 0
                              ? 'Remaining Due: ₹${remainingDue.toStringAsFixed(0)} (will be recorded on student pass)'
                              : 'Full plan fee collected (Zero balance)',
                          helperStyle: TextStyle(
                            color: remainingDue > 0 ? Colors.amber.shade800 : Colors.green.shade700,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        onChanged: (val) {
                          setModalState(() {
                            enteredAmount = double.tryParse(val) ?? 0.0;
                            remainingDue = (amount - enteredAmount) > 0 ? (amount - enteredAmount) : 0.0;
                          });
                        },
                      ),
                      const SizedBox(height: 12),

                      // Payment Method Received Dropdown
                      DropdownButtonFormField<String>(
                        initialValue: selectedPaymentMethod,
                        decoration: const InputDecoration(
                          labelText: 'Payment Method Received',
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'Cash', child: Text('Cash at Desk')),
                          DropdownMenuItem(value: 'UPI', child: Text('UPI / QR Code')),
                          DropdownMenuItem(value: 'Bank Transfer', child: Text('Bank Transfer (NEFT/IMPS)')),
                          DropdownMenuItem(value: 'Cheque', child: Text('Cheque / DD')),
                          DropdownMenuItem(value: 'Other', child: Text('Other')),
                        ],
                        onChanged: (val) {
                          if (val != null) {
                            setModalState(() => selectedPaymentMethod = val);
                          }
                        },
                      ),

                      // UPI UTR / Transaction Reference ID Input
                      if (isElectronicPayment) ...[
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: refController,
                          decoration: InputDecoration(
                            labelText: selectedPaymentMethod == 'Cheque' ? 'Cheque / DD Number' : 'UPI UTR / Bank Reference No.',
                            hintText: 'e.g. 423984029384',
                            border: const OutlineInputBorder(),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            suffixIcon: IconButton(
                              icon: const Icon(Icons.content_paste_rounded, size: 18),
                              tooltip: 'Paste from clipboard',
                              onPressed: () async {
                                final data = await Clipboard.getData(Clipboard.kTextPlain);
                                if (data?.text != null && data!.text!.isNotEmpty) {
                                  refController.text = data.text!.trim();
                                  setModalState(() {});
                                }
                              },
                            ),
                          ),
                        ),
                      ],

                      // WhatsApp PDF Receipt Dispatch Toggle
                      if (phone.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          dense: true,
                          value: sendWhatsAppReceipt,
                          title: Text(
                            'Send Official PDF Receipt on WhatsApp ($phone)',
                            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
                          ),
                          subtitle: const Text(
                            'Generates instant verification link and sends receipt confirmation message.',
                            style: TextStyle(fontSize: 11),
                          ),
                          onChanged: (val) {
                            setModalState(() => sendWhatsAppReceipt = val ?? true);
                          },
                        ),
                      ],

                      const SizedBox(height: 8),
                      Text(
                        'Confirming will collect fee, issue digital receipt, and renew membership immediately.',
                        style: Theme.of(ctx).textTheme.bodySmall?.copyWith(color: Theme.of(ctx).colorScheme.onSurfaceVariant),
                      ),
                    ] else ...[
                      Text(
                        reqTypeLower == 'registration' || reqTypeLower == 'newregistration'
                            ? 'Approving creates the student profile and holds their desk as Payment Pending (inactive until fee is collected). No fee receipt or Soundbox chime will trigger until payment is recorded.'
                            : 'Are you sure you want to approve this request? The student will be updated accordingly.',
                        style: Theme.of(ctx).textTheme.bodyMedium,
                      ),
                    ],
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: isSubmitting ? null : () => Navigator.of(ctx).pop(false),
                            style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 13)),
                            child: const Text('Cancel'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: Colors.green.shade700,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 13),
                            ),
                            onPressed: isSubmitting
                                ? null
                                : () async {
                                    setModalState(() => isSubmitting = true);
                                    try {
                                      // Exact collected fee: 0 stays 0 (never fallback 0 -> plan amount!)
                                      final double paidAmt = (isRenewal || isDuePayment)
                                          ? (double.tryParse(payingAmountController.text.trim()) ?? 0.0)
                                          : 0.0;
                                      final remDue = remainingDue;
                                      final refNum = refController.text.trim();

                                      if (isRenewal) {
                                        await FirebaseFirestore.instance
                                            .collection('libraries')
                                            .doc(libraryId)
                                            .collection('requests')
                                            .doc(requestId)
                                            .update({
                                          if (paidAmt > 0) 'paymentMethod': selectedPaymentMethod,
                                          if (paidAmt > 0) 'method': selectedPaymentMethod,
                                          'paidAmount': paidAmt,
                                          'skipPayment': paidAmt <= 0,
                                          'totalFee': amount,
                                          'remainingDue': remDue,
                                          if (paidAmt > 0 && refNum.isNotEmpty) 'referenceNumber': refNum,
                                          if (paidAmt > 0 && refNum.isNotEmpty) 'transactionId': refNum,
                                        });
                                      }

                                      await StudentProvisioningService.approveAndProvisionRequest(
                                        libraryId: libraryId,
                                        requestId: requestId,
                                        allowSharedGovId: true,
                                        allowSharedPhone: true,
                                        mergeExistingPhone: true,
                                      );

                                      // Soundbox chime ONLY when a real payment (> 0) was collected
                                      if (StudentLedgerHelper.shouldAnnounceApprovalPayment(
                                        isRenewal: isRenewal,
                                        isDuePayment: isDuePayment,
                                        collectedAmount: paidAmt,
                                      )) {
                                        try {
                                          ref.read(soundboxServiceProvider).announcePayment(
                                            amount: paidAmt,
                                            studentName: studentName,
                                          );
                                        } catch (e) { if (kDebugMode) debugPrint('[request_list_screen] note: $e'); }
                                      }

                                      // WhatsApp Receipt Dispatch ONLY if payment > 0 was collected
                                      if (isRenewal && paidAmt > 0 && sendWhatsAppReceipt && phone.isNotEmpty) {
                                        try {
                                          final currentLib = ref.read(currentLibraryProvider).value;
                                          final libName = currentLib?.name ?? 'Study Centre';
                                          await WhatsAppService().sendPaymentConfirmation(
                                            phone,
                                            studentName,
                                            libName,
                                            paidAmt,
                                            refNum.isNotEmpty ? refNum : 'Official Receipt',
                                            planName: planName,
                                            seatLabel: requestItem?.currentSeatLabel,
                                            validFromDate: requestItem?.cycleStartDate != null
                                                ? DateFormat('dd MMM yyyy').format(requestItem!.cycleStartDate!)
                                                : null,
                                            expiryDate: requestItem?.cycleEndDate != null
                                                ? DateFormat('dd MMM yyyy').format(requestItem!.cycleEndDate!)
                                                : null,
                                            paymentMethod: selectedPaymentMethod,
                                            remainingDue: remDue > 0 ? remDue : null,
                                          );
                                        } catch (e) { if (kDebugMode) debugPrint('[request_list_screen] note: $e'); }
                                      }

                                      if (ctx.mounted) {
                                        Navigator.of(ctx).pop(true);
                                      }
                                    } catch (err) {
                                      if (ctx.mounted) {
                                        setModalState(() => isSubmitting = false);
                                        AppErrorFormatter.showErrorSnackBar(ctx, err, actionContext: 'request');
                                      }
                                    }
                                  },
                            child: isSubmitting
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                  )
                                : Text(isRenewal
                                    ? (enteredAmount > 0 ? 'Collect & Approve' : 'Approve Without Payment')
                                    : 'Approve'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );

      if (confirmed != true) return;
    }

    if (!context.mounted) return;

    try {
      if (newStatus != 'approved') {
        final updateData = <String, dynamic>{
          'status': newStatus,
          'processedAt': FieldValue.serverTimestamp(),
        };
        if (reason != null && reason.trim().isNotEmpty) {
          updateData['rejectionReason'] = reason.trim();
        }

        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(libraryId)
            .collection('requests')
            .doc(requestId)
            .update(updateData);

        // Immediate Seat Reservation Release to prevent soft-lock leaks
        final reqSeatId = requestItem?.targetSeatId;
        final reqSecId = requestItem?.targetSectionId;
        final expectedCand = (requestItem?.studentUserId?.isNotEmpty == true)
            ? requestItem!.studentUserId
            : (requestItem != null && requestItem.studentId.isNotEmpty
                ? requestItem.studentId
                : null);
        if (reqSeatId != null && reqSeatId.isNotEmpty && reqSecId != null && reqSecId.isNotEmpty) {
          try {
            await ref.read(seatRepositoryProvider).releaseSoftLock(
              libraryId: libraryId,
              sectionId: reqSecId,
              seatId: reqSeatId,
              expectedCandidateId: expectedCand,
            );
          } catch (e) { if (kDebugMode) debugPrint('[request_list_screen] note: $e'); }
        }

        // Notify student of rejection/update
        if (requestItem != null) {
          final target = (requestItem.studentId.isNotEmpty && requestItem.studentId != 'pending')
              ? requestItem.studentId
              : (requestItem.studentUserId ?? '');
          if (target.isNotEmpty) {
            final reasonText = reason != null && reason.trim().isNotEmpty
                ? ': "$reason"'
                : '';
            final reqTitle = switch (requestItem.type.toLowerCase()) {
              'registration' || 'newregistration' => 'Admission Application',
              'seat_change' || 'seatchange' => 'Seat Change Request',
              'renewal' || 'plan_renewal' => 'Plan Renewal',
              'profile_update' => 'Profile Update',
              _ => 'Request',
            };
            final notifType = switch (requestItem.type.toLowerCase()) {
              'renewal' || 'plan_renewal' => 'renewal',
              'seat_change' || 'seatchange' => 'seat_change',
              _ => 'admission',
            };
            AppNotificationService.sendNotification(
              libraryId: libraryId,
              title: '$reqTitle Update • Action Required ℹ️',
              body: 'Your $reqTitle requires an update$reasonText. Kindly visit reception or contact us on WhatsApp so we can immediately assist you. 🙏',
              type: notifType,
              targetRole: 'student',
              targetUserId: target,
              actionRoute: Routes.studentHome,
              metadata: {
                'requestId': requestId,
                'studentId': requestItem.studentId,
                'studentUserId': requestItem.studentUserId,
                'userId': requestItem.studentUserId,
                'rejectionReason': reason,
                'type': requestItem.type,
                'rejectedAt': DateTime.now().toIso8601String(),
              },
            ).ignore();
          }
        }
      }

      AppNotificationService.markRequestNotificationsAsRead(
        libraryId: libraryId,
        requestId: requestId,
      ).ignore();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              newStatus == 'approved'
                  ? 'Request approved successfully'
                  : 'Request rejected',
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'request');
      }
    }
  }

  Future<void> _promptReject(
    BuildContext context,
    String? libraryId,
    StudentRequestItem request,
  ) async {
    final reasonController = TextEditingController();

    final confirmed = await showModalBottomSheet<bool>(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: BoxDecoration(
          color: Theme.of(ctx).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewInsets.bottom + MediaQuery.of(ctx).viewPadding.bottom + 16,
          left: 20,
          right: 20,
          top: 12,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(ctx).colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.cancel_rounded, color: Colors.red, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Reject Request',
                    style: Theme.of(ctx).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(ctx).pop(false),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Are you sure you want to reject this request from ${request.studentName}?',
              style: Theme.of(ctx).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: reasonController,
              decoration: const InputDecoration(
                labelText: 'Rejection Reason (optional)',
                hintText: 'e.g. Seat unavailable, invalid plan...',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(ctx).pop(false),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 13),
                    ),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: Theme.of(ctx).colorScheme.error,
                      foregroundColor: Theme.of(ctx).colorScheme.onError,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                    ),
                    onPressed: () => Navigator.of(ctx).pop(true),
                    child: const Text('Reject Request'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    if (confirmed == true && context.mounted) {
      await _updateRequestStatus(
        context,
        libraryId,
        request.id,
        'rejected',
        reason: reasonController.text,
        requestItem: request,
      );
    }
  }

  Future<void> _confirmDelete(
    BuildContext context,
    String? libraryId,
    String requestId,
  ) async {
    if (libraryId == null || libraryId.isEmpty) return;

    final confirmed = await showModalBottomSheet<bool>(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: BoxDecoration(
          color: Theme.of(ctx).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewPadding.bottom + 16,
          left: 20,
          right: 20,
          top: 12,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(ctx).colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.delete_outline_rounded, color: Colors.red, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Delete Request Record',
                    style: Theme.of(ctx).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'Are you sure you want to delete this request record? This action cannot be undone.',
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(ctx).pop(false),
                    style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 13)),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: Theme.of(ctx).colorScheme.error,
                      foregroundColor: Theme.of(ctx).colorScheme.onError,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                    ),
                    onPressed: () => Navigator.of(ctx).pop(true),
                    child: const Text('Delete'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    if (confirmed == true && context.mounted) {
      try {
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(libraryId)
            .collection('requests')
            .doc(requestId)
            .delete();

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Request deleted successfully'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      } catch (e) {
        if (context.mounted) {
          AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'request');
        }
      }
    }
  }
}

class _RequestCard extends StatelessWidget {
  final StudentRequestItem request;
  final bool isSelected;
  final VoidCallback? onSelect;
  final VoidCallback onApprove;
  final VoidCallback onReject;
  final VoidCallback onDelete;

  const _RequestCard({
    required this.request,
    this.isSelected = false,
    this.onSelect,
    required this.onApprove,
    required this.onReject,
    required this.onDelete,
  });

  String _formatDate(DateTime? date) {
    if (date == null) return 'Recently';
    return DateFormat('MMM dd, yyyy • hh:mm a').format(date);
  }

  String _formatType(String type) {
    switch (type.toLowerCase()) {
      case 'seat_change':
      case 'seatchange':
        return 'Seat Change';
      case 'newregistration':
        return 'New Registration';
      case 'renewal':
        return 'Plan Renewal';
      default:
        if (type.isEmpty) return 'General';
        return type[0].toUpperCase() + type.substring(1);
    }
  }

  IconData _getTypeIcon(String type) {
    switch (type.toLowerCase()) {
      case 'seat_change':
      case 'seatchange':
        return Icons.event_seat_rounded;
      case 'renewal':
        return Icons.autorenew_rounded;
      case 'newregistration':
        return Icons.person_add_rounded;
      default:
        return Icons.assignment_outlined;
    }
  }

  Widget _buildModuleTag(BuildContext context, String type) {
    final t = type.toLowerCase().trim();
    String moduleName;
    Color color;
    IconData icon;

    if (t == 'seat_change' || t == 'seatchange') {
      moduleName = 'Seats';
      color = const Color(0xFFD97706);
      icon = Icons.event_seat_rounded;
    } else if (t == 'registration' || t == 'newregistration') {
      moduleName = 'Admissions';
      color = const Color(0xFF2563EB);
      icon = Icons.school_rounded;
    } else if (t == 'renewal' || t == 'plan_renewal') {
      moduleName = 'Plans';
      color = const Color(0xFF059669);
      icon = Icons.autorenew_rounded;
    } else if (t == 'profile_update') {
      moduleName = 'Profile';
      color = const Color(0xFF7C3AED);
      icon = Icons.person_rounded;
    } else {
      moduleName = 'General';
      color = const Color(0xFF64748B);
      icon = Icons.assignment_outlined;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: color),
          const SizedBox(width: 4),
          Text(
            'Module: $moduleName',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(BuildContext context, String status) {
    Color bg;
    Color fg;
    IconData icon;
    String label;

    switch (status) {
      case 'approved':
        bg = Colors.green.withValues(alpha: 0.12);
        fg = Colors.green.shade800;
        icon = Icons.check_circle_rounded;
        label = 'Approved';
        break;
      case 'rejected':
        bg = Colors.red.withValues(alpha: 0.12);
        fg = Colors.red.shade800;
        icon = Icons.cancel_rounded;
        label = 'Rejected';
        break;
      case 'superseded':
        bg = Colors.grey.withValues(alpha: 0.15);
        fg = Colors.grey.shade700;
        icon = Icons.history_rounded;
        label = 'Superseded';
        break;
      default:
        bg = Colors.amber.withValues(alpha: 0.15);
        fg = Colors.amber.shade900;
        icon = Icons.schedule_rounded;
        label = 'Pending';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: fg),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isPending = request.isPending;

    final isSeatChange = (request.type.toLowerCase() == 'seat_change' || request.type.toLowerCase() == 'seatchange');
    final isRenewal = (request.type.toLowerCase() == 'renewal' || request.type.toLowerCase() == 'plan_renewal');

    return Card(
      elevation: 0,
      color: isSelected
          ? theme.colorScheme.primaryContainer.withValues(alpha: 0.25)
          : null,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isSelected
              ? theme.colorScheme.primary
              : (isPending
                  ? theme.colorScheme.primary.withValues(alpha: 0.4)
                  : theme.colorScheme.outlineVariant.withValues(alpha: 0.7)),
          width: isSelected ? 2 : (isPending ? 1.5 : 1),
        ),
      ),
      child: InkWell(
        onTap: onSelect ?? () => context.push('${Routes.adminRequests}/${request.id}'),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Row: Type chip, Status chip, and Overflow menu
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: isSeatChange
                          ? const Color(0xFFFEF3C7)
                          : (isRenewal
                              ? const Color(0xFFE0F2FE)
                              : theme.colorScheme.secondaryContainer.withValues(alpha: 0.7)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getTypeIcon(request.type),
                          size: 15,
                          color: isSeatChange
                              ? const Color(0xFFB45309)
                              : (isRenewal
                                  ? const Color(0xFF0369A1)
                                  : theme.colorScheme.onSecondaryContainer),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _formatType(request.type),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: isSeatChange
                                ? const Color(0xFF78350F)
                                : (isRenewal
                                    ? const Color(0xFF0C4A6E)
                                    : theme.colorScheme.onSecondaryContainer),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  _buildModuleTag(context, request.type),
                  const Spacer(),
                  _buildStatusBadge(context, request.status),
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert_rounded, size: 20),
                    padding: EdgeInsets.zero,
                    tooltip: 'Request options',
                    onSelected: (value) {
                      if (value == 'view') {
                        if (onSelect != null) {
                          onSelect!();
                        } else {
                          context.push('${Routes.adminRequests}/${request.id}');
                        }
                      } else if (value == 'approve') {
                        onApprove();
                      } else if (value == 'reject') {
                        onReject();
                      } else if (value == 'delete') {
                        onDelete();
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'view',
                        child: Row(
                          children: [
                            Icon(Icons.visibility_outlined, color: Colors.blue, size: 18),
                            SizedBox(width: 8),
                            Text('View Details'),
                          ],
                        ),
                      ),
                      if (isPending) ...[
                        const PopupMenuItem(
                          value: 'approve',
                          child: Row(
                            children: [
                              Icon(Icons.check_circle_outline_rounded, color: Colors.green, size: 18),
                              SizedBox(width: 8),
                              Text('Approve Request', style: TextStyle(color: Colors.green)),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'reject',
                          child: Row(
                            children: [
                              Icon(Icons.cancel_outlined, color: Colors.orange, size: 18),
                              SizedBox(width: 8),
                              Text('Reject Request', style: TextStyle(color: Colors.orange)),
                            ],
                          ),
                        ),
                      ],
                      const PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(Icons.delete_outline_rounded, color: Colors.red, size: 18),
                            SizedBox(width: 8),
                            Text('Delete', style: TextStyle(color: Colors.red)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Student Info & Date
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      if (request.photoUrl != null && request.photoUrl!.isNotEmpty) {
                        ImageService.showImageViewer(
                          context,
                          imageUrl: request.photoUrl!,
                          title: request.studentName,
                        );
                      }
                    },
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: theme.colorScheme.primaryContainer,
                      foregroundColor: theme.colorScheme.onPrimaryContainer,
                      backgroundImage: ImageService.getAvatarProvider(request.photoUrl),
                      child: ImageService.getAvatarProvider(request.photoUrl) == null
                          ? const Icon(Icons.person_rounded, size: 22)
                          : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          request.studentName,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 3),
                        if (request.membershipNumber != null && request.membershipNumber!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 3),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primaryContainer.withValues(alpha: 0.5),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                'Member ID: ${request.membershipNumber}',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                            ),
                          ),
                        if (request.studentPhone != null && request.studentPhone!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 2),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                InkWell(
                                  onTap: () async {
                                    final clean = request.studentPhone!.replaceAll(RegExp(r'\D'), '');
                                    final uri = Uri.parse('tel:$clean');
                                    if (await canLaunchUrl(uri)) {
                                      await launchUrl(uri);
                                    }
                                  },
                                  borderRadius: BorderRadius.circular(4),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.phone_rounded, size: 12, color: Color(0xFF0284C7)),
                                      const SizedBox(width: 4),
                                      Text(
                                        request.studentPhone!,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF0284C7),
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 6),
                                InkWell(
                                  onTap: () async {
                                    final clean = request.studentPhone!.replaceAll(RegExp(r'\D'), '');
                                    final waPhone = clean.length == 10 ? '91$clean' : clean;
                                    final uri = Uri.parse('https://wa.me/$waPhone');
                                    if (await canLaunchUrl(uri)) {
                                      await launchUrl(uri, mode: LaunchMode.externalApplication);
                                    }
                                  },
                                  borderRadius: BorderRadius.circular(4),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF25D366).withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: const Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.chat_bubble_outline_rounded, size: 11, color: Color(0xFF25D366)),
                                        SizedBox(width: 3),
                                        Text(
                                          'Chat',
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF16A34A),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        if (request.studentEmail != null && request.studentEmail!.isNotEmpty)
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.email_outlined, size: 12, color: theme.colorScheme.outline),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  request.studentEmail!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: theme.colorScheme.outline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                  Text(
                    _formatDate(request.createdAt),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),

              // Highlighted Seat Change Transfer Card (For Seat Change Requests)
              if (isSeatChange && request.targetSeatLabel != null) ...[
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isPending
                          ? const Color(0xFFF59E0B).withValues(alpha: 0.5)
                          : theme.colorScheme.outlineVariant.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          // Current Seat
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'CURRENT SEAT',
                                  style: TextStyle(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.bold,
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  request.currentSeatLabel ?? 'No Seat Assigned',
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
                                ),
                                if (request.currentSectionName != null && request.currentSectionName!.isNotEmpty)
                                  Text(
                                    request.currentSectionName!,
                                    style: TextStyle(fontSize: 11, color: theme.colorScheme.outline),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(6),
                            margin: const EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                              color: Colors.green.withValues(alpha: 0.12),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.arrow_forward_rounded, color: Colors.green, size: 18),
                          ),
                          // Target Seat
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                const Text(
                                  'REQUESTED SEAT',
                                  style: TextStyle(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  request.targetSeatLabel!,
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5, color: Colors.green),
                                ),
                                if (request.targetSectionName != null && request.targetSectionName!.isNotEmpty)
                                  Text(
                                    request.targetSectionName!,
                                    style: TextStyle(fontSize: 11, color: theme.colorScheme.outline),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      if (request.reason != null && request.reason!.trim().isNotEmpty) ...[
                        const SizedBox(height: 8),
                        const Divider(height: 1),
                        const SizedBox(height: 6),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.notes_rounded, size: 14, color: theme.colorScheme.outline),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                'Reason: "${request.reason!}"',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontStyle: FontStyle.italic,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ],

              // Highlighted Plan Renewal Details Card (For Renewal Requests)
              if (isRenewal) ...[
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isPending
                          ? const Color(0xFF0284C7).withValues(alpha: 0.5)
                          : theme.colorScheme.outlineVariant.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'REQUESTED PLAN',
                                  style: TextStyle(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.bold,
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  request.requestedPlanName ?? 'Standard Plan',
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
                                ),
                              ],
                            ),
                          ),
                          if (request.amount != null && request.amount! > 0)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.green.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
                              ),
                              child: Text(
                                '₹${request.amount!.toStringAsFixed(0)}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Divider(height: 1),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.payment_rounded, size: 14, color: theme.colorScheme.outline),
                          const SizedBox(width: 6),
                          Text(
                            'Mode: ${request.paymentModeLabel ?? request.paymentMethod ?? 'Pay Cash at Reception'}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          if (request.referenceNumber != null && request.referenceNumber!.isNotEmpty) ...[
                            const SizedBox(width: 8),
                            Text('•', style: TextStyle(color: theme.colorScheme.outline)),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Ref: ${request.referenceNumber!}',
                                style: TextStyle(fontSize: 11.5, color: theme.colorScheme.outline),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ],
                      ),
                      if (request.cycleStartDate != null && request.cycleEndDate != null) ...[
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(Icons.calendar_month_rounded, size: 14, color: theme.colorScheme.outline),
                            const SizedBox(width: 6),
                            Text(
                              'Cycle: ${_formatDate(request.cycleStartDate)} – ${_formatDate(request.cycleEndDate)}',
                              style: TextStyle(fontSize: 11.5, color: theme.colorScheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ],

              // Message Body (for other request types)
              if (!isSeatChange && !isRenewal && request.message.trim().isNotEmpty) ...[
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    request.message,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      height: 1.35,
                    ),
                  ),
                ),
              ],

            // Rejection reason note if rejected
            if (request.status == 'rejected' &&
                request.rejectionReason != null &&
                request.rejectionReason!.trim().isNotEmpty) ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.info_outline_rounded, color: Colors.red, size: 16),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Note from Reception: ${request.rejectionReason}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.red.shade900,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

              // Contextual Module Shortcut Action
              if (isPending) ...[
                if (isSeatChange) ...[
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFFD97706),
                        side: BorderSide(color: const Color(0xFFD97706).withValues(alpha: 0.5)),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        visualDensity: VisualDensity.compact,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      icon: const Icon(Icons.chair_rounded, size: 14),
                      label: const Text(
                        'Inspect Target Desk in Seat Radar ↗',
                        style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold),
                      ),
                      onPressed: () => context.go(Routes.adminSeats),
                    ),
                  ),
                ] else if (isRenewal && request.studentId.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF059669),
                        side: BorderSide(color: const Color(0xFF059669).withValues(alpha: 0.5)),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        visualDensity: VisualDensity.compact,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      icon: const Icon(Icons.person_search_rounded, size: 14),
                      label: const Text(
                        'Check Student Profile & Dues ↗',
                        style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold),
                      ),
                      onPressed: () => context.push('/admin/students/${request.studentId}'),
                    ),
                  ),
                ],
              ],

            // Action Buttons
            const SizedBox(height: 14),
            const Divider(height: 1),
            const SizedBox(height: 10),
            if (isPending)
              Row(
                children: [
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.colorScheme.error,
                      side: BorderSide(color: theme.colorScheme.error.withValues(alpha: 0.7)),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: onReject,
                    icon: const Icon(Icons.close_rounded, size: 16),
                    label: Text(AppLocalizations.of(context)?.actionReject ?? 'Reject', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.green.shade700,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: onApprove,
                      icon: const Icon(Icons.check_circle_rounded, size: 16),
                      label: Text(
                        isRenewal && (request.amount != null && request.amount! > 0)
                            ? 'Collect ₹${request.amount!.toStringAsFixed(0)} & Approve'
                            : (isSeatChange ? 'Approve Seat' : 'Approve Request'),
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              )
            else
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        request.status == 'approved' ? Icons.check_circle_outline_rounded : Icons.cancel_outlined,
                        size: 15,
                        color: request.status == 'approved' ? Colors.green : Colors.red,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        request.status == 'approved' ? 'Request Approved' : 'Request Resolved',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: request.status == 'approved' ? Colors.green.shade800 : Colors.red.shade800,
                        ),
                      ),
                    ],
                  ),
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      visualDensity: VisualDensity.compact,
                    ),
                    icon: const Icon(Icons.open_in_new_rounded, size: 14),
                    label: Text(AppLocalizations.of(context)?.actionViewDetails ?? 'View Details', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                    onPressed: onSelect ?? () => context.push('${Routes.adminRequests}/${request.id}'),
                  ),
                ],
              ),
          ],
        ),
      ),
      ),
    );
  }
}

import 'package:study_library/services/whatsapp_service.dart';
import 'package:study_library/services/messaging_hub_service.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/widgets/pressable_scale.dart';
import '../providers/student_providers.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/services/image_service.dart';
import 'package:study_library/models/student_model.dart';
import 'dart:async';
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:study_library/core/utils/file_download_helper.dart';
import 'package:study_library/core/utils/app_date_utils.dart';
import 'package:study_library/core/utils/error_formatter.dart';
import 'package:study_library/core/utils/external_link_helper.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:study_library/core/widgets/loading_skeleton.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'student_detail_screen.dart';
import 'package:study_library/features/requests/presentation/screens/request_list_screen.dart';
import 'package:study_library/features/requests/presentation/screens/request_detail_screen.dart';
import 'package:study_library/features/seats/presentation/providers/seat_providers.dart';
import 'package:study_library/models/seat_model.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/features/settings/presentation/providers/settings_provider.dart';
import 'package:study_library/services/message_template_service.dart';
import 'package:study_library/services/app_notification_service.dart';
import 'package:study_library/features/plans/presentation/providers/plan_providers.dart';
import 'package:study_library/features/staff/presentation/providers/staff_providers.dart';

enum StudentSortOrder {
  recent,
  seatNumber,
  nameAsc,
  expirySoon,
  highestDue,
}

class StudentListScreen extends ConsumerStatefulWidget {
  final String? initialFilter;
  const StudentListScreen({super.key, this.initialFilter});

  @override
  ConsumerState<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends ConsumerState<StudentListScreen> {
  String _searchQuery = '';
  Map<String, dynamic>? _graceSettings;
  int _graceDaysFor(StudentModel s) =>
      AppDateUtils.resolveGraceDays(_graceSettings, planId: s.planId);
  final _searchController = TextEditingController();
  List<StudentModel>? _searchResults;
  bool _isSearching = false;
  Timer? _debounce;
  String _selectedFilter = 'All';
  StudentSortOrder _selectedSortOrder = StudentSortOrder.recent;
  Set<String> _selectedStudentIds = {};
  List<StudentModel> _lastFilteredStudents = [];
  final ValueNotifier<int> _edgeFabCollapseNotifier = ValueNotifier<int>(0);
  final Set<String> _swipeThresholdReached = {};
  bool _isSelectionMode = false;
  String? _desktopSelectedStudentId;
  late final ScrollController _scrollController;
  Map<String, String> _seatIdByStudentId = const {};
  Map<String, String> _sectionIdBySeatId = const {};
  Map<String, String> _sectionNameById = const {};
  bool _hasMultipleSections = false;
  Map<String, int> _lastContactedMsByStudentId = {};
  
  final List<String> _filters = [
    'All',
    'Active',
    'Due Soon',
    'Has Dues',
    'At Risk',
    'Incomplete',
    'Frozen',
    'Expired',
    'Grace',
    'Pending',
    'Inactive',
    'Blocked',
    'Archived',
  ];

  static String _normalizeFilter(String? raw) {
    if (raw == null || raw.isEmpty) return 'All';
    final lower = raw.toLowerCase().trim();
    if (lower == 'renewals_due' || lower == 'renew in 7d' || lower == 'due soon' || lower == 'due_soon' || lower == 'expiring') {
      return 'Due Soon';
    }
    if (lower == 'has dues' || lower == 'has_dues' || lower == 'defaulters' || lower == 'dues') {
      return 'Has Dues';
    }
    if (lower == 'at risk' || lower == 'at_risk' || lower == 'churn' || lower == 'churn_risk') {
      return 'At Risk';
    }
    if (lower == 'incomplete' || lower == 'missing' || lower == 'missing_info') {
      return 'Incomplete';
    }
    if (lower == 'active') return 'Active';
    if (lower == 'frozen' || lower == 'study_leave' || lower == 'on_leave') return 'Frozen';
    if (lower == 'expired') return 'Expired';
    if (lower == 'grace') return 'Grace';
    if (lower == 'pending') return 'Pending';
    if (lower == 'inactive') return 'Inactive';
    if (lower == 'blocked' || lower == 'suspended') return 'Blocked';
    if (lower == 'archived') return 'Archived';
    return 'All';
  }

  bool _matchesFilter(StudentModel s, String filter) {
    final now = DateTime.now();
    switch (filter) {
      case 'All':
        return true;
      case 'Due Soon':
        // Strictly active students expiring within the next 14 days (Grace students have their own tab)
        final effStatus = s.effectiveStatusWithGrace(_graceDaysFor(s));
        if (effStatus != MembershipStatus.active) return false;
        final e = s.planEndDate;
        if (e == null) return false;
        return !e.isBefore(now.subtract(const Duration(days: 1))) &&
            e.isBefore(now.add(const Duration(days: 14)));
      case 'Has Dues':
        return (s.pendingDueBalance ?? 0) > 0;
      case 'At Risk':
        return s.isAtChurnRiskWith(_graceDaysFor(s));
      case 'Incomplete':
        final hasAvatar = s.photoUrl.trim().isNotEmpty || s.avatarType == 'initials';
        return !hasAvatar ||
            s.email.trim().isEmpty ||
            s.phone.trim().isEmpty;
      case 'Active':
        return s.effectiveStatusWithGrace(_graceDaysFor(s)) == MembershipStatus.active;
      case 'Frozen':
        return s.isFrozen;
      case 'Expired':
        return s.effectiveStatusWithGrace(_graceDaysFor(s)) == MembershipStatus.expired;
      case 'Grace':
        return s.effectiveStatusWithGrace(_graceDaysFor(s)) == MembershipStatus.grace;
      case 'Pending':
        return s.effectiveStatusWithGrace(_graceDaysFor(s)) == MembershipStatus.pending;
      case 'Inactive':
        return s.effectiveStatusWithGrace(_graceDaysFor(s)) == MembershipStatus.inactive;
      case 'Blocked':
        return s.effectiveStatusWithGrace(_graceDaysFor(s)) == MembershipStatus.blocked;
      case 'Archived':
        return s.effectiveStatusWithGrace(_graceDaysFor(s)) == MembershipStatus.archived;
      default:
        return s.effectiveStatusWithGrace(_graceDaysFor(s)).name.toLowerCase() == filter.toLowerCase();
    }
  }

  void _setFilter(String filter) {
    setState(() => _selectedFilter = filter);
    ref.read(studentListViewStateProvider.notifier).state =
        ref.read(studentListViewStateProvider).copyWith(selectedFilter: filter);
  }

  void _setSortOrder(StudentSortOrder order) {
    setState(() => _selectedSortOrder = order);
    ref.read(studentListViewStateProvider.notifier).state =
        ref.read(studentListViewStateProvider).copyWith(sortOrderName: order.name);
    SharedPreferences.getInstance().then((prefs) {
      prefs.setString('admin_students_sort_order', order.name);
    }).catchError((_) {});
  }

  void _openStudentDetail(StudentModel student) {
    final currentOffset = _scrollController.hasClients ? _scrollController.position.pixels : 0.0;
    ref.read(studentListViewStateProvider.notifier).state =
        ref.read(studentListViewStateProvider).copyWith(
              selectedStudentId: student.id,
              scrollOffset: currentOffset,
            );
    context.push('/admin/students/${student.id}', extra: student);
  }

  @override
  void initState() {
    super.initState();
    final savedView = ref.read(studentListViewStateProvider);
    if (widget.initialFilter != null && widget.initialFilter!.isNotEmpty) {
      _selectedFilter = _normalizeFilter(widget.initialFilter);
      Future.microtask(() {
        if (!mounted) return;
        ref.read(studentListViewStateProvider.notifier).state =
            ref.read(studentListViewStateProvider).copyWith(selectedFilter: _selectedFilter);
      });
    } else {
      _selectedFilter = savedView.selectedFilter;
    }
    _desktopSelectedStudentId = savedView.selectedStudentId;
    if (savedView.searchQuery.isNotEmpty) {
      _searchController.text = savedView.searchQuery;
      _searchQuery = savedView.searchQuery.toLowerCase().trim();
    }
    if (savedView.sortOrderName != null) {
      for (final val in StudentSortOrder.values) {
        if (val.name == savedView.sortOrderName) {
          _selectedSortOrder = val;
          break;
        }
      }
    } else {
      SharedPreferences.getInstance().then((prefs) {
        final savedSort = prefs.getString('admin_students_sort_order');
        if (savedSort != null && savedSort.isNotEmpty && mounted) {
          for (final val in StudentSortOrder.values) {
            if (val.name == savedSort) {
              setState(() => _selectedSortOrder = val);
              break;
            }
          }
        }
      }).catchError((_) {});
    }
    _scrollController = ScrollController(initialScrollOffset: savedView.scrollOffset);
    _scrollController.addListener(_onScroll);
    _loadLastContactedMap();
  }

  Future<void> _loadLastContactedMap() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString('admin_last_whatsapp_contact_map');
      if (raw != null && raw.isNotEmpty && mounted) {
        final decoded = jsonDecode(raw) as Map<String, dynamic>;
        setState(() {
          _lastContactedMsByStudentId = decoded.map((k, v) => MapEntry(k, (v as num).toInt()));
        });
      }
    } catch (_) {}
  }

  Future<void> _markStudentContacted(String studentId) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    if (mounted) {
      setState(() {
        _lastContactedMsByStudentId[studentId] = nowMs;
      });
    } else {
      _lastContactedMsByStudentId[studentId] = nowMs;
    }
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('admin_last_whatsapp_contact_map', jsonEncode(_lastContactedMsByStudentId));
    } catch (_) {}
  }

  Widget? _buildLastContactedPill(String studentId) {
    final ms = _lastContactedMsByStudentId[studentId];
    if (ms == null) return null;
    final dt = DateTime.fromMillisecondsSinceEpoch(ms);
    final now = DateTime.now();
    final daysAgo = DateTime(now.year, now.month, now.day)
        .difference(DateTime(dt.year, dt.month, dt.day))
        .inDays;
    if (daysAgo < 0 || daysAgo > 7) return null;
    final label = daysAgo == 0 ? 'Nudged Today' : 'Nudged ${daysAgo}d ago';
    return Container(
      margin: const EdgeInsets.only(top: 4),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: const Color(0xFF25D366).withValues(alpha: 0.12),
        border: Border.all(color: const Color(0xFF25D366).withValues(alpha: 0.35)),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.done_all_rounded, size: 11, color: Color(0xFF16A34A)),
          const SizedBox(width: 3),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF15803D),
              fontSize: 9.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void didUpdateWidget(covariant StudentListScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialFilter != null && widget.initialFilter != oldWidget.initialFilter) {
      final normalized = _normalizeFilter(widget.initialFilter);
      setState(() {
        _selectedFilter = normalized;
      });
      ref.read(studentListViewStateProvider.notifier).state =
          ref.read(studentListViewStateProvider).copyWith(selectedFilter: normalized);
    }
  }

  void _onScroll() {
    if (_scrollController.hasClients) {
      final pos = _scrollController.position;
      ref.read(studentListViewStateProvider.notifier).state =
          ref.read(studentListViewStateProvider).copyWith(scrollOffset: pos.pixels);
      if (pos.pixels >= pos.maxScrollExtent - 200) {
        ref.read(studentPageProvider.notifier).loadMore();
      }
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _edgeFabCollapseNotifier.dispose();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  String? _resolveStudentSeatId(StudentModel student, [List<SeatModel>? seats]) {
    final isInactiveOrArchived =
        student.membershipStatus == MembershipStatus.inactive ||
        student.membershipStatus == MembershipStatus.archived;

    if (seats != null) {
      final studentUid = student.userId;
      for (final seat in seats) {
        if (seat.studentId == student.id ||
            (studentUid != null && studentUid.isNotEmpty && seat.studentId == studentUid)) {
          return seat.id;
        }
      }
      if (isInactiveOrArchived) return null;
      return (student.seatId != null && student.seatId!.isNotEmpty) ? student.seatId : null;
    }

    final liveSeatId = _seatIdByStudentId[student.id] ??
        (student.userId != null && student.userId!.isNotEmpty ? _seatIdByStudentId[student.userId!] : null);
    if (liveSeatId != null && liveSeatId.isNotEmpty) {
      return liveSeatId;
    }
    // Never display a stale released desk badge for inactive/archived students
    if (isInactiveOrArchived && _seatIdByStudentId.isNotEmpty) {
      return null;
    }
    if (student.seatId != null && student.seatId!.isNotEmpty) {
      return student.seatId;
    }
    return null;
  }

  List<StudentModel> _filteredStudents(List<StudentModel> all) {
    if (_searchQuery.isEmpty) return all;
    final q = _searchQuery.toLowerCase().trim();
    return all.where((s) {
      final nameMatch = s.name.toLowerCase().contains(q);
      final phoneMatch = s.phone.contains(q);
      final idMatch = s.membershipNumber?.toLowerCase().contains(q) ?? false;
      final emailMatch = s.email.toLowerCase().contains(q);

      final effectiveSeat = _resolveStudentSeatId(s);
      final seatRaw = effectiveSeat?.toLowerCase() ?? '';
      final seatLabel = SeatHelper.formatSeatLabel(seatId: effectiveSeat, includePrefix: false).toLowerCase();
      final seatMatch = seatRaw.contains(q) ||
          seatLabel == q ||
          '#$seatLabel' == q ||
          'seat $seatLabel'.contains(q) ||
          'desk $seatLabel'.contains(q);

      return nameMatch || phoneMatch || idMatch || emailMatch || seatMatch;
    }).toList();
  }

  void _applySort(List<StudentModel> list) {
    switch (_selectedSortOrder) {
      case StudentSortOrder.recent:
        list.sort((a, b) {
          final aDate = a.effectiveAdmissionDate;
          final bDate = b.effectiveAdmissionDate;
          final cmp = bDate.compareTo(aDate); // Recent admissions first
          if (cmp != 0) return cmp;
          final aId = a.membershipNumber ?? a.id;
          final bId = b.membershipNumber ?? b.id;
          return bId.compareTo(aId);
        });
        break;
      case StudentSortOrder.nameAsc:
        list.sort((a, b) => a.name.toLowerCase().trim().compareTo(b.name.toLowerCase().trim()));
        break;
      case StudentSortOrder.seatNumber:
        list.sort((a, b) {
          final aSeat = (_resolveStudentSeatId(a) ?? '').trim();
          final bSeat = (_resolveStudentSeatId(b) ?? '').trim();
          final aHasSeat = aSeat.isNotEmpty;
          final bHasSeat = bSeat.isNotEmpty;
          if (!aHasSeat && !bHasSeat) return 0;
          if (!aHasSeat) return 1; // Unassigned desks at bottom
          if (!bHasSeat) return -1;
          final aNum = int.tryParse(SeatHelper.formatSeatNumberOnly(seatId: aSeat));
          final bNum = int.tryParse(SeatHelper.formatSeatNumberOnly(seatId: bSeat));
          if (aNum != null && bNum != null) {
            final cmp = aNum.compareTo(bNum);
            if (cmp != 0) return cmp;
          } else if (aNum != null) {
            return -1;
          } else if (bNum != null) {
            return 1;
          }
          return SeatHelper.compareNatural(aSeat, bSeat);
        });
        break;
      case StudentSortOrder.expirySoon:
        list.sort((a, b) {
          if (a.planEndDate == null && b.planEndDate == null) return 0;
          if (a.planEndDate == null) return 1;
          if (b.planEndDate == null) return -1;
          final cmp = a.planEndDate!.compareTo(b.planEndDate!);
          if (cmp != 0) return cmp;
          return a.name.toLowerCase().compareTo(b.name.toLowerCase());
        });
        break;
      case StudentSortOrder.highestDue:
        list.sort((a, b) {
          final aDue = a.pendingDueBalance ?? 0.0;
          final bDue = b.pendingDueBalance ?? 0.0;
          if (aDue != bDue) return bDue.compareTo(aDue);
          return b.effectiveAdmissionDate.compareTo(a.effectiveAdmissionDate);
        });
        break;
    }
  }

  Future<void> _runSearch(String query) async {
    final cleanQ = query.trim();
    if (cleanQ.isEmpty) {
      setState(() {
        _searchResults = null;
        _isSearching = false;
      });
      return;
    }
    setState(() => _isSearching = true);
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    if (libraryId.isEmpty) {
      setState(() => _isSearching = false);
      return;
    }

    try {
      final localLoaded = ref.read(studentPageProvider).students;
      final localMatches = _filteredStudents(localLoaded);
      final List<StudentModel> serverResults = [];

      // Query 1: Exact / prefix on name in TitleCase format (e.g. "Ashish" if user typed "ashish")
      final titleQuery = cleanQ.length > 1
          ? cleanQ[0].toUpperCase() + cleanQ.substring(1)
          : cleanQ.toUpperCase();

      final snapTitle = await FirebaseFirestore.instance
          .collection('libraries').doc(libraryId)
          .collection('students')
          .orderBy('name')
          .startAt([titleQuery])
          .endAt(['$titleQuery\uf8ff'])
          .limit(15)
          .get();
      serverResults.addAll(snapTitle.docs.map((d) => StudentModel.fromJson({...d.data(), 'id': d.id})));

      // Query 1b: Lowercase prefix fallback for names stored without TitleCase
      final lowerQuery = cleanQ.toLowerCase();
      if (lowerQuery != titleQuery) {
        final snapLower = await FirebaseFirestore.instance
            .collection('libraries').doc(libraryId)
            .collection('students')
            .orderBy('name')
            .startAt([lowerQuery])
            .endAt(['$lowerQuery\uf8ff'])
            .limit(10)
            .get();
        serverResults.addAll(snapLower.docs.map((d) => StudentModel.fromJson({...d.data(), 'id': d.id})));
      }

      // Query 2: Membership ID
      final snapId = await FirebaseFirestore.instance
          .collection('libraries').doc(libraryId)
          .collection('students')
          .where('membershipNumber', isGreaterThanOrEqualTo: cleanQ.toUpperCase())
          .where('membershipNumber', isLessThanOrEqualTo: '${cleanQ.toUpperCase()}\uf8ff')
          .limit(5)
          .get();
      serverResults.addAll(snapId.docs.map((d) => StudentModel.fromJson({...d.data(), 'id': d.id})));

      // Query 3: Phone number prefix
      final snapPhone = await FirebaseFirestore.instance
          .collection('libraries').doc(libraryId)
          .collection('students')
          .where('phone', isGreaterThanOrEqualTo: cleanQ)
          .where('phone', isLessThanOrEqualTo: '$cleanQ\uf8ff')
          .limit(5)
          .get();
      serverResults.addAll(snapPhone.docs.map((d) => StudentModel.fromJson({...d.data(), 'id': d.id})));

      // Merge local matches and server results without duplicates
      final seen = <String>{};
      final merged = [...localMatches, ...serverResults].where((s) => seen.add(s.id)).toList();

      if (mounted) {
        setState(() {
          _searchResults = merged;
          _isSearching = false;
        });
      }
    } catch (_) {
      if (mounted) {
        final localLoaded = ref.read(studentPageProvider).students;
        setState(() {
          _searchResults = _filteredStudents(localLoaded);
          _isSearching = false;
        });
      }
    }
  }

  String _formatDeskWithSection(StudentModel student) {
    final effectiveSeatId = _resolveStudentSeatId(student);
    final baseLabel = SeatHelper.formatDeskLabel(seatId: effectiveSeatId);
    if (_hasMultipleSections) {
      final effectiveSecId = student.sectionId ?? (effectiveSeatId != null ? _sectionIdBySeatId[effectiveSeatId] : null);
      if (effectiveSecId != null && effectiveSecId.isNotEmpty) {
        final secName = _sectionNameById[effectiveSecId];
        if (secName != null && secName.isNotEmpty) {
          return '$baseLabel • $secName';
        }
      }
    }
    return baseLabel;
  }

  @override
  Widget build(BuildContext context) {
    final studentState = ref.watch(studentPageProvider);
    final theme = Theme.of(context);
    final allSeats = ref.watch(allSeatsProvider);
    final sections = ref.watch(sectionsProvider).value ?? const [];

    // Precompute O(1) lookup tables once per build instead of linear-scanning seats per list card
    _seatIdByStudentId = {
      for (final seat in allSeats)
        if (seat.studentId != null && seat.studentId!.isNotEmpty) seat.studentId!: seat.id,
    };
    _sectionIdBySeatId = {
      for (final seat in allSeats) seat.id: seat.sectionId,
    };
    _sectionNameById = {
      for (final sec in sections)
        if (sec.name.isNotEmpty) sec.id: sec.name,
    };
    _hasMultipleSections = sections.length > 1;

    return Scaffold(
      appBar: AppBar(
        title: _isSelectionMode
            ? Text('${_selectedStudentIds.length} Selected')
            : Text(AppLocalizations.of(context)?.navStudents ?? 'Students'),
        actions: [
          if (!_isSelectionMode) ...[
            FilledButton.icon(
              style: FilledButton.styleFrom(
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.sizeOf(context).width < 430 ? 10 : 12,
                  vertical: 6,
                ),
              ),
              icon: const Icon(Icons.person_add_rounded, size: 17),
              label: Text(
                MediaQuery.sizeOf(context).width < 430
                    ? 'Add'
                    : (AppLocalizations.of(context)?.addStudent ?? 'Add Student'),
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
              onPressed: () => _navigateToAddStudent(context),
            ),
            const SizedBox(width: 4),
            IconButton(
              icon: const Icon(Icons.checklist_rounded),
              tooltip: 'Select Students (Bulk Actions)',
              onPressed: () => setState(() => _isSelectionMode = true),
            ),
            if (MediaQuery.sizeOf(context).width >= 520) ...[
              IconButton(
                icon: const Icon(Icons.refresh_rounded),
                tooltip: 'Refresh',
                onPressed: () => ref.read(studentPageProvider.notifier).refresh(),
              ),
              IconButton(
                icon: const Icon(Icons.upload_file),
                tooltip: 'Import CSV',
                onPressed: () => context.push('/admin/students/import'),
              ),
            ] else
              PopupMenuButton<String>(
                tooltip: 'More Actions',
                icon: const Icon(Icons.more_vert_rounded),
                onSelected: (value) {
                  if (value == 'refresh') {
                    ref.read(studentPageProvider.notifier).refresh();
                  } else if (value == 'import') {
                    context.push('/admin/students/import');
                  }
                },
                itemBuilder: (ctx) => const [
                  PopupMenuItem(
                    value: 'refresh',
                    child: ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.refresh_rounded, size: 20),
                      title: Text('Refresh'),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'import',
                    child: ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.upload_file, size: 20),
                      title: Text('Import CSV'),
                    ),
                  ),
                ],
              ),
            const SizedBox(width: 4),
          ],
          if (_isSelectionMode) ...[
            TextButton.icon(
              icon: Icon(
                _lastFilteredStudents.isNotEmpty &&
                        _lastFilteredStudents.every((s) => _selectedStudentIds.contains(s.id))
                    ? Icons.deselect_rounded
                    : Icons.select_all_rounded,
                size: 18,
              ),
              label: Text(
                _lastFilteredStudents.isNotEmpty &&
                        _lastFilteredStudents.every((s) => _selectedStudentIds.contains(s.id))
                    ? 'Deselect All'
                    : 'Select All (${_lastFilteredStudents.length})',
                style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold),
              ),
              onPressed: () {
                setState(() {
                  final allVisibleSelected = _lastFilteredStudents.isNotEmpty &&
                      _lastFilteredStudents.every((s) => _selectedStudentIds.contains(s.id));
                  if (allVisibleSelected) {
                    _selectedStudentIds.clear();
                  } else {
                    _selectedStudentIds = _lastFilteredStudents.map((s) => s.id).toSet();
                  }
                });
              },
            ),
            IconButton(
              icon: const Icon(Icons.close_rounded),
              tooltip: 'Cancel Selection',
              onPressed: () => setState(() {
                _isSelectionMode = false;
                _selectedStudentIds.clear();
              }),
            ),
          ]
        ],
      ),
      bottomNavigationBar: _isSelectionMode ? _buildBulkActionBar(context) : null,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isSplitDesktop = constraints.maxWidth >= 1024;
          final streamStudents = ref.watch(studentsStreamProvider).value;
          final students = (streamStudents != null && streamStudents.isNotEmpty)
              ? streamStudents
              : (studentState.students.isNotEmpty ? studentState.students : (streamStudents ?? []));

          if (studentState.isLoading && students.isEmpty && !_isSearching) {
            return const StudentListSkeleton(count: 6);
          }
          if (studentState.error != null && students.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    AppErrorFormatter.toUserFriendly(studentState.error!, actionContext: 'student'),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () => ref.read(studentPageProvider.notifier).refresh(),
                    icon: const Icon(Icons.refresh),
                    label: Text(AppLocalizations.of(context)?.actionRetry ?? 'Retry'),
                  ),
                ],
              ),
            );
          }

          List<StudentModel> searchResults;
          if (_searchResults != null) {
            // Live sync: merge search matches with latest streamed student objects so status, dues & seat changes reflect live
            final streamMap = {for (final s in students) s.id: s};
            searchResults = _searchResults!.map((s) => streamMap[s.id] ?? s).toList();
          } else {
            searchResults = _filteredStudents(students);
          }
          _graceSettings = ref.watch(gracePeriodSettingsStreamProvider).value;

          var filtered = searchResults.where((s) => _matchesFilter(s, _selectedFilter)).toList();
          _applySort(filtered);
          _lastFilteredStudents = filtered;

          final allRequests = ref.watch(requestsStreamProvider).value ?? [];
          final pendingAdmissions = allRequests.where((r) =>
            r.isPending && (r.type.toLowerCase() == 'registration' || r.type.toLowerCase() == 'newregistration')
          ).toList();

          // If on wide desktop workbench (>= 1024px)
          if (isSplitDesktop) {
            if (filtered.isNotEmpty &&
                (_desktopSelectedStudentId == null ||
                    !filtered.any((s) => s.id == _desktopSelectedStudentId))) {
              _desktopSelectedStudentId = filtered.first.id;
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Left 380px Workbench Rail
                SizedBox(
                  width: 380,
                  child: Column(
                    children: [
                      if (!_isSelectionMode) ...[
                        _buildSearchBar(theme),
                        _buildFilterChips(pendingAdmissionsCount: pendingAdmissions.length),
                      ],
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.25),
                          border: Border(bottom: BorderSide(color: theme.dividerColor, width: 0.5)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${filtered.length} Students',
                              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5, color: theme.colorScheme.onSurface),
                            ),
                            InkWell(
                              onTap: () => _showSortBottomSheet(context, theme),
                              borderRadius: BorderRadius.circular(4),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Sort: ${_getSortLabel(_selectedSortOrder)}',
                                      style: TextStyle(fontSize: 11.5, color: theme.colorScheme.primary, fontWeight: FontWeight.w600),
                                    ),
                                    const SizedBox(width: 2),
                                    Icon(Icons.arrow_drop_down_rounded, size: 14, color: theme.colorScheme.primary),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: (_selectedFilter == 'Pending' && pendingAdmissions.isNotEmpty)
                            ? _buildPendingAdmissionsList(context, theme, pendingAdmissions, filtered)
                            : filtered.isEmpty
                            ? Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.search_off_rounded, size: 40, color: theme.colorScheme.outline),
                                      const SizedBox(height: 8),
                                      const Text('No matching students', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                      const SizedBox(height: 4),
                                      Text('Try changing your search or filter', style: TextStyle(fontSize: 11.5, color: Colors.grey.shade600)),
                                    ],
                                  ),
                                ),
                              )
                            : RefreshIndicator(
                                onRefresh: () async {
                                  await ref.read(studentPageProvider.notifier).loadFirst();
                                },
                                child: ListView.builder(
                                  controller: _scrollController,
                                  scrollCacheExtent: const ScrollCacheExtent.pixels(600),
                                  padding: EdgeInsets.only(top: 4, bottom: 140 + MediaQuery.of(context).padding.bottom),
                                  itemCount: filtered.length,
                                  itemBuilder: (context, index) {
                                    final student = filtered[index];
                                    final isMultiSelected = _selectedStudentIds.contains(student.id);
                                    final isFocused = student.id == _desktopSelectedStudentId;

                                    return PressableScale(
                                      key: ValueKey('desktop_item_${student.id}'),
                                      scaleFactor: 0.99,
                                      onTap: () {
                                        if (_isSelectionMode) {
                                          HapticFeedback.selectionClick();
                                          setState(() {
                                            isMultiSelected
                                                ? _selectedStudentIds.remove(student.id)
                                                : _selectedStudentIds.add(student.id);
                                            if (_selectedStudentIds.isEmpty) _isSelectionMode = false;
                                          });
                                        } else {
                                          HapticFeedback.selectionClick();
                                          setState(() {
                                            _desktopSelectedStudentId = student.id;
                                          });
                                          ref.read(studentListViewStateProvider.notifier).state =
                                              ref.read(studentListViewStateProvider).copyWith(selectedStudentId: student.id);
                                        }
                                      },
                                      onLongPress: () {
                                        HapticFeedback.heavyImpact();
                                        setState(() {
                                          _isSelectionMode = true;
                                          _selectedStudentIds.add(student.id);
                                        });
                                      },
                                      child: _buildDesktopRosterCard(
                                        student: student,
                                        isFocused: isFocused,
                                        isMultiSelected: isMultiSelected,
                                        theme: theme,
                                      ),
                                    );
                                  },
                                ),
                              ),
                      ),
                    ],
                  ),
                ),

                // Vertical Divider Rail
                VerticalDivider(width: 1, thickness: 1, color: theme.dividerColor.withValues(alpha: 0.5)),

                // Right Pane: Active Student Detail Dossier or Empty State
                Expanded(
                  child: _desktopSelectedStudentId != null
                      ? StudentDetailScreen(
                          key: ValueKey(_desktopSelectedStudentId),
                          studentId: _desktopSelectedStudentId!,
                          preloadedStudent: filtered.where((s) => s.id == _desktopSelectedStudentId).firstOrNull ??
                              students.where((s) => s.id == _desktopSelectedStudentId).firstOrNull,
                          isEmbeddedInSplitView: true,
                        )
                      : _buildDesktopEmptyWorkbench(theme),
                ),
              ],
            );
          }

          // Otherwise: Mobile (<720) or Tablet Grid (720-1023)
          return Stack(
            children: [
              NotificationListener<UserScrollNotification>(
                onNotification: (_) {
                  _edgeFabCollapseNotifier.value++;
                  return false;
                },
                child: Column(
            children: [
              if (!_isSelectionMode) ...[
                _buildSearchBar(theme),
                _buildFilterChips(pendingAdmissionsCount: pendingAdmissions.length),
                if (pendingAdmissions.isNotEmpty && _selectedFilter != 'Pending')
                  _buildPendingAdmissionsBanner(context, theme, pendingAdmissions.length),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.15),
                    border: Border(bottom: BorderSide(color: theme.dividerColor.withValues(alpha: 0.35), width: 0.5)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${filtered.length} Students',
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: theme.colorScheme.onSurface),
                      ),
                      InkWell(
                        onTap: () => _showSortBottomSheet(context, theme),
                        borderRadius: BorderRadius.circular(6),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2.5),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: theme.colorScheme.primary.withValues(alpha: 0.25)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(_getSortIcon(_selectedSortOrder), size: 12, color: theme.colorScheme.primary),
                              const SizedBox(width: 4),
                              Text(
                                'Sort: ${_getSortLabel(_selectedSortOrder)}',
                                style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: theme.colorScheme.primary),
                              ),
                              const SizedBox(width: 2),
                              Icon(Icons.arrow_drop_down_rounded, size: 14, color: theme.colorScheme.primary),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              Expanded(
                child: (_selectedFilter == 'Pending' && pendingAdmissions.isNotEmpty)
                    ? _buildPendingAdmissionsList(context, theme, pendingAdmissions, filtered)
                    : students.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.people_outline, size: 64, color: theme.colorScheme.outline),
                            const SizedBox(height: 16),
                            Text(AppLocalizations.of(context)?.noStudentsYet ?? 'No students yet', style: theme.textTheme.titleLarge),
                            const SizedBox(height: 8),
                            Text(AppLocalizations.of(context)?.addFirstStudentHint ?? 'Add your first student to get started', style: theme.textTheme.bodyMedium),
                            const SizedBox(height: 24),
                            ElevatedButton.icon(
                              onPressed: () => _navigateToAddStudent(context),
                              icon: const Icon(Icons.person_add),
                              label: Text(AppLocalizations.of(context)?.addStudent ?? 'Add Student'),
                            ),
                          ],
                        ),
                      )
                    : filtered.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  _selectedFilter == 'Pending'
                                      ? Icons.how_to_reg_outlined
                                      : Icons.search_off_rounded,
                                  size: 64,
                                  color: theme.colorScheme.outline,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  _selectedFilter == 'Pending'
                                      ? 'No pending admissions or approvals'
                                      : (_selectedFilter == 'Due Soon'
                                          ? 'No students expiring in the next 14 days'
                                          : (_selectedFilter == 'Has Dues'
                                              ? 'No students with pending dues'
                                              : (AppLocalizations.of(context)?.noMatchingStudents ?? 'No matching students'))),
                                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  _selectedFilter == 'Pending'
                                      ? 'All student registrations and online admission requests have been reviewed.'
                                      : (AppLocalizations.of(context)?.tryChangingSearchFilter ?? 'Try changing your search or filter'),
                                  style: theme.textTheme.bodyMedium,
                                  textAlign: TextAlign.center,
                                ),
                                if (_selectedFilter != 'All') ...[
                                  const SizedBox(height: 14),
                                  FilledButton.tonalIcon(
                                    onPressed: () => _setFilter('All'),
                                    icon: const Icon(Icons.people_alt_rounded),
                                    label: Text(AppLocalizations.of(context)?.showAllStudents ?? 'Show All Students'),
                                  ),
                                ],
                              ],
                            ),
                          )
                        : constraints.maxWidth >= 720
                            ? RefreshIndicator(
                                onRefresh: () async {
                                  await ref.read(studentPageProvider.notifier).loadFirst();
                                },
                                child: GridView.builder(
                                  controller: _scrollController,
                                  scrollCacheExtent: const ScrollCacheExtent.pixels(600),
                                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 140),
                                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisExtent: 164,
                                    crossAxisSpacing: 12,
                                    mainAxisSpacing: 8,
                                  ),
                                  itemCount: filtered.length,
                                  itemBuilder: (context, index) {
                                    final student = filtered[index];
                                    final isSelected = _selectedStudentIds.contains(student.id);

                                    return PressableScale(
                                      key: ValueKey('grid_item_${student.id}'),
                                      scaleFactor: 0.98,
                                      onTap: () {
                                        if (_isSelectionMode) {
                                          HapticFeedback.selectionClick();
                                          setState(() {
                                            isSelected
                                                ? _selectedStudentIds.remove(student.id)
                                                : _selectedStudentIds.add(student.id);
                                            if (_selectedStudentIds.isEmpty) _isSelectionMode = false;
                                          });
                                        } else {
                                          HapticFeedback.lightImpact();
                                          _openStudentDetail(student);
                                        }
                                      },
                                      onLongPress: () {
                                        HapticFeedback.heavyImpact();
                                        setState(() {
                                          _isSelectionMode = true;
                                          _selectedStudentIds.add(student.id);
                                        });
                                      },
                                      child: _buildStudentCardContent(student, isSelected, theme),
                                    );
                                  },
                                ),
                              )
                            : RefreshIndicator(
                      onRefresh: () async {
                        await ref.read(studentPageProvider.notifier).loadFirst();
                      },
                      child: ListView.builder(
                        controller: _scrollController,
                        scrollCacheExtent: const ScrollCacheExtent.pixels(600),
                        padding: EdgeInsets.only(bottom: 140 + MediaQuery.of(context).padding.bottom),
                        itemCount: filtered.length + 1,
                        itemBuilder: (context, index) {
                          if (index == filtered.length) {
                            if (studentState.isLoading && studentState.students.isNotEmpty) {
                              return const Padding(
                                padding: EdgeInsets.symmetric(vertical: 16.0),
                                child: Center(
                                  child: SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(strokeWidth: 2.5),
                                  ),
                                ),
                              );
                            }
                            if (!studentState.hasMore) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 16.0),
                                child: Center(
                                  child: Text(
                                    'No more students',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: theme.colorScheme.outline,
                                    ),
                                  ),
                                ),
                              );
                            }
                            return const SizedBox.shrink();
                          }

                          final student = filtered[index];
                          final isSelected = _selectedStudentIds.contains(student.id);

                          return _isSelectionMode
                              ? PressableScale(
                                  key: ValueKey('list_item_sel_${student.id}'),
                                  scaleFactor: 0.98,
                                  onTap: () {
                                    HapticFeedback.selectionClick();
                                    setState(() {
                                      isSelected
                                          ? _selectedStudentIds.remove(student.id)
                                          : _selectedStudentIds.add(student.id);
                                      if (_selectedStudentIds.isEmpty) _isSelectionMode = false;
                                    });
                                  },
                                  onLongPress: () {
                                    HapticFeedback.selectionClick();
                                    setState(() {
                                      _selectedStudentIds.add(student.id);
                                    });
                                  },
                                  child: _buildStudentCardContent(student, isSelected, theme),
                                )
                              : Dismissible(
                                  key: ValueKey('student_swipe_${student.id}'),
                                  direction: DismissDirection.horizontal,
                                  dismissThresholds: const {
                                    DismissDirection.startToEnd: 0.35,
                                    DismissDirection.endToStart: 0.35,
                                  },
                                  onUpdate: (details) {
                                    if (details.reached && !_swipeThresholdReached.contains(student.id)) {
                                      _swipeThresholdReached.add(student.id);
                                      HapticFeedback.lightImpact();
                                    } else if (!details.reached && _swipeThresholdReached.contains(student.id)) {
                                      _swipeThresholdReached.remove(student.id);
                                    }
                                  },
                                  confirmDismiss: (direction) async {
                                    _swipeThresholdReached.remove(student.id);
                                    if (direction == DismissDirection.startToEnd) {
                                      HapticFeedback.mediumImpact();
                                      _showQuickContactSheet(student);
                                      return false;
                                    } else if (direction == DismissDirection.endToStart) {
                                      HapticFeedback.mediumImpact();
                                      _showFastActionsSheet(student);
                                      return false;
                                    }
                                    return false;
                                  },
                                  background: Container(
                                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      gradient: const LinearGradient(
                                        colors: [Color(0xFF059669), Color(0xFF10B981)],
                                      ),
                                    ),
                                    alignment: Alignment.centerLeft,
                                    padding: const EdgeInsets.only(left: 20),
                                    child: const Row(
                                      children: [
                                        Icon(Icons.phone_forwarded_rounded, color: Colors.white, size: 22),
                                        SizedBox(width: 8),
                                        Text(
                                          'Call / WhatsApp',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  secondaryBackground: Container(
                                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      gradient: const LinearGradient(
                                        colors: [Color(0xFF6366F1), Color(0xFF4F46E5)],
                                      ),
                                    ),
                                    alignment: Alignment.centerRight,
                                    padding: const EdgeInsets.only(right: 20),
                                    child: const Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Text(
                                          'Quick Actions',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13,
                                          ),
                                        ),
                                        SizedBox(width: 8),
                                        Icon(Icons.bolt_rounded, color: Colors.white, size: 24),
                                      ],
                                    ),
                                  ),
                                  child: PressableScale(
                                    key: ValueKey('list_item_${student.id}'),
                                    scaleFactor: 0.98,
                                    onTap: () {
                                      HapticFeedback.lightImpact();
                                      _openStudentDetail(student);
                                    },
                                    onLongPress: () {
                                      HapticFeedback.heavyImpact();
                                      setState(() {
                                        _isSelectionMode = true;
                                        _selectedStudentIds.add(student.id);
                                      });
                                    },
                                    child: _buildStudentCardContent(student, isSelected, theme),
                                  ),
                                );
                        },
                      ),
                    ),
              ),
            ],
          ),
              ),
              if (!_isSelectionMode)
                Positioned(
                  right: 0,
                  bottom: 84,
                  child: _SmartEdgeAddButton(
                    collapseTrigger: _edgeFabCollapseNotifier,
                    onAddPressed: () => _navigateToAddStudent(context),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  void _navigateToAddStudent(BuildContext context) {
    context.go('/admin/students/add');
  }

  Future<void> _bulkDelete() async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || _selectedStudentIds.isEmpty) return;

    final count = _selectedStudentIds.length;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Delete $count Students?'),
        content: Text('Are you sure you want to delete $count selected students? This will remove them from the active list.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      try {
        final repo = ref.read(studentRepositoryProvider);
        await repo.bulkDelete(libraryId, _selectedStudentIds.toList());
        setState(() {
          _isSelectionMode = false;
          _selectedStudentIds.clear();
        });
        ref.read(studentPageProvider.notifier).refresh();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Successfully deleted $count students.')),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Could not delete selected students. Please try again.')),
          );
        }
      }
    }
  }

  Future<void> _bulkAdjustAdmissionDate() async {
    final selectedCount = _selectedStudentIds.length;
    if (selectedCount == 0) return;

    final now = DateTime.now();
    DateTime chosenDate = DateTime(now.year, now.month, 1);
    bool alsoUpdatePlanStart = true;

    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setDlgState) {
            final theme = Theme.of(context);
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              title: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0284C7).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.edit_calendar_rounded, color: Color(0xFF0284C7), size: 22),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Batch Update Admission Date',
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.people_alt_rounded, size: 16, color: theme.colorScheme.primary),
                          const SizedBox(width: 8),
                          Text(
                            '$selectedCount students selected for update',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'New Admission Date:',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey),
                    ),
                    const SizedBox(height: 6),
                    InkWell(
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: chosenDate,
                          firstDate: DateTime(2000),
                          lastDate: DateTime.now().add(const Duration(days: 365)),
                          helpText: 'Select New Admission Date',
                        );
                        if (picked != null) {
                          setDlgState(() => chosenDate = picked);
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFF0284C7), width: 1.5),
                          borderRadius: BorderRadius.circular(12),
                          color: const Color(0xFF0284C7).withValues(alpha: 0.05),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.calendar_month_rounded, color: Color(0xFF0284C7), size: 20),
                            const SizedBox(width: 10),
                            Text(
                              DateFormat('dd MMMM yyyy').format(chosenDate),
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                            const Spacer(),
                            const Icon(Icons.arrow_drop_down, color: Color(0xFF0284C7)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      children: [
                        ActionChip(
                          label: const Text('1st of Month', style: TextStyle(fontSize: 11)),
                          onPressed: () => setDlgState(() {
                            final n = DateTime.now();
                            chosenDate = DateTime(n.year, n.month, 1);
                          }),
                        ),
                        ActionChip(
                          label: const Text('Today', style: TextStyle(fontSize: 11)),
                          onPressed: () => setDlgState(() => chosenDate = DateTime.now()),
                        ),
                        ActionChip(
                          label: const Text('1st of Last Month', style: TextStyle(fontSize: 11)),
                          onPressed: () => setDlgState(() {
                            final n = DateTime.now();
                            chosenDate = DateTime(n.year, n.month - 1, 1);
                          }),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      value: alsoUpdatePlanStart,
                      onChanged: (val) => setDlgState(() => alsoUpdatePlanStart = val),
                      title: const Text(
                        'Align Plan Cycle Start',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text(
                        'Also updates the billing cycle start date to match the admission date.',
                        style: TextStyle(fontSize: 11.5, color: Colors.grey),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: const Text('Cancel'),
                ),
                FilledButton.icon(
                  onPressed: () => Navigator.pop(ctx, true),
                  icon: const Icon(Icons.check, size: 16),
                  label: Text('Update $selectedCount Students'),
                  style: FilledButton.styleFrom(backgroundColor: const Color(0xFF0284C7)),
                ),
              ],
            );
          },
        );
      },
    );

    if (result != true || !mounted) return;

    final libraryId = ref.read(currentLibraryIdProvider) ?? CurrentLibraryNotifier.defaultLibraryId;
    final repo = ref.read(studentRepositoryProvider);

    try {
      await repo.bulkUpdateAdmissionDate(
        libraryId,
        _selectedStudentIds.toList(),
        chosenDate,
        updatePlanStartDate: alsoUpdatePlanStart,
      );

      if (!mounted) return;
      final count = _selectedStudentIds.length;
      setState(() {
        _isSelectionMode = false;
        _selectedStudentIds.clear();
      });
      ref.read(studentPageProvider.notifier).refresh();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Successfully updated admission date to ${DateFormat("dd MMM yyyy").format(chosenDate)} for $count students.'),
          backgroundColor: const Color(0xFF059669),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not update admission dates. Please try again.'), backgroundColor: Colors.red),
      );
    }
  }

  List<StudentModel> _getSelectedStudents() {
    final map = <String, StudentModel>{};
    for (final s in ref.read(studentPageProvider).students) {
      map[s.id] = s;
    }
    for (final s in (ref.read(studentsStreamProvider).value ?? <StudentModel>[])) {
      map[s.id] = s;
    }
    for (final s in _lastFilteredStudents) {
      map[s.id] = s;
    }
    return map.values.where((s) => _selectedStudentIds.contains(s.id)).toList();
  }

  Widget _buildBulkActionBar(BuildContext context) {
    final theme = Theme.of(context);
    final hasSelection = _selectedStudentIds.isNotEmpty;
    final staff = ref.watch(currentUserStaffProvider).value;
    final canManage = staff?.canManageStudents ?? true;
    final canExport = staff?.canExportData ?? true;
    final canDelete = staff?.canDeleteStudents ?? true;
    final canEditDates = staff?.canEditAdmissionDates ?? true;
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          border: Border(top: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6))),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildBulkPill(
                icon: Icons.campaign_rounded,
                label: 'Message',
                color: const Color(0xFF25D366),
                enabled: hasSelection,
                onTap: _bulkAnnounce,
              ),
              if (canManage) ...[
                const SizedBox(width: 8),
                _buildBulkPill(
                  icon: Icons.manage_accounts_rounded,
                  label: 'Change Status',
                  color: const Color(0xFF2563EB),
                  enabled: hasSelection,
                  onTap: _bulkChangeStatus,
                ),
                const SizedBox(width: 8),
                _buildBulkPill(
                  icon: Icons.card_membership_rounded,
                  label: 'Change Plan',
                  color: const Color(0xFF7C3AED),
                  enabled: hasSelection,
                  onTap: _bulkChangePlan,
                ),
                const SizedBox(width: 8),
                _buildBulkPill(
                  icon: Icons.more_time_rounded,
                  label: 'Extend Expiry',
                  color: const Color(0xFF0D9488),
                  enabled: hasSelection,
                  onTap: _bulkExtendValidity,
                ),
                const SizedBox(width: 8),
                _buildBulkPill(
                  icon: Icons.event_seat_outlined,
                  label: 'Release Seats',
                  color: const Color(0xFFD97706),
                  enabled: hasSelection,
                  onTap: _bulkReleaseSeats,
                ),
              ],
              if (canEditDates) ...[
                const SizedBox(width: 8),
                _buildBulkPill(
                  icon: Icons.edit_calendar_rounded,
                  label: 'Admission Date',
                  color: const Color(0xFF4F46E5),
                  enabled: hasSelection,
                  onTap: _bulkAdjustAdmissionDate,
                ),
              ],
              if (canExport) ...[
                const SizedBox(width: 8),
                _buildBulkPill(
                  icon: Icons.download_rounded,
                  label: 'Export CSV',
                  color: const Color(0xFF059669),
                  enabled: hasSelection,
                  onTap: _bulkExportCsv,
                ),
              ],
              if (canDelete) ...[
                const SizedBox(width: 8),
                _buildBulkPill(
                  icon: Icons.delete_outline_rounded,
                  label: 'Delete',
                  color: Colors.red.shade700,
                  enabled: hasSelection,
                  onTap: _bulkDelete,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBulkPill({
    required IconData icon,
    required String label,
    required Color color,
    required bool enabled,
    required VoidCallback onTap,
  }) {
    return FilledButton.tonalIcon(
      onPressed: enabled ? onTap : null,
      style: FilledButton.styleFrom(
        backgroundColor: enabled ? color.withValues(alpha: 0.12) : null,
        foregroundColor: enabled ? color : null,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      icon: Icon(icon, size: 17),
      label: Text(label, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold)),
    );
  }

  Future<void> _bulkChangeStatus() async {
    if (_selectedStudentIds.isEmpty) return;
    MembershipStatus chosenStatus = MembershipStatus.active;
    bool releaseSeats = false;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('Change Status (${_selectedStudentIds.length} Selected)'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<MembershipStatus>(
                initialValue: chosenStatus,
                decoration: const InputDecoration(
                  labelText: 'New Membership Status',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                items: MembershipStatus.values.map((status) {
                  final String label;
                  final Color dotColor;
                  switch (status) {
                    case MembershipStatus.active:
                      label = 'Active (Reactivate)';
                      dotColor = Colors.green;
                      break;
                    case MembershipStatus.grace:
                      label = 'Grace Period';
                      dotColor = Colors.orange;
                      break;
                    case MembershipStatus.expired:
                      label = 'Expired';
                      dotColor = Colors.red;
                      break;
                    case MembershipStatus.pending:
                      label = 'Pending';
                      dotColor = Colors.blue;
                      break;
                    case MembershipStatus.inactive:
                      label = 'Inactive (Deactivate)';
                      dotColor = Colors.grey;
                      break;
                    case MembershipStatus.archived:
                      label = 'Archived';
                      dotColor = Colors.blueGrey;
                      break;
                    case MembershipStatus.blocked:
                      label = 'Blocked';
                      dotColor = Colors.red.shade900;
                      break;
                  }
                  return DropdownMenuItem<MembershipStatus>(
                    value: status,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
                        ),
                        const SizedBox(width: 8),
                        Text(label),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (v) {
                  if (v != null) {
                    setDlgState(() {
                      chosenStatus = v;
                      releaseSeats = v == MembershipStatus.inactive ||
                          v == MembershipStatus.archived ||
                          v == MembershipStatus.expired ||
                          v == MembershipStatus.blocked;
                    });
                  }
                },
              ),
              if (chosenStatus != MembershipStatus.active) ...[
                const SizedBox(height: 12),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Also release occupied seats', style: TextStyle(fontSize: 13.5)),
                  subtitle: const Text('Frees desks for new admissions', style: TextStyle(fontSize: 11.5)),
                  value: releaseSeats,
                  onChanged: (v) => setDlgState(() => releaseSeats = v),
                ),
              ],
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Apply Status')),
          ],
        ),
      ),
    );
    if (confirmed != true || !mounted) return;

    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    final repo = ref.read(studentRepositoryProvider);
    final count = _selectedStudentIds.length;
    try {
      await repo.bulkChangeStatus(
        libraryId,
        _selectedStudentIds.toList(),
        chosenStatus,
        releaseSeats: chosenStatus != MembershipStatus.active && releaseSeats,
      );
      if (!mounted) return;
      setState(() {
        _isSelectionMode = false;
        _selectedStudentIds.clear();
      });
      ref.read(studentPageProvider.notifier).refresh();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Updated status to ${chosenStatus.name} for $count student(s).')),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppErrorFormatter.toUserFriendly(e))));
      }
    }
  }

  Future<void> _bulkChangePlan() async {
    if (_selectedStudentIds.isEmpty) return;
    final plans = (ref.read(plansStreamProvider).value ?? []).where((p) => p.isActive).toList();
    if (plans.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No active plans available.')),
      );
      return;
    }
    String selectedPlanId = plans.first.id;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('Change Plan (${_selectedStudentIds.length} Selected)'),
          content: DropdownButtonFormField<String>(
            initialValue: selectedPlanId,
            decoration: const InputDecoration(
              labelText: 'Select Plan',
              border: OutlineInputBorder(),
              isDense: true,
            ),
            items: plans
                .map((p) => DropdownMenuItem(value: p.id, child: Text('${p.displayName} (₹${p.price.toInt()})')))
                .toList(),
            onChanged: (v) {
              if (v != null) setDlgState(() => selectedPlanId = v);
            },
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Update Plan')),
          ],
        ),
      ),
    );
    if (confirmed != true || !mounted) return;

    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    final count = _selectedStudentIds.length;
    try {
      await ref.read(studentRepositoryProvider).bulkChangePlan(libraryId, _selectedStudentIds.toList(), selectedPlanId);
      if (!mounted) return;
      setState(() {
        _isSelectionMode = false;
        _selectedStudentIds.clear();
      });
      ref.read(studentPageProvider.notifier).refresh();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Updated plan for $count student(s).')),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppErrorFormatter.toUserFriendly(e))));
      }
    }
  }

  Future<void> _bulkExtendValidity() async {
    if (_selectedStudentIds.isEmpty) return;
    int selectedDays = 7;
    final customCtrl = TextEditingController(text: '7');

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('Extend Expiry (${_selectedStudentIds.length} Selected)'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Add bonus/extension days to plan end date (useful for holidays or maintenance closures):',
                style: TextStyle(fontSize: 12.5),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [3, 7, 15, 30].map((d) {
                  return ChoiceChip(
                    label: Text('+$d Days'),
                    selected: selectedDays == d,
                    onSelected: (_) => setDlgState(() {
                      selectedDays = d;
                      customCtrl.text = '$d';
                    }),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: customCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Days to Add',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                onChanged: (v) {
                  final parsed = int.tryParse(v.trim());
                  if (parsed != null && parsed > 0) setDlgState(() => selectedDays = parsed);
                },
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text('Extend +$selectedDays Days')),
          ],
        ),
      ),
    );
    if (confirmed != true || !mounted) return;

    final days = int.tryParse(customCtrl.text.trim()) ?? selectedDays;
    if (days <= 0) return;

    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    final count = _selectedStudentIds.length;
    try {
      await ref.read(studentRepositoryProvider).bulkExtendValidity(libraryId, _selectedStudentIds.toList(), days);
      if (!mounted) return;
      setState(() {
        _isSelectionMode = false;
        _selectedStudentIds.clear();
      });
      ref.read(studentPageProvider.notifier).refresh();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Extended validity by +$days days for $count student(s).')),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppErrorFormatter.toUserFriendly(e))));
      }
    }
  }

  Future<void> _bulkReleaseSeats() async {
    if (_selectedStudentIds.isEmpty) return;
    final count = _selectedStudentIds.length;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Release Occupied Seats'),
        content: Text('Release desks for $count selected student(s)? Their profiles remain intact.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Release Seats')),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    try {
      await ref.read(studentRepositoryProvider).bulkReleaseSeats(libraryId, _selectedStudentIds.toList());
      if (!mounted) return;
      setState(() {
        _isSelectionMode = false;
        _selectedStudentIds.clear();
      });
      ref.read(studentPageProvider.notifier).refresh();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Released desks for $count student(s).')),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppErrorFormatter.toUserFriendly(e))));
      }
    }
  }

  Future<void> _bulkExportCsv() async {
    final selected = _getSelectedStudents();
    if (selected.isEmpty) return;

    final plans = ref.read(plansStreamProvider).value ?? [];
    final planNameById = {for (final p in plans) p.id: p.displayName};

    final buf = StringBuffer();
    buf.writeln('Name,Phone,Email,Membership ID,Plan,Status,Seat,Joined');
    for (final s in selected) {
      final seatId = _resolveStudentSeatId(s);
      final seatStr = seatId != null ? SeatHelper.formatDeskLabel(seatId: seatId) : 'Unassigned';
      final planStr = s.customPlanName?.isNotEmpty == true
          ? s.customPlanName!
          : (planNameById[s.planId] ?? s.planId ?? '');
      buf.writeln('"${s.name}","${s.phone}","${s.email}","${s.membershipNumber ?? ''}","$planStr","${s.membershipStatus.name}","$seatStr","${s.createdAt?.toIso8601String() ?? ''}"');
    }

    try {
      final fileName = 'students_export_${DateTime.now().millisecondsSinceEpoch}.csv';
      final bytes = utf8.encode(buf.toString());
      await FileDownloadHelper.downloadFile(
        fileName: fileName,
        bytes: bytes,
        mimeType: 'text/csv',
      );
      if (mounted) {
        setState(() {
          _isSelectionMode = false;
          _selectedStudentIds.clear();
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Successfully exported ${selected.length} students to $fileName')),
        );
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppErrorFormatter.toUserFriendly(e))));
    }
  }

  Future<void> _bulkAnnounce() async {
    final selected = _getSelectedStudents();
    if (selected.isEmpty) return;

    final lib = ref.read(currentLibraryProvider).value;
    final libName = (lib?.name.isNotEmpty == true) ? lib!.name : 'Study Centre';
    final helpline = lib?.phone ?? '';
    final upiId = lib?.upiId ?? '';

    String selectedCategory = 'due_reminder';
    String selectedLang = 'mr';
    bool sendInAppNotice = true;
    final ctrl = TextEditingController(
      text: MessageTemplateService.getTemplate(type: selectedCategory, language: selectedLang),
    );

    await showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (dlgCtx, setDlgState) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Row(
              children: [
                const Icon(Icons.campaign_rounded, color: Color(0xFF25D366)),
                const SizedBox(width: 10),
                Expanded(child: Text('Smart Bulk Message (${selected.length})')),
              ],
            ),
            content: SizedBox(
              width: 480,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: selectedCategory,
                      decoration: const InputDecoration(
                        labelText: 'Message Template',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      items: const [
                        DropdownMenuItem(value: 'due_reminder', child: Text('Due / Fee Reminder')),
                        DropdownMenuItem(value: 'expiry_reminder', child: Text('Renewal Reminder')),
                        DropdownMenuItem(value: 'rejoin_offer', child: Text('Re-Join & Desk Waiting Offer')),
                        DropdownMenuItem(value: 'custom', child: Text('Custom Notice / Holiday')),
                      ],
                      onChanged: (v) {
                        if (v == null) return;
                        setDlgState(() {
                          selectedCategory = v;
                          ctrl.text = v == 'custom'
                              ? 'Dear {studentName},\n\nImportant update from {libraryName}: '
                              : MessageTemplateService.getTemplate(type: v, language: selectedLang);
                        });
                      },
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        for (final entry in const [
                          ('en', 'English'),
                          ('mr', 'मराठी'),
                          ('hi', 'हिंदी'),
                        ])
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 2),
                              child: ChoiceChip(
                                label: Center(child: Text(entry.$2, style: const TextStyle(fontSize: 12))),
                                selected: selectedLang == entry.$1,
                                onSelected: (_) {
                                  setDlgState(() {
                                    selectedLang = entry.$1;
                                    if (selectedCategory != 'custom') {
                                      ctrl.text = MessageTemplateService.getTemplate(
                                        type: selectedCategory,
                                        language: selectedLang,
                                      );
                                    }
                                  });
                                },
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: ctrl,
                      maxLines: 5,
                      decoration: InputDecoration(
                        hintText: 'Use {studentName}, {seatLabel}, {planName}, {amount}...',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Tags like {studentName}, {seatLabel}, {planName}, {amount} auto-fill per student.',
                      style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                    ),
                    const SizedBox(height: 8),
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Also send In-App Portal Notification', style: TextStyle(fontSize: 13)),
                      value: sendInAppNotice,
                      onChanged: (v) => setDlgState(() => sendInAppNotice = v),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
              FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: const Color(0xFF25D366)),
                icon: const Icon(Icons.send_rounded, size: 16),
                label: const Text('Prepare & Send'),
                onPressed: () async {
                  final template = ctrl.text.trim();
                  if (template.isEmpty) return;
                  Navigator.pop(ctx);

                  final libraryId = ref.read(currentLibraryIdProvider) ?? '';
                  final plans = ref.read(plansStreamProvider).value ?? [];
                  final planById = {for (final p in plans) p.id: p};

                  String resolveForStudent(StudentModel s) {
                    final seatId = _resolveStudentSeatId(s);
                    final seatStr = seatId != null ? SeatHelper.formatDeskLabel(seatId: seatId) : 'Assigned Desk';
                    final plan = planById[s.planId];
                    final planName = s.customPlanName?.isNotEmpty == true
                        ? s.customPlanName!
                        : (plan?.displayName ?? 'Monthly');
                    final amt = (s.pendingDueBalance ?? 0) > 0
                        ? s.pendingDueBalance!.toStringAsFixed(0)
                        : (s.customPlanFee ?? plan?.price ?? 0).toStringAsFixed(0);
                    return MessageTemplateService.substitute(
                      template,
                      studentName: s.name,
                      seatLabel: seatStr,
                      planName: planName,
                      amount: amt,
                      dueAmount: (s.pendingDueBalance ?? 0).toStringAsFixed(0),
                      membershipId: s.membershipNumber ?? s.id,
                      libraryName: libName,
                      libraryUpiId: upiId,
                      libraryHelpline: helpline,
                    );
                  }

                  if (sendInAppNotice && libraryId.isNotEmpty) {
                    for (final s in selected) {
                      final targetUid = (s.userId != null && s.userId!.isNotEmpty) ? s.userId! : s.id;
                      AppNotificationService.sendNotification(
                        libraryId: libraryId,
                        targetUserId: targetUid,
                        targetRole: 'student',
                        title: 'Notice from $libName',
                        body: resolveForStudent(s),
                        type: 'general',
                      ).ignore();
                    }
                  }

                  final messagingHub = ref.read(messagingHubServiceProvider);
                  final msgConfig = libraryId.isNotEmpty ? await messagingHub.getConfig(libraryId) : const MessagingConfig();

                  if (msgConfig.hasAutomatedWhatsApp && mounted) {
                    final failedStudents = <StudentModel>[];
                    var sentCount = 0;
                    String usedChannel = msgConfig.metaWhatsAppEnabled ? 'Meta Cloud API' : 'Local Bridge';
                    var dialogOpen = true;
                    void Function(void Function())? updateProgress;

                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (progCtx) => StatefulBuilder(
                        builder: (_, setProgState) {
                          updateProgress = setProgState;
                          return AlertDialog(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                            title: const Row(
                              children: [
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(strokeWidth: 2.5),
                                ),
                                SizedBox(width: 12),
                                Expanded(child: Text('Sending Bulk WhatsApp...')),
                              ],
                            ),
                            content: Text(
                              'Dispatched $sentCount of ${selected.length} via $usedChannel',
                            ),
                          );
                        },
                      ),
                    ).then((_) => dialogOpen = false);

                    for (final s in selected) {
                      final res = await messagingHub.sendDirectWhatsAppMessage(
                        config: msgConfig,
                        phone: s.phone,
                        message: resolveForStudent(s),
                      );
                      if (res.sent) {
                        sentCount++;
                        usedChannel = res.channel;
                        await _markStudentContacted(s.id);
                      } else {
                        failedStudents.add(s);
                      }
                      if (dialogOpen) {
                        updateProgress?.call(() {});
                      }
                      await Future.delayed(const Duration(milliseconds: 120));
                    }

                    if (dialogOpen && mounted) {
                      Navigator.of(context, rootNavigator: true).pop();
                    }
                    if (!mounted) return;

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          failedStudents.isEmpty
                              ? '✅ Sent $sentCount/${selected.length} WhatsApp messages via $usedChannel!'
                              : 'Sent $sentCount/${selected.length} via $usedChannel. ${failedStudents.length} queued for manual WhatsApp.',
                        ),
                        backgroundColor: failedStudents.isEmpty ? Colors.green : Colors.orange.shade800,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );

                    if (failedStudents.isEmpty) {
                      setState(() {
                        _isSelectionMode = false;
                        _selectedStudentIds.clear();
                      });
                    } else {
                      _showWhatsAppBroadcastQueue(
                        context,
                        failedStudents,
                        template,
                        perStudentResolver: resolveForStudent,
                      );
                    }
                    return;
                  }

                  if (!mounted) return;
                  if (selected.length == 1) {
                    final formattedPhone = WhatsAppService.formatWhatsAppPhone(selected.first.phone);
                    if (formattedPhone.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Invalid phone number for ${selected.first.name}')),
                      );
                      return;
                    }
                    ExternalLinkHelper.openWhatsApp(
                      context,
                      phone: selected.first.phone,
                      message: resolveForStudent(selected.first),
                    );
                    _markStudentContacted(selected.first.id);
                    setState(() {
                      _isSelectionMode = false;
                      _selectedStudentIds.clear();
                    });
                  } else {
                    _showWhatsAppBroadcastQueue(
                      context,
                      selected,
                      template,
                      perStudentResolver: resolveForStudent,
                    );
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showWhatsAppBroadcastQueue(
    BuildContext context,
    List<StudentModel> students,
    String message, {
    String Function(StudentModel)? perStudentResolver,
  }) {
    final sentIds = <String>{};

    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (sheetCtx, setSheetState) {
            return DraggableScrollableSheet(
              initialChildSize: 0.7,
              minChildSize: 0.5,
              maxChildSize: 0.92,
              expand: false,
              builder: (_, scrollCtrl) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade400,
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
                              color: const Color(0xFF25D366).withValues(alpha: 0.15),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.campaign_rounded, color: Color(0xFF25D366), size: 22),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'WhatsApp Broadcast Queue',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  '${sentIds.length} / ${students.length} dispatched',
                                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                                ),
                              ],
                            ),
                          ),
                          IconButton.filledTonal(
                            tooltip: 'Copy Message',
                            icon: const Icon(Icons.copy_rounded, size: 18),
                            onPressed: () {
                              Clipboard.setData(ClipboardData(text: message));
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Message copied to clipboard!')),
                              );
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.5)),
                        ),
                        child: Text(
                          message,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12.5),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Expanded(
                        child: ListView.separated(
                          controller: scrollCtrl,
                          itemCount: students.length,
                          separatorBuilder: (_, _) => const Divider(height: 1),
                          itemBuilder: (c, idx) {
                            final s = students[idx];
                            final formattedPhone = WhatsAppService.formatWhatsAppPhone(s.phone);
                            final isSent = sentIds.contains(s.id);

                            return ListTile(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                              leading: CircleAvatar(
                                radius: 18,
                                child: Text(s.name.isNotEmpty ? s.name[0].toUpperCase() : '?'),
                              ),
                              title: Text(s.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                              subtitle: Text(
                                '${s.phone}${_resolveStudentSeatId(s) != null ? ' • ${_formatDeskWithSection(s)}' : ''}',
                                style: const TextStyle(fontSize: 12),
                              ),
                              trailing: isSent
                                  ? const Chip(
                                      avatar: Icon(Icons.check_circle_rounded, color: Colors.green, size: 16),
                                      label: Text('Sent', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 11)),
                                    )
                                  : FilledButton.tonalIcon(
                                      style: FilledButton.styleFrom(
                                        visualDensity: VisualDensity.compact,
                                        backgroundColor: const Color(0xFF25D366).withValues(alpha: 0.15),
                                        foregroundColor: const Color(0xFF166534),
                                      ),
                                      icon: const Icon(Icons.send_rounded, size: 14),
                                      label: const Text('Send', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                      onPressed: () async {
                                        if (formattedPhone.isEmpty) {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(content: Text('Invalid phone number for ${s.name}')),
                                          );
                                          return;
                                        }
                                        setSheetState(() => sentIds.add(s.id));
                                        _markStudentContacted(s.id);
                                        final personalized = perStudentResolver != null ? perStudentResolver(s) : message;
                                        await ExternalLinkHelper.openWhatsApp(
                                          ctx,
                                          phone: s.phone,
                                          message: personalized,
                                        );
                                      },
                                    ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  Color _getStatusColor(MembershipStatus status) {
    switch (status) {
      case MembershipStatus.active:
        return const Color(0xFF10B981); // Emerald Green
      case MembershipStatus.grace:
        return const Color(0xFFD97706); // Warm Amber
      case MembershipStatus.expired:
        return const Color(0xFFEF4444); // Red
      case MembershipStatus.blocked:
        return const Color(0xFF991B1B); // Dark Red
      case MembershipStatus.pending:
        return const Color(0xFF0284C7); // Sky Blue
      case MembershipStatus.inactive:
        return const Color(0xFF78716C); // Stone Grey
      default:
        return const Color(0xFF64748B); // Slate Grey (Archived)
    }
  }

  void _showQuickContactSheet(StudentModel student) {
    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    key: ValueKey('sheet_contact_avatar_${student.id}_${student.photoUrl.hashCode}'),
                    backgroundImage: ImageService.getAvatarProvider(student.photoUrl),
                    child: ImageService.getAvatarProvider(student.photoUrl) == null
                        ? Text(student.name.isNotEmpty ? student.name[0].toUpperCase() : '?')
                        : null,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(student.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text(student.phone, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(height: 1),
              const SizedBox(height: 8),
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.phone_rounded, color: Colors.green),
                ),
                title: Text(AppLocalizations.of(context)?.directPhoneCall ?? 'Direct Phone Call', style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text('Call ${student.phone}'),
                onTap: () async {
                  Navigator.pop(ctx);
                  final uri = Uri.parse('tel:${student.phone}');
                  if (await canLaunchUrl(uri)) await launchUrl(uri);
                },
              ),
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF25D366).withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.chat_bubble_outline_rounded, color: Color(0xFF25D366)),
                ),
                title: Text(AppLocalizations.of(context)?.whatsappMessage ?? 'WhatsApp Message', style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: const Text('Open WhatsApp reminder / chat'),
                onTap: () async {
                  Navigator.pop(ctx);
                  if (context.mounted) {
                    await _sendWhatsAppNudge(student);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _sendWhatsAppNudge(StudentModel student) async {
    final lib = ref.read(currentLibraryProvider).value;
    final libName = lib?.name.isNotEmpty == true ? lib!.name : 'Study Centre';
    String message;
    if ((student.pendingDueBalance ?? 0) > 0) {
      message = 'Dear ${student.name},\n\nYou have a pending fee of ₹${student.pendingDueBalance!.toStringAsFixed(0)} for your study library membership at $libName. Kindly clear it at your earliest convenience.\n\nThank you,\n$libName';
    } else if (student.isExpired || student.membershipStatus == MembershipStatus.grace) {
      final expStr = student.planEndDate != null ? DateFormat('dd MMM yyyy').format(student.planEndDate!) : 'recently';
      message = 'Dear ${student.name},\n\nYour library membership expired on $expStr. Please renew your plan to continue using your study seat.\n\nThank you,\n$libName';
    } else if (student.planEndDate != null) {
      final expStr = DateFormat('dd MMM yyyy').format(student.planEndDate!);
      message = 'Dear ${student.name},\n\nThis is a friendly reminder that your library membership is expiring soon on $expStr. Please visit the reception or use the app to renew in advance.\n\nThank you,\n$libName';
    } else {
      message = 'Hello ${student.name},\n\nGreetings from $libName!\n\nBest regards,\n$libName';
    }

    final sent = await WhatsAppService().sendMessage(
      student.phone,
      message,
      recipientName: student.name,
      title: 'Message ${student.name}',
      context: context,
    );
    if (sent) {
      await _markStudentContacted(student.id);
    }
  }

  void _showFastActionsSheet(StudentModel student) {
    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20, 16, 20, 16 + MediaQuery.of(ctx).padding.bottom),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    key: ValueKey('sheet_fast_action_avatar_${student.id}_${student.photoUrl.hashCode}'),
                    backgroundImage: ImageService.getAvatarProvider(student.photoUrl),
                    child: ImageService.getAvatarProvider(student.photoUrl) == null
                        ? Text(student.name.isNotEmpty ? student.name[0].toUpperCase() : '?')
                        : null,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(student.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text('Status: ${student.effectiveStatusWithGrace(_graceDaysFor(student)).name.toUpperCase()}', style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(height: 1),
              const SizedBox(height: 8),
              ListTile(
                leading: const Icon(Icons.person_outline_rounded, color: Colors.blue),
                title: Text(AppLocalizations.of(context)?.viewFullProfileDossier ?? 'View Full Profile & Dossier'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.pop(ctx);
                  _openStudentDetail(student);
                },
              ),
              ListTile(
                leading: const Icon(Icons.payment_rounded, color: Colors.teal),
                title: const Text('Record Payment / Collect Due'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.pop(ctx);
                  context.push('/admin/payments/record/${student.id}');
                },
              ),
              ListTile(
                leading: const Icon(Icons.badge_outlined, color: Colors.purple),
                title: const Text('View Digital Pass / ID Card'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.pop(ctx);
                  context.push('/admin/students/${student.id}/id-card');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget? _buildStatusContextPill(
    StudentModel student,
    MembershipStatus effStatus, {
    bool compact = false,
    bool onHighlightedCard = false,
  }) {
    String? text;
    Color? color;
    final now = DateTime.now();
    final todayMid = DateTime(now.year, now.month, now.day);
    final end = student.planEndDate;
    final daysLeft = end != null
        ? DateTime(end.year, end.month, end.day).difference(todayMid).inDays
        : null;

    if (effStatus == MembershipStatus.active && end != null) {
      final dateStr = DateFormat('dd MMM').format(end);
      if (daysLeft != null && daysLeft >= 0 && daysLeft <= 14) {
        text = daysLeft == 0 ? 'Due Today • $dateStr' : 'Valid till $dateStr (${daysLeft}d left)';
        color = const Color(0xFFEA580C);
      } else if (daysLeft != null && daysLeft > 14) {
        text = 'Valid till ${DateFormat('dd MMM yyyy').format(end)} (${daysLeft}d)';
        color = const Color(0xFF059669);
      }
    } else if (effStatus == MembershipStatus.active && end == null) {
      text = 'Validity not set';
      color = const Color(0xFF64748B);
    } else if (effStatus == MembershipStatus.grace) {
      if (student.planEndDate == null && student.graceEndDate == null) {
        text = 'Grace • Expiry not set';
      } else {
        final gTotal = _graceDaysFor(student);
        final gDay = student.graceDayNumberWith(gTotal);
        final graceLeft = student.graceDaysRemainingWith(gTotal);
        text = graceLeft == 0
            ? 'Grace Day $gDay/$gTotal • Ends today'
            : 'Grace Day $gDay/$gTotal • ${graceLeft}d left';
      }
      color = const Color(0xFFB45309);
    } else if (effStatus == MembershipStatus.expired && daysLeft != null && daysLeft < 0) {
      text = 'Expired ${daysLeft.abs()}d ago';
      color = const Color(0xFFEF4444);
    } else if (effStatus == MembershipStatus.pending) {
      text = 'Awaiting Payment';
      color = const Color(0xFF0284C7);
    }

    if (text == null || color == null) return null;
    return Container(
      margin: EdgeInsets.only(top: compact ? 2 : 4),
      padding: EdgeInsets.symmetric(horizontal: compact ? 5 : 7, vertical: compact ? 1.5 : 2),
      decoration: BoxDecoration(
        color: onHighlightedCard
            ? Colors.white.withValues(alpha: 0.94)
            : color.withValues(alpha: 0.12),
        border: Border.all(
          color: onHighlightedCard
              ? color.withValues(alpha: 0.55)
              : color.withValues(alpha: 0.35),
        ),
        borderRadius: BorderRadius.circular(compact ? 4 : 6),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: compact ? 8.5 : 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildStudentCardContent(StudentModel student, bool isSelected, ThemeData theme) {
    final effStatus = student.effectiveStatusWithGrace(_graceDaysFor(student));
    final statusColor = _getStatusColor(effStatus);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      key: ValueKey('student_card_${student.id}'),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: isSelected
            ? theme.colorScheme.primaryContainer.withValues(alpha: isDark ? 0.3 : 0.4)
            : theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected
              ? theme.colorScheme.primary
              : (isDark ? Colors.white.withValues(alpha: 0.08) : const Color(0xFFE2E8F0)),
          width: isSelected ? 1.5 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: 5,
              child: ColoredBox(color: statusColor),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 12, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Row 1: Avatar + Full-width Name/ID/Phone + Status Badge
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Stack(
                        children: [
                          HeroMode(
                            enabled: MediaQuery.sizeOf(context).width < 900,
                            child: Hero(
                              tag: 'student-avatar-${student.id}',
                              child: CircleAvatar(
                                key: ValueKey('avatar_${student.id}_${student.photoUrl.hashCode}'),
                                radius: 21,
                                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                                backgroundImage: ImageService.getAvatarProvider(student.photoUrl),
                                child: ImageService.getAvatarProvider(student.photoUrl) == null
                                    ? Text(
                                        student.name.isNotEmpty ? student.name[0].toUpperCase() : '?',
                                        style: const TextStyle(fontWeight: FontWeight.bold),
                                      )
                                    : null,
                              ),
                            ),
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              width: 11,
                              height: 11,
                              decoration: BoxDecoration(
                                color: statusColor,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: theme.cardColor,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Material(
                              type: MaterialType.transparency,
                              child: Text(
                                student.name,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                  letterSpacing: -0.2,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 6,
                              runSpacing: 2,
                              children: [
                                if (student.membershipNumber != null && student.membershipNumber!.isNotEmpty)
                                  Text(
                                    '#${student.membershipNumber} •',
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w600,
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                Text(
                                  student.phone,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (_isSelectionMode)
                        Icon(
                          isSelected ? Icons.check_circle_rounded : Icons.circle_outlined,
                          color: isSelected ? theme.colorScheme.primary : theme.colorScheme.outline,
                          size: 24,
                        )
                      else
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: statusColor.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                effStatus.name.toUpperCase(),
                                style: TextStyle(
                                  color: statusColor,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ),
                            if ((student.pendingDueBalance ?? 0) > 0) ...[
                              const SizedBox(height: 4),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.red.withValues(alpha: 0.12),
                                  border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  'Due ₹${student.pendingDueBalance!.toStringAsFixed(0)}',
                                  style: const TextStyle(
                                    color: Colors.red,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.bold,
                                    fontFeatures: [FontFeature.tabularFigures()],
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Row 2: Desk + Context Pill on Left, Call + WhatsApp on Right
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            if (_resolveStudentSeatId(student) != null && _resolveStudentSeatId(student)!.isNotEmpty)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                                decoration: BoxDecoration(
                                  color: isDark ? theme.colorScheme.surfaceContainerHighest : const Color(0xFFF1F5F9),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(color: isDark ? Colors.white12 : const Color(0xFFCBD5E1), width: 0.8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.chair_rounded, size: 11, color: isDark ? theme.colorScheme.primary : const Color(0xFF0284C7)),
                                    const SizedBox(width: 4),
                                    Text(
                                      _formatDeskWithSection(student),
                                      style: TextStyle(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.bold,
                                        color: theme.colorScheme.onSurface,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            else
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                                decoration: BoxDecoration(
                                  color: Colors.grey.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.chair_outlined, size: 11, color: Colors.grey.shade600),
                                    const SizedBox(width: 4),
                                    Text(
                                      'No Desk',
                                      style: TextStyle(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ?_buildStatusContextPill(student, effStatus),
                            ?_buildLastContactedPill(student.id),
                          ],
                        ),
                      ),
                      if (!_isSelectionMode) ...[
                        const SizedBox(width: 8),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.phone_outlined, size: 18, color: Color(0xFF2563EB)),
                              tooltip: 'Call ${student.name}',
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                              onPressed: () async {
                                HapticFeedback.selectionClick();
                                final uri = Uri.parse('tel:${student.phone}');
                                if (await canLaunchUrl(uri)) await launchUrl(uri);
                              },
                            ),
                            const SizedBox(width: 2),
                            IconButton(
                              icon: const Icon(Icons.chat_bubble_outline_rounded, size: 18, color: Color(0xFF25D366)),
                              tooltip: 'WhatsApp ${student.name}',
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                              onPressed: () {
                                HapticFeedback.selectionClick();
                                _sendWhatsAppNudge(student);
                              },
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                      if (student.isAtChurnRisk || effStatus == MembershipStatus.grace) ...[
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF59E0B).withValues(alpha: 0.12),
                            border: Border.all(color: const Color(0xFFF59E0B).withValues(alpha: 0.35)),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            children: [
                              const Text('⚠️', style: TextStyle(fontSize: 10)),
                              const SizedBox(width: 5),
                              Expanded(
                                child: Text(
                                  student.churnRiskReasonWithGrace(_graceDaysFor(student)) ?? student.churnRiskReason ?? 'Renewal Needed',
                                  style: const TextStyle(
                                    color: Color(0xFFB45309),
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
            ],
          ),
      ),
    );
  }

  Widget _buildSearchBar(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by name, phone, ID, or desk...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                            _searchResults = null;
                          });
                          ref.read(studentListViewStateProvider.notifier).state =
                              ref.read(studentListViewStateProvider).copyWith(searchQuery: '');
                        },
                      )
                    : null,
                border: const OutlineInputBorder(),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              onChanged: (v) {
                setState(() => _searchQuery = v.toLowerCase().trim());
                ref.read(studentListViewStateProvider.notifier).state =
                    ref.read(studentListViewStateProvider).copyWith(searchQuery: v.trim());
                _debounce?.cancel();
                _debounce = Timer(const Duration(milliseconds: 400), () => _runSearch(v.trim()));
              },
            ),
          ),
          const SizedBox(width: 8),
          PopupMenuButton<StudentSortOrder>(
            tooltip: 'Sort Students',
            icon: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: theme.colorScheme.outlineVariant),
              ),
              child: Icon(Icons.sort_rounded, size: 20, color: theme.colorScheme.primary),
            ),
            initialValue: _selectedSortOrder,
            constraints: const BoxConstraints(minWidth: 260),
            onSelected: _setSortOrder,
            itemBuilder: (ctx) => [
              PopupMenuItem(
                value: StudentSortOrder.recent,
                child: Row(
                  children: [
                    Icon(
                      Icons.history_rounded,
                      size: 18,
                      color: _selectedSortOrder == StudentSortOrder.recent ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Recent Admissions First',
                        style: TextStyle(
                          fontWeight: _selectedSortOrder == StudentSortOrder.recent ? FontWeight.bold : FontWeight.normal,
                          color: _selectedSortOrder == StudentSortOrder.recent ? theme.colorScheme.primary : null,
                        ),
                      ),
                    ),
                    if (_selectedSortOrder == StudentSortOrder.recent)
                      Icon(Icons.check_rounded, size: 18, color: theme.colorScheme.primary),
                  ],
                ),
              ),
              PopupMenuItem(
                value: StudentSortOrder.seatNumber,
                child: Row(
                  children: [
                    Icon(
                      Icons.chair_rounded,
                      size: 18,
                      color: _selectedSortOrder == StudentSortOrder.seatNumber ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Desk Number (Low → High)',
                        style: TextStyle(
                          fontWeight: _selectedSortOrder == StudentSortOrder.seatNumber ? FontWeight.bold : FontWeight.normal,
                          color: _selectedSortOrder == StudentSortOrder.seatNumber ? theme.colorScheme.primary : null,
                        ),
                      ),
                    ),
                    if (_selectedSortOrder == StudentSortOrder.seatNumber)
                      Icon(Icons.check_rounded, size: 18, color: theme.colorScheme.primary),
                  ],
                ),
              ),
              PopupMenuItem(
                value: StudentSortOrder.nameAsc,
                child: Row(
                  children: [
                    Icon(
                      Icons.sort_by_alpha_rounded,
                      size: 18,
                      color: _selectedSortOrder == StudentSortOrder.nameAsc ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Name (A → Z)',
                        style: TextStyle(
                          fontWeight: _selectedSortOrder == StudentSortOrder.nameAsc ? FontWeight.bold : FontWeight.normal,
                          color: _selectedSortOrder == StudentSortOrder.nameAsc ? theme.colorScheme.primary : null,
                        ),
                      ),
                    ),
                    if (_selectedSortOrder == StudentSortOrder.nameAsc)
                      Icon(Icons.check_rounded, size: 18, color: theme.colorScheme.primary),
                  ],
                ),
              ),
              PopupMenuItem(
                value: StudentSortOrder.expirySoon,
                child: Row(
                  children: [
                    Icon(
                      Icons.event_busy_rounded,
                      size: 18,
                      color: _selectedSortOrder == StudentSortOrder.expirySoon ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Expiring Soonest First',
                        style: TextStyle(
                          fontWeight: _selectedSortOrder == StudentSortOrder.expirySoon ? FontWeight.bold : FontWeight.normal,
                          color: _selectedSortOrder == StudentSortOrder.expirySoon ? theme.colorScheme.primary : null,
                        ),
                      ),
                    ),
                    if (_selectedSortOrder == StudentSortOrder.expirySoon)
                      Icon(Icons.check_rounded, size: 18, color: theme.colorScheme.primary),
                  ],
                ),
              ),
              PopupMenuItem(
                value: StudentSortOrder.highestDue,
                child: Row(
                  children: [
                    Icon(
                      Icons.money_off_rounded,
                      size: 18,
                      color: _selectedSortOrder == StudentSortOrder.highestDue ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Highest Dues / Defaulters',
                        style: TextStyle(
                          fontWeight: _selectedSortOrder == StudentSortOrder.highestDue ? FontWeight.bold : FontWeight.normal,
                          color: _selectedSortOrder == StudentSortOrder.highestDue ? theme.colorScheme.primary : null,
                        ),
                      ),
                    ),
                    if (_selectedSortOrder == StudentSortOrder.highestDue)
                      Icon(Icons.check_rounded, size: 18, color: theme.colorScheme.primary),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getFilterChipColor(String filter, ThemeData theme) {
    switch (filter) {
      case 'Active':
        return const Color(0xFF10B981); // Emerald Green
      case 'Due Soon':
        return const Color(0xFFF59E0B); // Amber
      case 'Has Dues':
        return const Color(0xFFEA580C); // Deep Orange
      case 'At Risk':
        return const Color(0xFF9333EA); // Purple
      case 'Incomplete':
        return const Color(0xFF0891B2); // Teal
      case 'Frozen':
        return const Color(0xFF0EA5E9); // Ice Blue
      case 'Expired':
        return const Color(0xFFEF4444); // Red
      case 'Grace':
        return const Color(0xFFD97706); // Warm Amber
      case 'Pending':
        return const Color(0xFF0284C7); // Sky Blue
      case 'Inactive':
        return const Color(0xFF78716C); // Stone Grey
      case 'Blocked':
        return const Color(0xFF991B1B); // Dark Red
      case 'Archived':
        return const Color(0xFF64748B); // Slate Grey
      default:
        return theme.colorScheme.primary;
    }
  }

  Widget _buildFilterChips({int pendingAdmissionsCount = 0}) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final allStudents = ref.watch(studentsStreamProvider).value ??
        ref.watch(studentPageProvider).students;
    final isWide = MediaQuery.sizeOf(context).width >= 720;

    final chips = _filters.map((f) {
      final isPendingChip = f == 'Pending';
      final showBadge = isPendingChip && pendingAdmissionsCount > 0;
      final count = allStudents.where((s) => _matchesFilter(s, f)).length;
      final displayCount = isPendingChip && pendingAdmissionsCount > count
          ? pendingAdmissionsCount
          : count;
      final label = '$f ($displayCount)';
      final isSelected = _selectedFilter == f;
      final chipColor = _getFilterChipColor(f, theme);

      return Padding(
        padding: EdgeInsets.only(right: isWide ? 0 : 8.0),
        child: ChoiceChip(
              materialTapTargetSize: MaterialTapTargetSize.padded,
              label: Text(label),
              avatar: showBadge
                  ? Icon(
                      Icons.mark_email_unread_rounded,
                      size: 16,
                      color: isSelected ? Colors.white : chipColor,
                    )
                  : (f == 'All'
                      ? null
                      : Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.white : chipColor,
                            shape: BoxShape.circle,
                          ),
                        )),
              selected: isSelected,
              checkmarkColor: Colors.white,
              labelStyle: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                fontSize: 12.5,
                color: isSelected
                    ? Colors.white
                    : (f == 'All'
                        ? (isDark ? const Color(0xFFE2E8F0) : const Color(0xFF1E293B))
                        : (isDark ? chipColor.withValues(alpha: 0.95) : chipColor)),
              ),
              selectedColor: chipColor,
              backgroundColor: f == 'All'
                  ? (isDark ? theme.colorScheme.surfaceContainer : Colors.white)
                  : chipColor.withValues(alpha: isDark ? 0.16 : 0.08),
              side: BorderSide(
                color: isSelected
                    ? chipColor
                    : (f == 'All'
                        ? (isDark ? Colors.white12 : const Color(0xFFCBD5E1))
                        : chipColor.withValues(alpha: isDark ? 0.45 : 0.35)),
                width: isSelected ? 1.5 : 1.0,
              ),
              onSelected: (s) {
                if (s) _setFilter(f);
              },
            ),
          );
    }).toList();

    if (isWide) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
        child: Wrap(
          spacing: 8.0,
          runSpacing: 6.0,
          children: chips,
        ),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      child: Row(children: chips),
    );
  }

  Widget _buildPendingAdmissionsBanner(
    BuildContext context,
    ThemeData theme,
    int count,
  ) {
    final isDark = theme.brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 2, 16, 8),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0C243B) : const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF0284C7).withValues(alpha: isDark ? 0.4 : 0.25),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _setFilter('Pending'),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Color(0xFF0284C7),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.how_to_reg, color: Colors.white, size: 15),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$count New Student Admission${count > 1 ? "s" : ""} Pending',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: Color(0xFF0369A1),
                        ),
                      ),
                      Text(
                        'Tap to review in Pending list or assign desk',
                        style: TextStyle(
                          fontSize: 11,
                          color: isDark ? const Color(0xFF93C5FD) : const Color(0xFF0284C7),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 13,
                  color: isDark ? const Color(0xFF93C5FD) : const Color(0xFF0284C7),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPendingAdmissionCard(
    BuildContext context,
    ThemeData theme,
    StudentRequestItem req,
  ) {
    final isDark = theme.brightness == Brightness.dark;
    final primaryColor = theme.colorScheme.primary;
    final rawSeat = req.targetSeatLabel ?? req.currentSeatLabel;
    final seatLabel = (rawSeat != null && rawSeat.isNotEmpty)
        ? SeatHelper.formatDeskLabel(rawLabel: rawSeat)
        : 'Auto Seat';

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: primaryColor.withValues(alpha: isDark ? 0.4 : 0.25),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => RequestDetailScreen(requestId: req.id),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: primaryColor.withValues(alpha: 0.15),
                      child: Text(
                        req.studentName.isNotEmpty ? req.studentName[0].toUpperCase() : '?',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: primaryColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  req.studentName,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: primaryColor.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  'NEW ADMISSION',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: primaryColor,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          if (req.studentPhone != null && req.studentPhone!.isNotEmpty)
                            Row(
                              children: [
                                const Icon(Icons.phone_outlined, size: 13, color: Color(0xFF0284C7)),
                                const SizedBox(width: 4),
                                InkWell(
                                  onTap: () async {
                                    final clean = req.studentPhone!.replaceAll(RegExp(r'\D'), '');
                                    final uri = Uri.parse('tel:$clean');
                                    if (await canLaunchUrl(uri)) {
                                      await launchUrl(uri);
                                    }
                                  },
                                  borderRadius: BorderRadius.circular(4),
                                  child: Text(
                                    req.studentPhone!,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: Color(0xFF0284C7),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                if (req.createdAt != null)
                                  Text(
                                    DateFormat('MMM d • h:mm a').format(req.createdAt!),
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: theme.colorScheme.onSurfaceVariant,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Divider(height: 1),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: isDark ? theme.colorScheme.surfaceContainerHighest : const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: isDark ? Colors.white12 : const Color(0xFFCBD5E1), width: 0.8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.chair_outlined, size: 14, color: Color(0xFF0284C7)),
                          const SizedBox(width: 4),
                          Text(
                            seatLabel,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (req.requestedPlanName != null && req.requestedPlanName!.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: isDark ? theme.colorScheme.surfaceContainerHighest : const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: isDark ? Colors.white12 : const Color(0xFFCBD5E1), width: 0.8),
                        ),
                        child: Text(
                          req.requestedPlanName!,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ),
                    if (req.amount != null && req.amount! > 0) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF10B981).withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '₹${req.amount!.toInt()}',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF059669),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    if (req.studentPhone != null && req.studentPhone!.isNotEmpty) ...[
                      // 1. Direct Phone Call Button
                      IconButton.filledTonal(
                        onPressed: () async {
                          final clean = req.studentPhone!.replaceAll(RegExp(r'\D'), '');
                          final uri = Uri.parse('tel:$clean');
                          if (await canLaunchUrl(uri)) {
                            await launchUrl(uri);
                          }
                        },
                        icon: const Icon(Icons.phone_outlined, size: 16),
                        tooltip: 'Call Applicant',
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFF0284C7).withValues(alpha: 0.12),
                          foregroundColor: const Color(0xFF0284C7),
                          minimumSize: const Size(36, 36),
                          padding: EdgeInsets.zero,
                        ),
                      ),
                      const SizedBox(width: 8),
                      // 2. WhatsApp Message Button
                      IconButton.filledTonal(
                        onPressed: () {
                          ExternalLinkHelper.openWhatsApp(
                            context,
                            phone: req.studentPhone!,
                          );
                        },
                        icon: const Icon(Icons.chat_bubble_outline, size: 16),
                        tooltip: 'WhatsApp Applicant',
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFF25D366).withValues(alpha: 0.15),
                          foregroundColor: const Color(0xFF128C7E),
                          minimumSize: const Size(36, 36),
                          padding: EdgeInsets.zero,
                        ),
                      ),
                    ],
                    const Spacer(),
                    FilledButton.icon(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => RequestDetailScreen(requestId: req.id),
                          ),
                        );
                      },
                      icon: const Icon(Icons.check_circle_outline, size: 16),
                      label: const Text('Review & Approve'),
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF0284C7),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        textStyle: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPendingAdmissionsList(
    BuildContext context,
    ThemeData theme,
    List<StudentRequestItem> pendingAdmissions,
    List<StudentModel> enrolledPending,
  ) {
    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(requestsStreamProvider);
        await ref.read(studentPageProvider.notifier).loadFirst();
      },
      child: ListView(
        controller: _scrollController,
        padding: const EdgeInsets.only(top: 8, bottom: 96),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0284C7).withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.how_to_reg_rounded, size: 16, color: Color(0xFF0284C7)),
                ),
                const SizedBox(width: 8),
                Text(
                  'Online Admission Requests (${pendingAdmissions.length})',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () => context.push(Routes.adminRequests),
                  icon: const Icon(Icons.open_in_new, size: 14),
                  label: const Text('Requests Hub', style: TextStyle(fontSize: 12)),
                ),
              ],
            ),
          ),
          ...pendingAdmissions.map((req) => _buildPendingAdmissionCard(context, theme, req)),
          if (enrolledPending.isNotEmpty) ...[
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                'Enrolled Students (${enrolledPending.length})',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
              ),
            ),
            ...enrolledPending.map((student) => _buildStudentCardContent(student, false, theme)),
          ],
        ],
      ),
    );
  }

  String _getSortLabel(StudentSortOrder order) {
    switch (order) {
      case StudentSortOrder.recent:
        return 'Recent Admissions';
      case StudentSortOrder.seatNumber:
        return 'Desk # (Low → High)';
      case StudentSortOrder.nameAsc:
        return 'Name (A → Z)';
      case StudentSortOrder.expirySoon:
        return 'Expiring Soonest';
      case StudentSortOrder.highestDue:
        return 'Highest Dues';
    }
  }

  IconData _getSortIcon(StudentSortOrder order) {
    switch (order) {
      case StudentSortOrder.recent:
        return Icons.history_rounded;
      case StudentSortOrder.seatNumber:
        return Icons.chair_rounded;
      case StudentSortOrder.nameAsc:
        return Icons.sort_by_alpha_rounded;
      case StudentSortOrder.expirySoon:
        return Icons.event_busy_rounded;
      case StudentSortOrder.highestDue:
        return Icons.money_off_rounded;
    }
  }

  String _getSortMenuTitle(StudentSortOrder order) {
    switch (order) {
      case StudentSortOrder.recent:
        return 'Recent Admissions First';
      case StudentSortOrder.seatNumber:
        return 'Desk Number (Low → High)';
      case StudentSortOrder.nameAsc:
        return 'Name (A → Z)';
      case StudentSortOrder.expirySoon:
        return 'Expiring Soonest First';
      case StudentSortOrder.highestDue:
        return 'Highest Dues / Defaulters';
    }
  }

  void _showSortBottomSheet(BuildContext context, ThemeData theme) {
    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16, 20, 16, 20 + MediaQuery.of(ctx).padding.bottom),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                child: Text(
                  'Sort Students List',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 8),
              ...StudentSortOrder.values.map((order) {
                final isSelected = _selectedSortOrder == order;
                return ListTile(
                  leading: Icon(
                    _getSortIcon(order),
                    color: isSelected ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant,
                  ),
                  title: Text(
                    _getSortMenuTitle(order),
                    style: TextStyle(
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected ? theme.colorScheme.primary : null,
                    ),
                  ),
                  trailing: isSelected ? Icon(Icons.check_rounded, color: theme.colorScheme.primary) : null,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  selected: isSelected,
                  selectedTileColor: theme.colorScheme.primary.withValues(alpha: 0.08),
                  onTap: () {
                    Navigator.pop(ctx);
                    _setSortOrder(order);
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopRosterCard({
    required StudentModel student,
    required bool isFocused,
    required bool isMultiSelected,
    required ThemeData theme,
  }) {
    final effStatus = student.effectiveStatusWithGrace(_graceDaysFor(student));
    final statusColor = _getStatusColor(effStatus);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      key: ValueKey('desktop_card_${student.id}'),
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 3.5),
      decoration: BoxDecoration(
        color: isFocused
            ? theme.colorScheme.primaryContainer.withValues(alpha: isDark ? 0.35 : 0.45)
            : (isMultiSelected
                ? theme.colorScheme.secondaryContainer.withValues(alpha: 0.3)
                : theme.cardColor),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isFocused
              ? theme.colorScheme.primary
              : (isMultiSelected
                  ? theme.colorScheme.secondary
                  : (isDark ? Colors.white.withValues(alpha: 0.08) : const Color(0xFFE2E8F0))),
          width: isFocused ? 1.8 : 1.0,
        ),
        boxShadow: isFocused
            ? [
                BoxShadow(
                  color: theme.colorScheme.primary.withValues(alpha: isDark ? 0.25 : 0.12),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(11),
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: 4,
              child: ColoredBox(color: statusColor),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 8, 10, 8),
              child: Row(
                    children: [
                      Stack(
                        children: [
                          CircleAvatar(
                            key: ValueKey('desktop_avatar_${student.id}_${student.photoUrl.hashCode}'),
                            radius: 18,
                            backgroundColor: theme.colorScheme.surfaceContainerHighest,
                            backgroundImage: ImageService.getAvatarProvider(student.photoUrl),
                            child: ImageService.getAvatarProvider(student.photoUrl) == null
                                ? Text(
                                    student.name.isNotEmpty ? student.name[0].toUpperCase() : '?',
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                  )
                                : null,
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              width: 9,
                              height: 9,
                              decoration: BoxDecoration(
                                color: statusColor,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: theme.cardColor,
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              student.name,
                              style: TextStyle(
                                fontWeight: isFocused ? FontWeight.w800 : FontWeight.w700,
                                fontSize: 13,
                                color: isFocused ? theme.colorScheme.primary : null,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                if (_resolveStudentSeatId(student) != null && _resolveStudentSeatId(student)!.isNotEmpty) ...[
                                  Container(
                                     padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                                     decoration: BoxDecoration(
                                       color: isDark ? theme.colorScheme.surfaceContainerHighest : const Color(0xFFF1F5F9),
                                       borderRadius: BorderRadius.circular(4),
                                       border: Border.all(color: isDark ? Colors.white12 : const Color(0xFFCBD5E1), width: 0.8),
                                     ),
                                     child: Text(
                                       _formatDeskWithSection(student),
                                       style: TextStyle(
                                         fontSize: 9.5,
                                         fontWeight: FontWeight.bold,
                                         color: theme.colorScheme.onSurface,
                                       ),
                                     ),
                                   ),
                                  const SizedBox(width: 5),
                                ],
                                Flexible(
                                  child: Text(
                                    student.phone,
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            ?_buildStatusContextPill(student, effStatus, compact: true, onHighlightedCard: isFocused),
                          ],
                        ),
                      ),
                      const SizedBox(width: 6),
                      if (_isSelectionMode)
                        Icon(
                          isMultiSelected ? Icons.check_circle_rounded : Icons.circle_outlined,
                          color: isMultiSelected ? theme.colorScheme.primary : theme.colorScheme.outline,
                          size: 20,
                        )
                      else ...[
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            if (effStatus != MembershipStatus.grace &&
                                student.isAtChurnRiskWith(_graceDaysFor(student))) ...[
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                decoration: BoxDecoration(
                                  color: Colors.amber.shade100,
                                  border: Border.all(color: Colors.amber.shade600.withValues(alpha: 0.6)),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  student.churnRiskReasonWithGrace(_graceDaysFor(student)) ?? student.churnRiskReason ?? 'Renewal Needed',
                                  style: TextStyle(
                                    color: Colors.amber.shade900,
                                    fontSize: 8.5,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(height: 2),
                            ],
                            if ((student.pendingDueBalance ?? 0) > 0) ...[
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                                decoration: BoxDecoration(
                                  color: Colors.red.shade50,
                                  border: Border.all(color: Colors.red.shade300),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  'Due ₹${student.pendingDueBalance!.toStringAsFixed(0)}',
                                  style: TextStyle(
                                    color: Colors.red.shade800,
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 2),
                            ],
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: isFocused
                                    ? Colors.white.withValues(alpha: 0.92)
                                    : statusColor.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                effStatus.name.toUpperCase(),
                                style: TextStyle(
                                  color: statusColor,
                                  fontSize: 8.5,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (isFocused) ...[
                          const SizedBox(width: 4),
                          Icon(Icons.chevron_right_rounded, size: 16, color: theme.colorScheme.primary),
                        ],
                      ],
                    ],
                  ),
                ),
            ],
          ),
      ),
    );
  }

  Widget _buildDesktopEmptyWorkbench(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.space_dashboard_rounded, size: 56, color: theme.colorScheme.primary),
          ),
          const SizedBox(height: 20),
          Text(
            'Reception Student Workbench',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: 360,
            child: Text(
              'Select any scholar on the left roster to view their live dossier, collect dues, allocate desks, or issue digital passes.',
              textAlign: TextAlign.center,
              style: TextStyle(color: theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.7), fontSize: 13.5, height: 1.4),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () => _navigateToAddStudent(context),
            icon: const Icon(Icons.person_add_rounded, size: 18),
            label: const Text('Add New Student'),
          ),
        ],
      ),
    );
  }
}

/// Quick add student form — inline for now
class _AddStudentQuickForm extends ConsumerStatefulWidget {
  final String libraryId;
  const _AddStudentQuickForm({required this.libraryId});

  @override
  ConsumerState<_AddStudentQuickForm> createState() => _AddStudentQuickFormState();
}

class _AddStudentQuickFormState extends ConsumerState<_AddStudentQuickForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  String _gender = 'male';
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _saveStudent() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      final repo = ref.read(studentRepositoryProvider);
      await repo.addStudent(
        libraryId: widget.libraryId,
        name: _nameController.text.trim(),
        phone: _phoneController.text.trim(),
        email: _emailController.text.trim(),
        address: _addressController.text.trim(),
        gender: _gender,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Student added successfully!')),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'student');
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Student')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Full Name *',
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'Name is required' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _phoneController,
                      decoration: const InputDecoration(
                        labelText: 'Phone Number *',
                        prefixIcon: Icon(Icons.phone),
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.phone,
                      validator: (v) => (v == null || v.trim().length < 10) ? 'Valid phone required' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _emailController,
                      decoration: const InputDecoration(
                        labelText: 'Email (Optional)',
                        prefixIcon: Icon(Icons.email),
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _addressController,
                      decoration: const InputDecoration(
                        labelText: 'Address (Optional)',
                        prefixIcon: Icon(Icons.location_on),
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 2,
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: _gender,
                      decoration: const InputDecoration(
                        labelText: 'Gender',
                        prefixIcon: Icon(Icons.people),
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(value: 'male', child: Text('Male')),
                        DropdownMenuItem(value: 'female', child: Text('Female')),
                        DropdownMenuItem(value: 'other', child: Text('Other')),
                      ],
                      onChanged: (v) => setState(() => _gender = v ?? 'male'),
                    ),
                    const SizedBox(height: 32),
                    FilledButton.icon(
                      onPressed: _saveStudent,
                      icon: const Icon(Icons.save),
                      label: const Text('Save Student'),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

/// Smart edge-docked "Add Student" shortcut:
/// Shows expanded on initial visit, then shrinks and docks flush to the right
/// edge so student cards remain unobstructed. Tap once to expand, tap again to add.
class _SmartEdgeAddButton extends StatefulWidget {
  final VoidCallback onAddPressed;
  final ValueNotifier<int> collapseTrigger;

  const _SmartEdgeAddButton({
    required this.onAddPressed,
    required this.collapseTrigger,
  });

  @override
  State<_SmartEdgeAddButton> createState() => _SmartEdgeAddButtonState();
}

class _SmartEdgeAddButtonState extends State<_SmartEdgeAddButton> {
  static bool _hasShownIntroThisSession = false;
  late bool _isExpanded;
  Timer? _autoCollapseTimer;

  @override
  void initState() {
    super.initState();
    widget.collapseTrigger.addListener(_onExternalCollapse);
    if (!_hasShownIntroThisSession) {
      _hasShownIntroThisSession = true;
      _isExpanded = true;
      _scheduleAutoCollapse(const Duration(milliseconds: 2200));
    } else {
      _isExpanded = false;
    }
  }

  void _onExternalCollapse() {
    if (_isExpanded && mounted) {
      _autoCollapseTimer?.cancel();
      setState(() => _isExpanded = false);
    }
  }

  void _scheduleAutoCollapse(Duration delay) {
    _autoCollapseTimer?.cancel();
    _autoCollapseTimer = Timer(delay, () {
      if (mounted && _isExpanded) {
        setState(() => _isExpanded = false);
      }
    });
  }

  void _handleTap() {
    HapticFeedback.selectionClick();
    if (!_isExpanded) {
      setState(() => _isExpanded = true);
      _scheduleAutoCollapse(const Duration(seconds: 4));
    } else {
      _autoCollapseTimer?.cancel();
      widget.onAddPressed();
    }
  }

  @override
  void dispose() {
    widget.collapseTrigger.removeListener(_onExternalCollapse);
    _autoCollapseTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor = theme.colorScheme.primaryContainer;
    final fgColor = theme.colorScheme.onPrimaryContainer;

    return Tooltip(
      message: _isExpanded ? 'Add Student' : 'Tap to expand Add Student shortcut',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _handleTap,
          borderRadius: _isExpanded
              ? BorderRadius.circular(18)
              : const BorderRadius.horizontal(left: Radius.circular(22)),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
            margin: EdgeInsets.only(right: _isExpanded ? 16 : 0),
            padding: _isExpanded
                ? const EdgeInsets.symmetric(horizontal: 16, vertical: 13)
                : const EdgeInsets.fromLTRB(8, 11, 7, 11),
            decoration: BoxDecoration(
              color: _isExpanded ? bgColor : bgColor.withValues(alpha: 0.92),
              borderRadius: _isExpanded
                  ? BorderRadius.circular(18)
                  : const BorderRadius.horizontal(left: Radius.circular(22)),
              border: Border.all(
                color: theme.colorScheme.primary.withValues(alpha: _isExpanded ? 0.25 : 0.35),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.18),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: AnimatedSize(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOutCubic,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!_isExpanded)
                    Icon(Icons.chevron_left_rounded, size: 15, color: fgColor.withValues(alpha: 0.85)),
                  Icon(Icons.person_add_rounded, size: _isExpanded ? 20 : 19, color: fgColor),
                  if (_isExpanded) ...[
                    const SizedBox(width: 8),
                    Text(
                      'Add Student',
                      style: TextStyle(
                        color: fgColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 13.5,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

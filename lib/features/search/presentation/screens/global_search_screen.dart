import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/core/utils/external_link_helper.dart';
import 'package:study_library/core/constants/app_constants.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:study_library/core/widgets/empty_state_widget.dart';
import 'package:study_library/features/plans/presentation/providers/plan_providers.dart';
import 'package:study_library/features/search/data/repositories/search_repository.dart';
import 'package:study_library/features/search/presentation/providers/search_provider.dart';
import 'package:study_library/features/seats/presentation/providers/seat_providers.dart';
import 'package:study_library/features/seats/presentation/widgets/seat_detail_sheet.dart';
import 'package:study_library/features/students/presentation/providers/student_providers.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:study_library/models/seat_model.dart';
import 'package:study_library/models/student_model.dart';

class GlobalSearchScreen extends ConsumerStatefulWidget {
  final bool isDialog;
  const GlobalSearchScreen({super.key, this.isDialog = false});

  @override
  ConsumerState<GlobalSearchScreen> createState() => _GlobalSearchScreenState();
}

class _GlobalSearchScreenState extends ConsumerState<GlobalSearchScreen> {
  static const _recentSearchesKey = 'recent_admin_searches';

  final _searchController = TextEditingController();
  final _focusNode = FocusNode();
  Timer? _debounceTimer;
  String _query = '';
  SearchResultType? _selectedCategory;
  List<SearchResultItem> _remoteResults = [];
  List<String> _recentSearches = [];
  bool _isSearching = false;

  static const _smartKeywords = <String>[
    'vacant',
    'reserved',
    'due',
    'expired',
    'grace',
    'pending',
    'upi',
  ];

  static const _quickActions = <({
    String label,
    String sub,
    IconData icon,
    Color color,
    String route,
  })>[
    (
      label: 'Add Student',
      sub: 'Enroll new student & assign desk',
      icon: Icons.person_add_alt_1_rounded,
      color: Color(0xFF2563EB),
      route: Routes.adminStudentAdd,
    ),
    (
      label: 'Seat Map & Desks',
      sub: 'Live hall layout, holds & section desks',
      icon: Icons.event_seat_rounded,
      color: Color(0xFF16A34A),
      route: Routes.adminSeats,
    ),
    (
      label: 'Pending Requests',
      sub: 'Admissions, renewals & seat changes',
      icon: Icons.inbox_rounded,
      color: Color(0xFF0284C7),
      route: Routes.adminRequests,
    ),
    (
      label: 'Receipts & Invoices',
      sub: 'View, download & share fee receipts',
      icon: Icons.receipt_rounded,
      color: Color(0xFF059669),
      route: Routes.adminReceipts,
    ),
    (
      label: 'Revenue & Analytics',
      sub: 'Track collections, net profit & trends',
      icon: Icons.bar_chart_rounded,
      color: Color(0xFF10B981),
      route: Routes.adminRevenue,
    ),
    (
      label: 'Expenses Ledger',
      sub: 'Record & review facility expenses',
      icon: Icons.receipt_long_rounded,
      color: Color(0xFFEA580C),
      route: Routes.adminExpenses,
    ),
    (
      label: 'Scan Student QR Pass',
      sub: 'Verify digital pass & desk at counter',
      icon: Icons.qr_code_scanner_rounded,
      color: Color(0xFF0D9488),
      route: Routes.adminQrScanner,
    ),
    (
      label: 'Entrance QR Poster',
      sub: 'Share or print live seat map poster',
      icon: Icons.qr_code_2_rounded,
      color: Color(0xFF4F46E5),
      route: Routes.adminQrShare,
    ),
    (
      label: 'Waiting List Queue',
      sub: 'Track students waiting for desks',
      icon: Icons.hourglass_top_rounded,
      color: Color(0xFF6366F1),
      route: Routes.adminWaitingQueue,
    ),
    (
      label: 'Membership Plans',
      sub: 'Edit plans, pricing & discounts',
      icon: Icons.card_membership_rounded,
      color: Color(0xFF059669),
      route: Routes.adminPlans,
    ),
    (
      label: 'Announcements & Notices',
      sub: 'Publish notice board alerts to students',
      icon: Icons.campaign_rounded,
      color: Color(0xFFD97706),
      route: Routes.adminAnnouncements,
    ),
    (
      label: 'Holidays & Closures',
      sub: 'Manage library closed dates',
      icon: Icons.calendar_month_rounded,
      color: Color(0xFFDC2626),
      route: Routes.adminHolidays,
    ),
    (
      label: 'Student Feedback',
      sub: 'Review complaints & suggestions',
      icon: Icons.feedback_rounded,
      color: Color(0xFF7C3AED),
      route: Routes.adminFeedback,
    ),
    (
      label: 'Audit Trail & Activity Log',
      sub: 'Track all staff & system actions',
      icon: Icons.history_rounded,
      color: Color(0xFFD97706),
      route: Routes.adminAuditLog,
    ),
    (
      label: 'Backup & Restore',
      sub: 'Export JSON or restore snapshots',
      icon: Icons.cloud_sync_rounded,
      color: Color(0xFF2563EB),
      route: Routes.adminBackup,
    ),
    (
      label: 'Data Export & Reports',
      sub: 'Download Excel / CSV reports',
      icon: Icons.file_download_outlined,
      color: Color(0xFF059669),
      route: Routes.adminDataExport,
    ),
    (
      label: 'Settings',
      sub: 'Library, security, ID card & receipt setup',
      icon: Icons.settings_rounded,
      color: Color(0xFF475569),
      route: Routes.adminSettings,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadRecentSearches();
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _loadRecentSearches() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getStringList(_recentSearchesKey) ?? const [];
      if (mounted) setState(() => _recentSearches = saved);
    } catch (_) {}
  }

  Future<void> _saveRecentSearch(String q) async {
    final clean = q.trim();
    if (clean.isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final updated = [
        clean,
        ..._recentSearches.where((e) => e.toLowerCase() != clean.toLowerCase()),
      ].take(6).toList();
      await prefs.setStringList(_recentSearchesKey, updated);
      if (mounted) setState(() => _recentSearches = updated);
    } catch (_) {}
  }

  void _applyQuery(String query) {
    _searchController.text = query;
    _searchController.selection = TextSelection.fromPosition(TextPosition(offset: query.length));
    _onQueryChanged(query);
  }

  void _onQueryChanged(String query) {
    setState(() => _query = query);
    _debounceTimer?.cancel();
    final clean = query.trim();
    final hasDigit = RegExp(r'\d').hasMatch(clean);
    if (clean.isEmpty || (clean.length < 2 && !hasDigit)) {
      setState(() {
        _remoteResults = [];
        _isSearching = false;
      });
      return;
    }
    _debounceTimer = Timer(const Duration(milliseconds: 260), () {
      _executeRemoteSearch(clean);
    });
  }

  Future<void> _executeRemoteSearch(String cleanQuery) async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || libraryId.isEmpty) return;

    setState(() => _isSearching = true);
    try {
      final results = await ref.read(searchRepositoryProvider).searchAll(
            libraryId,
            cleanQuery,
            includeRemoteStudentsAndPlans: false,
          );
      if (mounted && _query.trim() == cleanQuery) {
        setState(() {
          _remoteResults = results;
          _isSearching = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isSearching = false);
    }
  }

  List<SearchResultItem> _buildInstantLocalResults(String rawQuery) {
    final q = rawQuery.trim().toLowerCase();
    final hasDigit = RegExp(r'\d').hasMatch(q);
    if (q.isEmpty || (q.length < 2 && !hasDigit)) return const [];

    final students = ref.watch(studentsStreamProvider).value ?? const <StudentModel>[];
    final seats = ref.watch(allSeatsProvider);
    final sections = ref.watch(sectionsProvider).value ?? const [];
    final plans = ref.watch(plansStreamProvider).value ?? const [];
    final sectionNameMap = {for (final sec in sections) sec.id: sec.name};
    final studentById = {for (final s in students) s.id: s};

    final items = <SearchResultItem>[];

    // 1. Live Students (no 100-doc cap)
    for (final s in students) {
      final status = s.membershipStatus.name.toLowerCase();
      final due = s.pendingDueBalance ?? 0.0;
      final keywordMatch = ((q == 'due' || q == 'dues' || q == 'unpaid') && due > 0) ||
          (q == 'expired' && (status == 'expired' || s.isExpired)) ||
          (q == 'grace' && status == 'grace') ||
          (q == 'blocked' && status == 'blocked') ||
          (q == 'active' && status == 'active');

      if (s.name.toLowerCase().contains(q) ||
          s.phone.toLowerCase().contains(q) ||
          s.email.toLowerCase().contains(q) ||
          (s.membershipNumber ?? '').toLowerCase().contains(q) ||
          SearchRepository.matchesDeskQuery(s.seatId, null, q) ||
          keywordMatch) {
        final seatFormatted = (s.seatId != null && s.seatId!.isNotEmpty)
            ? SeatHelper.formatDeskLabel(seatId: s.seatId)
            : 'No Desk';
        items.add(SearchResultItem(
          type: SearchResultType.student,
          id: s.id,
          title: s.name,
          subtitle: '${s.phone} • $seatFormatted${due > 0 ? ' • Due ${AppConstants.currencySymbol}${due.toStringAsFixed(0)}' : ''}',
          icon: Icons.person_rounded,
          color: const Color(0xFF2563EB),
          route: '/admin/students/${s.id}',
          extra: s,
          phone: s.phone,
        ));
      }
    }

    // 2. Live Desks / Seats (Vacant, Occupied, Reserved, Maintenance)
    for (final seat in seats) {
      final secName = sectionNameMap[seat.sectionId] ?? '';
      final eff = seat.effectiveStatus;
      final keywordMatch = ((q == 'vacant' || q == 'available' || q == 'free') && eff == SeatStatus.available) ||
          ((q == 'reserved' || q == 'hold') && eff == SeatStatus.reserved) ||
          (q == 'occupied' && eff == SeatStatus.occupied) ||
          ((q == 'maintenance' || q == 'service') && eff == SeatStatus.maintenance);

      if (SearchRepository.matchesDeskQuery(seat.id, seat.label, q) ||
          secName.toLowerCase().contains(q) ||
          (seat.studentName ?? '').toLowerCase().contains(q) ||
          (seat.reservedCandidateName ?? '').toLowerCase().contains(q) ||
          keywordMatch) {
        final deskLabel = SeatHelper.formatDeskLabel(seatId: seat.id, rawLabel: seat.label);
        final statusLabel = switch (eff) {
          SeatStatus.available => 'Vacant',
          SeatStatus.occupied => 'Occupied by ${seat.studentName ?? studentById[seat.studentId]?.name ?? 'Student'}',
          SeatStatus.reserved => 'Reserved${seat.reservedCandidateName != null ? ' for ${seat.reservedCandidateName}' : ''}',
          SeatStatus.maintenance => 'Maintenance',
        };
        final color = switch (eff) {
          SeatStatus.available => const Color(0xFF16A34A),
          SeatStatus.occupied => const Color(0xFFDC2626),
          SeatStatus.reserved => const Color(0xFFD97706),
          SeatStatus.maintenance => const Color(0xFF64748B),
        };
        items.add(SearchResultItem(
          type: SearchResultType.seat,
          id: seat.id,
          title: secName.isNotEmpty ? '$deskLabel ($secName)' : deskLabel,
          subtitle: statusLabel,
          icon: Icons.event_seat_rounded,
          color: color,
          extra: (seat: seat, student: studentById[seat.studentId]),
        ));
      }
    }

    // 3. Live Plans
    for (final p in plans) {
      if (p.name.toLowerCase().contains(q)) {
        items.add(SearchResultItem(
          type: SearchResultType.plan,
          id: p.id,
          title: p.name,
          subtitle: '${AppConstants.currencySymbol}${p.price.toStringAsFixed(0)} • ${p.duration} ${p.durationUnit.name}',
          icon: Icons.card_membership_rounded,
          color: const Color(0xFF059669),
          route: Routes.adminPlans,
        ));
      }
    }

    // 4. Quick Admin Actions
    for (final a in _quickActions) {
      if (a.label.toLowerCase().contains(q) || a.sub.toLowerCase().contains(q)) {
        items.add(SearchResultItem(
          type: SearchResultType.action,
          id: a.route,
          title: a.label,
          subtitle: a.sub,
          icon: a.icon,
          color: a.color,
          route: a.route,
        ));
      }
    }

    return items;
  }

  Future<void> _onTap(SearchResultItem result) async {
    if (_query.trim().isNotEmpty) {
      _saveRecentSearch(_query);
    }

    if (result.type == SearchResultType.seat && result.extra is ({SeatModel seat, StudentModel? student})) {
      final payload = result.extra as ({SeatModel seat, StudentModel? student});
      final targetCtx = widget.isDialog
          ? (rootNavigatorKey.currentContext ?? context)
          : context;
      if (widget.isDialog && mounted) Navigator.pop(context);
      if (!targetCtx.mounted) return;
      await showModalBottomSheet(
        useRootNavigator: true,
        context: targetCtx,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => SeatDetailSheet(
          seat: payload.seat,
          sectionId: payload.seat.sectionId,
          preloadedStudent: payload.student,
        ),
      );
      return;
    }

    if (widget.isDialog && mounted) {
      Navigator.pop(context);
    }

    if (result.route != null) {
      if (mounted) {
        context.push(result.route!, extra: result.extra is StudentModel ? result.extra : null);
      }
      return;
    }
  }

  Future<void> _callPhone(String phone) async {
    await ExternalLinkHelper.dialPhone(context, phone: phone);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final clean = _query.trim();
    final hasDigit = RegExp(r'\d').hasMatch(clean);
    final hasActiveQuery = clean.length >= 2 || (clean.isNotEmpty && hasDigit);

    final localItems = _buildInstantLocalResults(clean);
    final combined = <SearchResultItem>[...localItems, ..._remoteResults];
    final filtered = _selectedCategory == null
        ? combined
        : combined.where((r) => r.type == _selectedCategory).toList();

    final countByType = <SearchResultType, int>{};
    for (final item in combined) {
      countByType[item.type] = (countByType[item.type] ?? 0) + 1;
    }

    return PopScope(
      canPop: context.canPop(),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go(Routes.adminHome);
      },
      child: Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: !widget.isDialog,
        title: TextField(
          controller: _searchController,
          focusNode: _focusNode,
          decoration: InputDecoration(
            hintText: AppLocalizations.of(context)?.globalSearchHint ??
                'Search student, desk # (e.g. 3), phone, receipt, or action...',
            border: InputBorder.none,
          ),
          onChanged: _onQueryChanged,
        ),
        actions: [
          if (_searchController.text.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () {
                _searchController.clear();
                _onQueryChanged('');
              },
            ),
          if (widget.isDialog)
            IconButton(
              icon: const Icon(Icons.close_rounded),
              onPressed: () => Navigator.pop(context),
            ),
        ],
      ),
      body: Column(
        children: [
          if (hasActiveQuery && combined.isNotEmpty)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
              child: Row(
                children: [
                  FilterChip(
                    label: Text('All (${combined.length})'),
                    selected: _selectedCategory == null,
                    onSelected: (_) => setState(() => _selectedCategory = null),
                  ),
                  const SizedBox(width: 6),
                  for (final entry in <(SearchResultType, String)>[
                    (SearchResultType.student, 'Students'),
                    (SearchResultType.seat, 'Desks'),
                    (SearchResultType.plan, 'Plans'),
                    (SearchResultType.request, 'Requests'),
                    (SearchResultType.payment, 'Receipts'),
                    (SearchResultType.announcement, 'Notices'),
                    (SearchResultType.action, 'Actions'),
                  ])
                    if ((countByType[entry.$1] ?? 0) > 0) ...[
                      FilterChip(
                        label: Text('${entry.$2} (${countByType[entry.$1]})'),
                        selected: _selectedCategory == entry.$1,
                        onSelected: (_) => setState(() {
                          _selectedCategory = _selectedCategory == entry.$1 ? null : entry.$1;
                        }),
                      ),
                      const SizedBox(width: 6),
                    ],
                ],
              ),
            ),
          if (_isSearching) const LinearProgressIndicator(minHeight: 2),
          Expanded(
            child: !hasActiveQuery
                ? ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      if (_recentSearches.isNotEmpty) ...[
                        const Text(
                          'RECENT SEARCHES',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _recentSearches
                              .map((term) => ActionChip(
                                    avatar: const Icon(Icons.history_rounded, size: 16),
                                    label: Text(term),
                                    onPressed: () => _applyQuery(term),
                                  ))
                              .toList(),
                        ),
                        const SizedBox(height: 20),
                      ],
                      const Text(
                        'SMART KEYWORDS',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _smartKeywords
                            .map((kw) => ActionChip(
                                  avatar: const Icon(Icons.auto_awesome_rounded, size: 15),
                                  label: Text(kw),
                                  onPressed: () => _applyQuery(kw),
                                ))
                            .toList(),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'QUICK ACTIONS',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey),
                      ),
                      const SizedBox(height: 6),
                      ..._quickActions.map((a) => ListTile(
                            dense: true,
                            leading: CircleAvatar(
                              radius: 16,
                              backgroundColor: a.color.withValues(alpha: 0.12),
                              child: Icon(a.icon, color: a.color, size: 17),
                            ),
                            title: Text(a.label, style: const TextStyle(fontWeight: FontWeight.w600)),
                            subtitle: Text(a.sub, style: const TextStyle(fontSize: 11.5)),
                            trailing: const Icon(Icons.chevron_right_rounded, size: 18),
                            onTap: () {
                              if (widget.isDialog) Navigator.pop(context);
                              context.push(a.route);
                            },
                          )),
                    ],
                  )
                : filtered.isEmpty && !_isSearching
                    ? EmptyStateWidget(
                        icon: Icons.search_off_rounded,
                        title: 'No results found',
                        message:
                            'No records matched "$_query". Try a student name, phone, desk # (e.g. 3), receipt #, or keyword like vacant/due.',
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        itemCount: filtered.length,
                        separatorBuilder: (context, index) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final result = filtered[index];
                          return ListTile(
                            leading: CircleAvatar(
                              backgroundColor: result.color.withValues(alpha: 0.15),
                              child: Icon(result.icon, color: result.color, size: 20),
                            ),
                            title: Text(result.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                            subtitle: Text(result.subtitle, maxLines: 2, overflow: TextOverflow.ellipsis),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (result.phone != null && result.phone!.trim().isNotEmpty) ...[
                                  IconButton(
                                    icon: Icon(Icons.phone_outlined, size: 18, color: theme.colorScheme.primary),
                                    tooltip: 'Call ${result.phone}',
                                    onPressed: () => _callPhone(result.phone!),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.chat_bubble_outline_rounded, size: 17, color: Color(0xFF16A34A)),
                                    tooltip: 'WhatsApp ${result.phone}',
                                    onPressed: () => ExternalLinkHelper.openWhatsApp(
                                      context,
                                      phone: result.phone!,
                                    ),
                                  ),
                                ],
                                const Icon(Icons.chevron_right_rounded, size: 18),
                              ],
                            ),
                            onTap: () => _onTap(result),
                          );
                        },
                      ),
          ),
        ],
      ),
    ),
    );
  }
}

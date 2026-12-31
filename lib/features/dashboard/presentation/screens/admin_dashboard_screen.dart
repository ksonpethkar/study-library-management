import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/core/providers/saas_providers.dart';
import 'package:study_library/core/services/saas_license_service.dart';
import 'package:study_library/core/widgets/saas_quota_banner.dart';
import 'package:study_library/core/services/runtime_tenant_resolver.dart';
import 'package:study_library/core/utils/app_date_utils.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:study_library/services/whatsapp_service.dart';
import 'package:study_library/services/upi_intent_service.dart';
import 'package:study_library/features/dashboard/presentation/widgets/notification_center_sheet.dart';
import 'package:study_library/features/dashboard/presentation/widgets/new_client_welcome_checklist.dart';
import 'package:study_library/features/settings/presentation/widgets/owner_feedback_dialog.dart';
import 'package:study_library/features/dashboard/presentation/widgets/daily_counter_closing_sheet.dart';
import 'package:study_library/features/dashboard/presentation/widgets/quick_control_center_sheet.dart';
import 'package:study_library/services/app_notification_service.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/features/auth/services/auth_role_service.dart';
import 'package:study_library/services/badge_service.dart';
import 'package:study_library/services/seat_widget_service.dart';
import 'package:study_library/features/seats/presentation/providers/seat_providers.dart';
import 'package:study_library/features/students/presentation/providers/student_providers.dart';
import 'package:study_library/features/plans/presentation/providers/plan_providers.dart';
import 'package:study_library/features/dashboard/presentation/widgets/revenue_chart.dart';
import 'package:study_library/features/dashboard/presentation/widgets/app_update_banner.dart';
import 'package:study_library/features/dashboard/presentation/widgets/smart_action_queue_card.dart';
import 'package:study_library/core/widgets/update_reminder_dialog.dart';
import 'package:study_library/core/widgets/cozy_3d_icon_badge.dart';
import 'package:study_library/features/seats/presentation/widgets/share_qr_dialog.dart';
import 'package:study_library/services/whats_new_service.dart';
import 'package:study_library/services/membership_automation_service.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:study_library/core/sentinel/sentinel_models.dart';
import 'package:study_library/features/sentinel/presentation/providers/sentinel_providers.dart';
import 'package:study_library/services/image_service.dart';
import 'package:study_library/features/staff/presentation/providers/staff_providers.dart';
import 'package:study_library/services/backup_service.dart';
import 'package:study_library/core/widgets/pressable_scale.dart';
import 'package:study_library/core/widgets/pulsing_glow_container.dart';
import 'package:study_library/services/quick_actions_service.dart';
import 'package:study_library/services/remote_config_service.dart';
import 'package:study_library/services/dashboard_stats_service.dart';
import 'package:study_library/features/requests/presentation/providers/request_providers.dart';
import 'package:study_library/features/holidays/presentation/screens/holiday_calendar_screen.dart';
import 'package:study_library/features/waiting_list/data/repositories/waiting_list_repository.dart';
import 'package:study_library/features/settings/presentation/providers/settings_provider.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/features/expenses/presentation/providers/expense_providers.dart';
import 'package:study_library/features/maintenance/presentation/providers/maintenance_providers.dart';
import 'package:study_library/features/payments/presentation/widgets/smart_payment_picker_sheet.dart';
import 'package:intl/intl.dart';

class DashboardMetrics {
  final int newToday;
  final int expiredToday;
  final int renewalsDue;
  final int activeStudentsCount;
  final int graceStudentsCount;
  final int totalStudentsCount;
  final int defaultersCount;
  final int churnRiskCount;
  final double totalDueAmount;
  final List<StudentModel> recentStudents;

  const DashboardMetrics({
    this.newToday = 0,
    this.expiredToday = 0,
    this.renewalsDue = 0,
    this.activeStudentsCount = 0,
    this.graceStudentsCount = 0,
    this.totalStudentsCount = 0,
    this.defaultersCount = 0,
    this.churnRiskCount = 0,
    this.totalDueAmount = 0.0,
    this.recentStudents = const [],
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DashboardMetrics &&
          runtimeType == other.runtimeType &&
          newToday == other.newToday &&
          expiredToday == other.expiredToday &&
          renewalsDue == other.renewalsDue &&
          activeStudentsCount == other.activeStudentsCount &&
          graceStudentsCount == other.graceStudentsCount &&
          totalStudentsCount == other.totalStudentsCount &&
          defaultersCount == other.defaultersCount &&
          churnRiskCount == other.churnRiskCount &&
          totalDueAmount == other.totalDueAmount &&
          recentStudents.length == other.recentStudents.length;

  @override
  int get hashCode => Object.hash(
        newToday,
        expiredToday,
        renewalsDue,
        activeStudentsCount,
        graceStudentsCount,
        totalStudentsCount,
        defaultersCount,
        churnRiskCount,
        totalDueAmount,
        recentStudents.length,
      );
}

final dashboardMetricsProvider = Provider<DashboardMetrics>((ref) {
  final studentsAsync = ref.watch(studentsStreamProvider);
  final allStudents = studentsAsync.value ?? [];
  final graceSettings = ref.watch(gracePeriodSettingsStreamProvider).value;
  final graceDays = AppDateUtils.resolveGraceDays(graceSettings);
  final now = DateTime.now();
  final todayStart = DateTime(now.year, now.month, now.day);
  final todayEnd = todayStart.add(const Duration(days: 1));
  final next7Days = todayStart.add(const Duration(days: 7));

  int newToday = 0;
  int expiredToday = 0;
  int renewalsDue = 0;
  int activeCount = 0;
  int graceCount = 0;
  int defaultersCount = 0;
  int churnRiskCount = 0;
  double totalDue = 0.0;

  for (final s in allStudents) {
    final effStatus = s.effectiveStatusWithGrace(graceDays);
    if (s.isAtChurnRisk || effStatus == MembershipStatus.grace || effStatus == MembershipStatus.expired) {
      churnRiskCount++;
    }
    if (effStatus == MembershipStatus.active) {
      activeCount++;
    } else if (effStatus == MembershipStatus.grace) {
      graceCount++;
    }
    final c = s.createdAt;
    if (c != null && !c.isBefore(todayStart) && c.isBefore(todayEnd)) {
      newToday++;
    }
    if (effStatus == MembershipStatus.expired) {
      final e = s.planEndDate;
      if (e != null && !e.isBefore(todayStart) && e.isBefore(todayEnd)) {
        expiredToday++;
      }
    }
    if (effStatus == MembershipStatus.active || effStatus == MembershipStatus.grace) {
      final e = s.planEndDate;
      if (e != null && (effStatus == MembershipStatus.grace || (!e.isBefore(now) && !e.isAfter(next7Days)))) {
        renewalsDue++;
      }
    }
    final due = s.pendingDueBalance ?? 0;
    if (due > 0) {
      defaultersCount++;
      totalDue += due;
    }
  }

  return DashboardMetrics(
    newToday: newToday,
    expiredToday: expiredToday,
    renewalsDue: renewalsDue,
    activeStudentsCount: activeCount,
    graceStudentsCount: graceCount,
    totalStudentsCount: allStudents.length,
    defaultersCount: defaultersCount,
    churnRiskCount: churnRiskCount,
    totalDueAmount: totalDue,
    recentStudents: allStudents.take(5).toList(),
  );
});


class AdminDashboardScreen extends ConsumerStatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  ConsumerState<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends ConsumerState<AdminDashboardScreen> with WidgetsBindingObserver {
  int _newToday = 0;
  int _expiredToday = 0;
  int _renewalsDue = 0;
  int _pendingCount = 0;
  int _lastBadgeCount = -1;
  String _lastWidgetSyncSig = '';
  bool _didSilentSentinelScan = false;
  StreamSubscription<QuerySnapshot>? _pendingRequestsSub;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    _watchPendingRequests();
    _initQuickActions();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (mounted) {
        // Enrolled Student Precedence Check: If active session is an enrolled student, auto-heal & route to Student Portal
        final wasHealed = await AuthRoleService.healEnrolledStudentRole(ref, context: context, navigate: true);
        if (wasHealed || !mounted) return;

        if (_pendingRequestsSub == null) _watchPendingRequests();
        WhatsNewService.checkAndShow(context, isStudent: false);
        UpdateReminderDialog.checkAndShow(context, ref);
        _runAutomations();
        _loadTodayStats();
      }
    });
  }

  void _initQuickActions() {
    QuickActionsService.initializeForAdmin(context, (shortcutType) {
      if (!mounted) return;
      switch (shortcutType) {
        case 'add_student':
          context.push(Routes.adminStudentAdd);
          break;
        case 'record_payment':
          // Navigate to student list first (payment needs a student)
          context.go(Routes.adminStudents);
          break;
        case 'scan_qr':
          context.push(Routes.adminQrScanner);
          break;
        case 'announcements':
          context.push(Routes.adminAnnouncements);
          break;
      }
    });
  }

  void _watchPendingRequests() {
    if (_pendingRequestsSub != null) return;
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    if (libraryId.isEmpty) return;
    _pendingRequestsSub = FirebaseFirestore.instance
        .collection('libraries').doc(libraryId)
        .collection('requests')
        .where('status', whereIn: ['pending', 'desk_payment_pending', 'payment_pending'])
        .snapshots()
        .listen((snap) {
      if (mounted) {
        setState(() {
          _pendingCount = snap.docs.length;
        });
      }
      BadgeService.updateBadge(snap.docs.length);
    }, onError: (_) {});
  }

  Future<void> _loadTodayStats() async {
    // Skip redundant server count queries once live students stream is already loaded
    if (ref.read(studentsStreamProvider).hasValue) return;
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    if (libraryId.isEmpty) return;
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final todayEnd = todayStart.add(const Duration(days: 1));
    final next7Days = todayStart.add(const Duration(days: 7));

    try {
      // New today
      final newSnap = await FirebaseFirestore.instance
          .collection('libraries').doc(libraryId).collection('students')
          .where('createdAt', isGreaterThanOrEqualTo: Timestamp.fromDate(todayStart))
          .where('createdAt', isLessThan: Timestamp.fromDate(todayEnd))
          .count().get();

      // Expired today
      final expiredSnap = await FirebaseFirestore.instance
          .collection('libraries').doc(libraryId).collection('students')
          .where('membershipStatus', isEqualTo: 'expired')
          .where('planEndDate', isGreaterThanOrEqualTo: Timestamp.fromDate(todayStart))
          .where('planEndDate', isLessThan: Timestamp.fromDate(todayEnd))
          .count().get();

      // Renewals due (active students expiring in next 7 days)
      final renewalSnap = await FirebaseFirestore.instance
          .collection('libraries').doc(libraryId).collection('students')
          .where('membershipStatus', isEqualTo: 'active')
          .where('planEndDate', isGreaterThanOrEqualTo: Timestamp.fromDate(now))
          .where('planEndDate', isLessThanOrEqualTo: Timestamp.fromDate(next7Days))
          .count().get();

      if (mounted) {
        setState(() {
          _newToday = newSnap.count ?? 0;
          _expiredToday = expiredSnap.count ?? 0;
          _renewalsDue = renewalSnap.count ?? 0;
        });
      }
      // Keep single summary doc updated in background (Spark-tier DashboardStatsService)
      DashboardStatsService().syncCounts(libraryId).ignore();
    } catch (_) {}
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pendingRequestsSub?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _runAutomations();
      _loadTodayStats();
    }
  }

  Future<void> _runAutomations() async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || libraryId.isEmpty) return;

    final result =
        await MembershipAutomationService.runDailyMaintenance(libraryId);
    if (!mounted) return;

    // Silent rolling 7-day snapshot backup
    ref.read(backupServiceProvider).checkAndRunRollingBackup(libraryId);

    if (mounted && result.hasChanges) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Auto-Maintenance: ${result.expiredCount} expired plans, ${result.releasedSeatsCount} seats released.',
          ),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 4),
        ),
      );
      if (mounted) {
        ref.invalidate(studentsStreamProvider);
      }
    }
  }

  String _localizedGreeting(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hour = DateTime.now().hour;
    if (hour < 12) return l10n?.goodMorning ?? 'Good morning';
    if (hour < 17) return l10n?.goodAfternoon ?? 'Good afternoon';
    return l10n?.goodEvening ?? 'Good evening';
  }

  void _showRecordPaymentPicker(BuildContext context) {
    SmartPaymentPickerSheet.show(context, ref);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<String?>(currentLibraryIdProvider, (prev, next) {
      if (next != null && next.isNotEmpty && next != prev) {
        _pendingRequestsSub?.cancel();
        _pendingRequestsSub = null;
        _watchPendingRequests();
        _loadTodayStats();
      }
    });
    final theme = Theme.of(context);
    final user = FirebaseAuth.instance.currentUser;
    final displayName = user?.displayName?.split(' ').first ?? 'Admin';
    final library = ref.watch(currentLibraryProvider);
    final occupancy = ref.watch(occupancyProvider);
    final studentsAsync = ref.watch(studentsStreamProvider);

    final libraryName = library.when(
      data: (lib) => lib?.name.isNotEmpty == true ? lib!.name : 'Study Library',
      loading: () => 'Study Library',
      error: (_, _) => 'Study Library',
    );

    final occData = occupancy.value;
    if (occData != null) {
      final occTotal = occData['total'] ?? 0;
      final occUsed = occData['occupied'] ?? 0;
      final sig = '$libraryName|$occUsed|$occTotal';
      if (sig != _lastWidgetSyncSig && occTotal > 0) {
        _lastWidgetSyncSig = sig;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          SeatWidgetService.updateSeatCounts(
            occupied: occUsed,
            total: occTotal,
            libraryName: libraryName,
          );
        });
      }
    }

    final libId = ref.watch(currentLibraryIdProvider);

    final canViewRevenue = ref.watch(canViewRevenueProvider);

    final metrics = ref.watch(dashboardMetricsProvider);
    final hasLiveStudents = studentsAsync.hasValue;
    final effectiveNewToday = hasLiveStudents ? metrics.newToday : _newToday;
    final effectiveExpiredToday = hasLiveStudents ? metrics.expiredToday : _expiredToday;
    final effectiveRenewalsDue = hasLiveStudents ? metrics.renewalsDue : _renewalsDue;

    return Scaffold(
      body: Column(
        children: [
          // App notice banner from Remote Config
          if (RemoteConfigService.appNoticeBanner.isNotEmpty)
            SafeArea(
              bottom: false,
              child: Container(
                width: double.infinity,
                color: Theme.of(context).brightness == Brightness.dark
                    ? const Color(0xFFD97706).withValues(alpha: 0.22)
                    : Colors.amber.shade100,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 16,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? const Color(0xFFFCD34D)
                          : Colors.orange,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        RemoteConfigService.appNoticeBanner,
                        style: TextStyle(
                          fontSize: 13,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? const Color(0xFFFEF3C7)
                              : Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          // Library Closed Today banner (from Holiday Calendar)
          Consumer(builder: (context, ref, _) {
            final today = DateTime.now();
            final todayKey = DateTime(today.year, today.month, today.day);
            final holidaysAsync = ref.watch(holidaysStreamProvider);
            return holidaysAsync.when(
              data: (holidays) {
                final todayHoliday = holidays.where((h) {
                  final d = DateTime(h.date.year, h.date.month, h.date.day);
                  return d == todayKey && h.isFullDay;
                }).firstOrNull;
                if (todayHoliday == null) return const SizedBox.shrink();
                return Container(
                  width: double.infinity,
                  color: Colors.red.shade50,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      const Icon(Icons.event_busy_rounded, size: 16, color: Colors.red),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '🔒 Library Closed Today — ${todayHoliday.reason}',
                          style: const TextStyle(fontSize: 13, color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (e, _) => const SizedBox.shrink(),
            );
          }),
          Expanded(
            child: RefreshIndicator(
                onRefresh: () async {
          ref.invalidate(occupancyProvider);
          if (mounted) {
        ref.invalidate(studentsStreamProvider);
      }
          ref.invalidate(unifiedFinancialLedgerProvider);
          ref.invalidate(expensesStreamProvider);
          ref.invalidate(holidaysStreamProvider);
          ref.invalidate(adminNotificationsStreamProvider);
        },
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              expandedHeight: 118,
              automaticallyImplyLeading: false,
              backgroundColor: theme.colorScheme.surface,
              surfaceTintColor: theme.colorScheme.surfaceTint,
              flexibleSpace: LayoutBuilder(
                builder: (context, constraints) {
                  final topPadding = MediaQuery.of(context).padding.top;
                  final collapsedHeight = kToolbarHeight + topPadding;
                  final currentHeight = constraints.biggest.height;
                  final expandedTotal = 118.0 + topPadding;
                  final t = ((currentHeight - collapsedHeight) /
                          (expandedTotal - collapsedHeight).clamp(1.0, double.infinity))
                      .clamp(0.0, 1.0);
                  final isCollapsed = t < 0.35;
                  final logoProvider = ImageService.getAvatarProvider(library.value?.logoUrl, size: 120);

                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      // Collapsed compact toolbar row (shown when scrolled down)
                      if (isCollapsed)
                        Positioned(
                          top: topPadding,
                          left: 16,
                          right: 104,
                          height: kToolbarHeight,
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () => context.push(Routes.adminLibraryProfile),
                                child: CircleAvatar(
                                  radius: 18,
                                  backgroundColor: theme.colorScheme.primaryContainer,
                                  backgroundImage: logoProvider,
                                  child: logoProvider == null
                                      ? Icon(Icons.local_library_rounded, color: theme.colorScheme.primary, size: 18)
                                      : null,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  libraryName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                      // Expanded header: Logo + FULL Library Name beside it, Greeting neatly underneath
                      if (t > 0.05)
                        Positioned(
                          left: 16,
                          right: 16,
                          bottom: 10,
                          child: Opacity(
                            opacity: t,
                            child: GestureDetector(
                              onTap: () => context.push(Routes.adminLibraryProfile),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  CircleAvatar(
                                    radius: 24,
                                    backgroundColor: theme.colorScheme.primaryContainer,
                                    backgroundImage: logoProvider,
                                    child: logoProvider == null
                                        ? Icon(Icons.local_library_rounded, color: theme.colorScheme.primary, size: 24)
                                        : null,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          libraryName,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: theme.textTheme.titleLarge?.copyWith(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 19,
                                            height: 1.15,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          '${_localizedGreeting(context)}, $displayName',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: theme.textTheme.bodySmall?.copyWith(
                                            color: theme.colorScheme.onSurfaceVariant,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
              actions: [
                // 1. Admin Notification Center with Live Unread Badge (Urgent Passive Visibility)
                Consumer(
                  builder: (context, ref, _) {
                    final notifs = ref.watch(adminNotificationsStreamProvider).value ?? [];
                    final unreadNotifsCount = notifs.where((n) => !n.read).length;
                    final libId = library.value?.id ?? ref.read(currentLibraryIdProvider) ?? '';
                    final alertsState = libId.isNotEmpty
                        ? ref.watch(systemAlertsProvider(libId))
                        : const SystemAlertsState();
                    final unreadPending = (_pendingCount - alertsState.acknowledgedPendingCount).clamp(0, 999999);
                    final unreadRenewals = (effectiveRenewalsDue - alertsState.acknowledgedRenewalsCount).clamp(0, 999999);
                    final unreadSystemCards = (unreadPending > 0 ? 1 : 0) + (unreadRenewals > 0 ? 1 : 0);
                    final totalUnread = unreadNotifsCount + unreadSystemCards;
                    final reqCounts = ref.watch(requestModuleCountsProvider);
                    final hasUrgentPending = reqCounts.hasAnyActionable || totalUnread > 0;
                    final displayBadgeCount = totalUnread > 0 ? totalUnread : (reqCounts.hasAnyActionable ? 1 : 0);
                    if (displayBadgeCount != _lastBadgeCount) {
                      _lastBadgeCount = displayBadgeCount;
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        BadgeService.updateBadge(displayBadgeCount);
                      });
                    }

                    return Semantics(
                      button: true,
                      label: 'Admin notifications, $displayBadgeCount unread',
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        tooltip: 'Admin Notifications ($displayBadgeCount)',
                      onPressed: () {
                        HapticFeedback.lightImpact();
                        NotificationCenterSheet.show(
                          context,
                          libraryId: libId,
                          role: 'admin',
                          pendingRequestsCount: _pendingCount,
                          renewalsDueCount: effectiveRenewalsDue,
                        );
                      },
                      icon: Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.center,
                        children: [
                          Cozy3DIconBadge(
                            icon: hasUrgentPending
                                ? Icons.notifications_active_rounded
                                : Icons.notifications_rounded,
                            color: hasUrgentPending
                                ? const Color(0xFFF59E0B)
                                : const Color(0xFF6366F1),
                            size: 34,
                            iconSize: 18,
                            tapStyle: CozyIconTapStyle.wiggle,
                          ),
                          if (displayBadgeCount > 0)
                            Positioned(
                              top: -4,
                              right: -5,
                              child: IgnorePointer(
                                child: Container(
                                  constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: hasUrgentPending ? const Color(0xFFEA580C) : Colors.redAccent,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: Theme.of(context).colorScheme.surface,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Text(
                                    displayBadgeCount > 99 ? '99+' : '$displayBadgeCount',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w800,
                                      height: 1.0,
                                    ),
                                  ),
                                ),
                              ),
                            )
                          else if (hasUrgentPending)
                            Positioned(
                              top: 0,
                              right: 0,
                              child: IgnorePointer(
                                child: LiveRadarDot(
                                  color: const Color(0xFFEA580C),
                                  size: 5.5,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    );
                  },
                ),
                const SizedBox(width: 6),
                // 2. Cozy Quick Control Center & Instant Lock Hub (All Top-Bar Utilities in 1 Tap)
                Consumer(
                  builder: (context, ref, _) {
                    final notifs = ref.watch(adminNotificationsStreamProvider).value ?? [];
                    final unreadNotifsCount = notifs.where((n) => !n.read).length;
                    final libId = library.value?.id ?? ref.read(currentLibraryIdProvider) ?? '';
                    final alertsState = libId.isNotEmpty
                        ? ref.watch(systemAlertsProvider(libId))
                        : const SystemAlertsState();
                    final unreadPending = (_pendingCount - alertsState.acknowledgedPendingCount).clamp(0, 999999);
                    final unreadRenewals = (effectiveRenewalsDue - alertsState.acknowledgedRenewalsCount).clamp(0, 999999);
                    final unreadSystemCards = (unreadPending > 0 ? 1 : 0) + (unreadRenewals > 0 ? 1 : 0);
                    final totalUnread = unreadNotifsCount + unreadSystemCards;
                    final reqCounts = ref.watch(requestModuleCountsProvider);
                    final displayBadgeCount = totalUnread > 0 ? totalUnread : (reqCounts.hasAnyActionable ? 1 : 0);
                    return Semantics(
                      button: true,
                      label: 'Quick controls and security hub',
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        icon: Cozy3DIconBadge(
                        icon: Icons.tune_rounded,
                        color: Theme.of(context).colorScheme.primary,
                        size: 34,
                        iconSize: 18,
                        tapStyle: CozyIconTapStyle.spin,
                      ),
                      tooltip: 'Quick Controls & Security',
                      onPressed: () {
                        QuickControlCenterSheet.show(
                          context,
                          isStudent: false,
                          libraryId: libId,
                          unreadNotificationsCount: unreadNotifsCount,
                          pendingRequestsCount: _pendingCount,
                          renewalsDueCount: effectiveRenewalsDue,
                          totalBadgeCount: displayBadgeCount,
                        );
                      },
                    ),
                    );
                  },
                ),
                const SizedBox(width: 4),
              ],
            ),
            SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1120),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 110.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const AppUpdateBanner(),
                    const SizedBox(height: 12),

                    // Background Database Invariant & Sentinel Health Alert Banner
                    Consumer(
                      builder: (context, ref, _) {
                        final healthAlert = ref.watch(backgroundIntegrityCheckProvider).value;
                        final sentinelMetrics = ref.watch(sentinelMetricsProvider);
                        final sentinelAnomalies = ref.watch(sentinelAnomaliesProvider);

                        // Proactively run silent audit once when dashboard has seats & students
                        if (sentinelAnomalies.isEmpty && !sentinelMetrics.isScanning && !_didSilentSentinelScan) {
                          final libId = library.value?.id ?? ref.read(currentLibraryIdProvider) ?? '';
                          final seatsList = ref.watch(allSeatsProvider);
                          final studentsList = studentsAsync.value ?? const [];
                          if (libId.isNotEmpty && seatsList.isNotEmpty && studentsList.isNotEmpty) {
                            _didSilentSentinelScan = true;
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              if (!mounted) return;
                              ref.read(sentinelMetricsProvider.notifier).triggerDeepScan(
                                    libraryId: libId,
                                    seats: seatsList,
                                    students: studentsList,
                                  );
                            });
                          }
                        }

                        final actionableSentinel = sentinelAnomalies
                            .where((a) =>
                                a.severity == SentinelSeverity.critical ||
                                a.severity == SentinelSeverity.warning)
                            .toList();
                        final dbIssues = healthAlert?.issueCount ?? 0;
                        final staleCleanup = healthAlert?.staleCleanupCount ?? 0;
                        final totalUrgent = dbIssues > actionableSentinel.length
                            ? dbIssues
                            : actionableSentinel.length;
                        final libModel = ref.watch(currentLibraryProvider).value;
                        final needsMerchantUpi = libModel != null &&
                            libModel.id != 'demo_library' &&
                            !UpiIntentService.isValidVpa(libModel.upiId);
                        if (totalUrgent <= 0 && staleCleanup <= 0 && !needsMerchantUpi) {
                          return const SizedBox.shrink();
                        }
                        final isDark = theme.brightness == Brightness.dark;
                        final children = <Widget>[];
                        if (needsMerchantUpi) {
                          children.add(
                            Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: InkWell(
                                onTap: () => context.push(Routes.adminPaymentMethods),
                                borderRadius: BorderRadius.circular(14),
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? const Color(0xFF78350F).withValues(alpha: 0.3)
                                        : const Color(0xFFFFFBEB),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: const Color(0xFFF59E0B).withValues(alpha: 0.5),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.qr_code_2_rounded,
                                        size: 22,
                                        color: Color(0xFFD97706),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Merchant UPI ID Required for Online Renewals',
                                              style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.bold,
                                                color: isDark ? const Color(0xFFFCD34D) : const Color(0xFF92400E),
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              'Students cannot pay via UPI/QR until you add your Business Merchant UPI ID. Tap to configure.',
                                              style: TextStyle(
                                                fontSize: 11.5,
                                                color: isDark ? const Color(0xFFE2E8F0) : const Color(0xFF78350F),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Icon(Icons.chevron_right_rounded, color: Color(0xFFD97706)),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }
                        if (totalUrgent > 0) {
                          final headline = dbIssues > 0 && healthAlert != null
                              ? healthAlert.headline
                              : actionableSentinel.first.title;
                          children.add(
                            Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: InkWell(
                                onTap: () => context.push(Routes.sentinelDiagnostics),
                                borderRadius: BorderRadius.circular(14),
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? const Color(0xFF7F1D1D).withValues(alpha: 0.3)
                                        : const Color(0xFFFEF2F2),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: const Color(0xFFEF4444).withValues(alpha: 0.45),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFEF4444).withValues(alpha: 0.18),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.healing_rounded,
                                          size: 20,
                                          color: Color(0xFFDC2626),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '$totalUrgent System Health Issue${totalUrgent == 1 ? '' : 's'} Detected',
                                              style: TextStyle(
                                                fontSize: 13.5,
                                                fontWeight: FontWeight.bold,
                                                color: isDark ? const Color(0xFFFCA5A5) : const Color(0xFF991B1B),
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              '$headline · Tap to inspect & auto-fix.',
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 11.5,
                                                color: isDark ? const Color(0xFFE2E8F0) : const Color(0xFF475569),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Icon(
                                        Icons.arrow_forward_ios_rounded,
                                        size: 14,
                                        color: isDark ? const Color(0xFFFCA5A5) : const Color(0xFF991B1B),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }
                        if (staleCleanup > 0) {
                          final staleNotifs = healthAlert?.staleNotificationsCount ?? 0;
                          final staleTrash = healthAlert?.expiredRecycleBinCount ?? 0;
                          children.add(
                            Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: InkWell(
                                onTap: () => context.push(Routes.adminMaintenance),
                                borderRadius: BorderRadius.circular(14),
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? const Color(0xFF78350F).withValues(alpha: 0.28)
                                        : const Color(0xFFFFFBEB),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: const Color(0xFFD97706).withValues(alpha: 0.45),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFD97706).withValues(alpha: 0.16),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.cleaning_services_rounded,
                                          size: 20,
                                          color: Color(0xFFD97706),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '$staleCleanup Old Record${staleCleanup == 1 ? '' : 's'} Ready to Clean (30+ Days)',
                                              style: TextStyle(
                                                fontSize: 13.5,
                                                fontWeight: FontWeight.bold,
                                                color: isDark ? const Color(0xFFFCD34D) : const Color(0xFF92400E),
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              '$staleNotifs read notice${staleNotifs == 1 ? '' : 's'} & $staleTrash recycle bin item${staleTrash == 1 ? '' : 's'}. Active students & fees stay safe.',
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 11.5,
                                                color: isDark ? const Color(0xFFE2E8F0) : const Color(0xFF475569),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Icon(
                                        Icons.arrow_forward_ios_rounded,
                                        size: 14,
                                        color: isDark ? const Color(0xFFFCD34D) : const Color(0xFF92400E),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }
                        return Column(children: children);
                      },
                    ),

                    // Live Super Admin Quota & Subscription Enforcement Banners
                    Consumer(
                      builder: (context, ref, _) {
                        final lib = ref.watch(currentLibraryProvider).value;
                        final license = ref.watch(saasLicenseProvider);
                        final sections = ref.watch(sectionsProvider).value ?? const [];
                        final totalSeatsCap = sections
                            .where((s) => s.isActive)
                            .fold<int>(0, (total, s) => total + s.capacity);
                        final studentCount = ref.watch(studentsStreamProvider).value?.length ?? 0;

                        final seatQuota = SaasLicenseService.evaluateQuota(
                          library: lib,
                          resourceLabel: 'desks',
                          used: totalSeatsCap,
                          limit: lib?.maxSeats ?? 0,
                        );
                        final studentQuota = SaasLicenseService.evaluateQuota(
                          library: lib,
                          resourceLabel: 'students',
                          used: studentCount,
                          limit: lib?.maxStudents ?? 0,
                        );

                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (license.isReadOnlyAdmin)
                              Container(
                                margin: const EdgeInsets.fromLTRB(0, 0, 0, 12),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).brightness == Brightness.dark
                                      ? const Color(0xFFDC2626).withValues(alpha: 0.16)
                                      : const Color(0xFFFEF2F2),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(color: const Color(0xFFDC2626).withValues(alpha: 0.45)),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.lock_rounded, color: Color(0xFFDC2626), size: 20),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        license.message.isNotEmpty
                                            ? license.message
                                            : 'Subscription suspended. Read-only & CSV export mode active.',
                                        style: TextStyle(
                                          color: Theme.of(context).brightness == Brightness.dark
                                              ? const Color(0xFFFCA5A5)
                                              : const Color(0xFF991B1B),
                                          fontWeight: FontWeight.w600,
                                          fontSize: 12.5,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            SaasQuotaBanner(
                              status: seatQuota,
                              resourceLabel: 'desks',
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 10),
                            ),
                            SaasQuotaBanner(
                              status: studentQuota,
                              resourceLabel: 'students',
                              margin: const EdgeInsets.fromLTRB(0, 0, 0, 10),
                            ),
                          ],
                        );
                      },
                    ),

                    const NewClientWelcomeChecklist(),
                    const OwnerFeedbackMilestoneWatcher(),

                    // Priority 1: Real-time Action Required Hero Strip (Pending Admissions, Seat Changes, Renewals)
                    Consumer(
                      builder: (context, ref, _) {
                        final reqCounts = ref.watch(requestModuleCountsProvider);
                        return _buildHeroActionStrip(
                          context: context,
                          theme: theme,
                          reqCounts: reqCounts,
                        );
                      },
                    ),

                    // Phase 4: Real-time Silent Reception Assistance Alert Stream
                    if (libId != null && libId.isNotEmpty) ...[
                      StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                        stream: FirebaseFirestore.instance
                            .collection('libraries')
                            .doc(libId)
                            .collection('feedback')
                            .where('feedbackType', isEqualTo: 'silent_alert')
                            .snapshots(),
                        builder: (context, alertSnap) {
                          // Show ALL unresolved Quiet Desk Alerts (unread, read, open, etc.)
                          // until actually resolved/replied — zero composite-index needed.
                          final unreadAlerts = (alertSnap.data?.docs ?? [])
                              .where((d) => (d.data()['status'] ?? '').toString().toLowerCase().trim() != 'resolved')
                              .toList();
                          if (unreadAlerts.isEmpty) return const SizedBox.shrink();

                          final topAlert = unreadAlerts.first.data();
                          final alertCategory = topAlert['category'] as String? ?? 'Quiet Assistance';
                          final desk = topAlert['seatNumber'] as String? ?? 'Study Hall';
                          final count = unreadAlerts.length;

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: InkWell(
                              onTap: () {
                                HapticFeedback.lightImpact();
                                context.push(Routes.adminFeedback);
                              },
                              borderRadius: BorderRadius.circular(16),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                decoration: BoxDecoration(
                                  color: theme.brightness == Brightness.dark
                                      ? const Color(0xFF3F1D1D)
                                      : const Color(0xFFFEF2F2),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: const Color(0xFFEF4444).withValues(alpha: 0.5),
                                    width: 1.4,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFFEF4444).withValues(alpha: 0.12),
                                      blurRadius: 10,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFEF4444).withValues(alpha: 0.2),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(Icons.notifications_active_rounded, size: 20, color: Color(0xFFDC2626)),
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
                                                  '$count Active Quiet Desk Alert${count > 1 ? "s" : ""}',
                                                  style: TextStyle(
                                                    fontSize: 13.5,
                                                    fontWeight: FontWeight.bold,
                                                    color: theme.brightness == Brightness.dark
                                                        ? const Color(0xFFFCA5A5)
                                                        : const Color(0xFF991B1B),
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                                decoration: BoxDecoration(
                                                  color: const Color(0xFFDC2626),
                                                  borderRadius: BorderRadius.circular(6),
                                                ),
                                                child: const Text(
                                                  'ACTION NEEDED',
                                                  style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.white),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            '$alertCategory at $desk • Tap to review & attend',
                                            style: TextStyle(
                                              fontSize: 11.5,
                                              color: theme.brightness == Brightness.dark
                                                  ? const Color(0xFFE2E8F0)
                                                  : const Color(0xFF475569),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Color(0xFFDC2626)),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],

                    // Contextual Intelligence Renewal Alert
                    if (effectiveRenewalsDue > 0) ...[
                      InkWell(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          context.go(Uri(path: Routes.adminStudents, queryParameters: {'filter': 'Due Soon'}).toString());
                        },
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(
                            color: theme.brightness == Brightness.dark
                                ? const Color(0xFF3B2D12)
                                : const Color(0xFFFFFBEB),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: theme.brightness == Brightness.dark
                                  ? const Color(0xFFF59E0B).withValues(alpha: 0.4)
                                  : const Color(0xFFFCD34D),
                              width: 1.2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFF59E0B).withValues(
                                  alpha: theme.brightness == Brightness.dark ? 0.1 : 0.08,
                                ),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF59E0B).withValues(alpha: 0.2),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.alarm_on_rounded, size: 20, color: Color(0xFFD97706)),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '$effectiveRenewalsDue Student Membership${effectiveRenewalsDue > 1 ? "s" : ""} Due for Renewal',
                                      style: TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.bold,
                                        color: theme.brightness == Brightness.dark
                                            ? const Color(0xFFFDE68A)
                                            : const Color(0xFF92400E),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      'In grace period or expiring within 7 days. Tap to review & send 1-click WhatsApp alerts.',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: theme.brightness == Brightness.dark
                                            ? const Color(0xFFE2E8F0)
                                            : const Color(0xFF475569),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 14,
                                color: theme.brightness == Brightness.dark
                                    ? const Color(0xFFFDE68A)
                                    : const Color(0xFF92400E),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],

                    // Predictive Churn & Retention Alert Card (only show standalone when Renewal banner is not already shown)
                    if (effectiveRenewalsDue == 0 && metrics.churnRiskCount > 0) ...[
                      InkWell(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          context.go(Uri(path: Routes.adminStudents, queryParameters: {'filter': 'At Risk'}).toString());
                        },
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(
                            color: theme.brightness == Brightness.dark
                                ? const Color(0xFF3B1E12)
                                : const Color(0xFFFFF7ED),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: theme.brightness == Brightness.dark
                                  ? const Color(0xFFEA580C).withValues(alpha: 0.4)
                                  : const Color(0xFFFDBA74),
                              width: 1.2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFEA580C).withValues(
                                  alpha: theme.brightness == Brightness.dark ? 0.1 : 0.08,
                                ),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEA580C).withValues(alpha: 0.2),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.warning_amber_rounded, size: 20, color: Color(0xFFC2410C)),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${metrics.churnRiskCount} Student${metrics.churnRiskCount > 1 ? "s" : ""} May Leave Soon',
                                      style: TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.bold,
                                        color: theme.brightness == Brightness.dark
                                            ? const Color(0xFFFED7AA)
                                            : const Color(0xFF9A3412),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      'In grace period or overdue fees. Tap to review & retain.',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: theme.brightness == Brightness.dark
                                            ? const Color(0xFFE2E8F0)
                                            : const Color(0xFF475569),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 14,
                                color: theme.brightness == Brightness.dark
                                    ? const Color(0xFFFED7AA)
                                    : const Color(0xFF9A3412),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],

                    // 0.5 Today's Birthdays Quick-Wish Card (only visible when at least 1 scholar has birthday today)
                    _buildTodaysBirthdaysCard(
                      context: context,
                      theme: theme,
                      students: studentsAsync.value ?? [],
                    ),

                    // 1. Facility Occupancy Radar & Metrics Ribbon
                    _buildOccupancyRadarCard(
                      context: context,
                      theme: theme,
                      occupancyAsync: occupancy,
                      activeStudentsCount: metrics.activeStudentsCount,
                      graceStudentsCount: metrics.graceStudentsCount,
                      totalStudentsCount: metrics.totalStudentsCount,
                      renewalsDue: effectiveRenewalsDue,
                      libId: libId ?? '',
                    ),
                    const SizedBox(height: 16),

                    // 2. Consolidated Financial Pulse Card (isolated Consumer scope)
                    Consumer(
                      builder: (context, ref, _) => _buildFinancialPulseCard(
                        context: context,
                        theme: theme,
                        students: studentsAsync.value ?? [],
                        netProfitAsync: ref.watch(netProfitProvider),
                        canViewRevenue: canViewRevenue,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // 2.4. Zero-Read Smart Action Queue & 30-Day Forecast
                    const SmartActionQueueCard(),

                    // 2.5. 30-Day Renewal Forecast & Smart Action Inbox
                    Consumer(
                      builder: (context, ref, _) => _buildRenewalForecastAndInboxCard(
                        context: context,
                        theme: theme,
                        students: studentsAsync.value ?? [],
                        canViewRevenue: canViewRevenue,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // 3. Operational Action Dock
                    _buildOperationalDock(
                      context: context,
                      theme: theme,
                      newToday: effectiveNewToday,
                      expiredToday: effectiveExpiredToday,
                      renewalsDue: effectiveRenewalsDue,
                    ),
                    const SizedBox(height: 20),
                    // Revenue Chart (Owners & Managers only)
                    if (canViewRevenue) ...[
                      const RevenueChart(),
                      const SizedBox(height: 24),
                    ],

                    // Recent Students
                    Text(AppLocalizations.of(context)?.recentStudents ?? 'Recent Students', style: theme.textTheme.titleLarge),
                    const SizedBox(height: 12),
                    metrics.recentStudents.isEmpty
                        ? Card(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Center(
                                child: Column(
                                  children: [
                                    Icon(Icons.people_outline, size: 48, color: theme.colorScheme.outline),
                                    const SizedBox(height: 8),
                                    Text(AppLocalizations.of(context)?.noStudentsYet ?? 'No students yet', style: theme.textTheme.bodyLarge),
                                    const SizedBox(height: 4),
                                    Text(AppLocalizations.of(context)?.addFirstStudentHint ?? 'Add your first student to get started', style: theme.textTheme.bodySmall),
                                  ],
                                ),
                              ),
                            ),
                          )
                        : ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: metrics.recentStudents.length,
                            itemBuilder: (context, index) {
                              final student = metrics.recentStudents[index];
                              final graceSettings = ref.read(gracePeriodSettingsStreamProvider).value;
                              final studentGraceDays = AppDateUtils.resolveGraceDays(graceSettings, planId: student.planId);
                              final effStatus = student.effectiveStatusWithGrace(studentGraceDays);
                              Color statusColor;
                              switch (effStatus) {
                                case MembershipStatus.active:
                                  statusColor = const Color(0xFF10B981);
                                  break;
                                case MembershipStatus.grace:
                                  statusColor = const Color(0xFFF59E0B);
                                  break;
                                case MembershipStatus.expired:
                                  statusColor = const Color(0xFFEF4444);
                                  break;
                                case MembershipStatus.blocked:
                                  statusColor = const Color(0xFF7C3AED);
                                  break;
                                case MembershipStatus.pending:
                                  statusColor = const Color(0xFF0284C7);
                                  break;
                                default:
                                  statusColor = const Color(0xFF64748B);
                              }

                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: PressableScale(
                                  scaleFactor: 0.98,
                                  onTap: () {
                                    HapticFeedback.lightImpact();
                                    context.push('/admin/students/${student.id}', extra: student);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: theme.cardColor,
                                      borderRadius: BorderRadius.circular(14),
                                      border: Border.all(
                                        color: theme.brightness == Brightness.dark
                                            ? Colors.white10
                                            : const Color(0xFFE2E8F0),
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(
                                            alpha: theme.brightness == Brightness.dark ? 0.2 : 0.03,
                                          ),
                                          blurRadius: 8,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: ListTile(
                                      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                                      leading: Stack(
                                          children: [
                                            CircleAvatar(
                                              key: ValueKey('dash_avatar_${student.id}_${student.photoUrl.hashCode}'),
                                              radius: 20,
                                              backgroundColor: theme.colorScheme.surfaceContainerHighest,
                                              backgroundImage: ImageService.getAvatarProvider(student.photoUrl),
                                              child: ImageService.getAvatarProvider(student.photoUrl) == null
                                                  ? Text(
                                                      student.name.isNotEmpty ? student.name[0].toUpperCase() : '?',
                                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                                    )
                                                  : null,
                                            ),
                                            Positioned(
                                              right: 0,
                                              bottom: 0,
                                              child: Container(
                                                width: 10,
                                                height: 10,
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
                                      title: Text(
                                          student.name,
                                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      subtitle: Text(
                                        '${student.membershipNumber != null ? "#${student.membershipNumber} • " : ""}${student.phone}',
                                        style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant),
                                      ),
                                      trailing: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if ((student.pendingDueBalance ?? 0) > 0)
                                            Container(
                                              margin: const EdgeInsets.only(right: 6),
                                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                              decoration: BoxDecoration(
                                                color: Colors.red.withValues(alpha: 0.1),
                                                borderRadius: BorderRadius.circular(6),
                                                border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
                                              ),
                                              child: Text(
                                                '₹${student.pendingDueBalance!.toStringAsFixed(0)}',
                                                style: const TextStyle(
                                                  color: Colors.red,
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.bold,
                                                  fontFeatures: [FontFeature.tabularFigures()],
                                                ),
                                              ),
                                            ),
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
                                          const SizedBox(width: 4),
                                          const Icon(Icons.chevron_right, size: 18, color: Colors.grey),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          )
                  ],
                ),
                  ),
                ),
              ),
            ),
            ],
          ),
          ),
        ),
      ],
    ),
  );
  }

  /// Priority 1 Hero Action Strips — cleanly separated by module so every card
  /// opens its exact destination screen with zero duplicate Quiet Desk Alerts.
  Widget _buildHeroActionStrip({
    required BuildContext context,
    required ThemeData theme,
    required RequestModuleCounts reqCounts,
  }) {
    final hasRequests = reqCounts.totalPending > 0;
    final hasFeedback = reqCounts.openFeedbackCount > 0;
    final hasWaitlist = reqCounts.waitingListCount > 0;
    if (!hasRequests && !hasFeedback && !hasWaitlist) {
      return const SizedBox.shrink();
    }

    final isDark = theme.brightness == Brightness.dark;
    final children = <Widget>[];

    // 1. Pending Requests Card (Admissions, Seat Changes, Renewals, Dues, Profile, Other)
    if (hasRequests) {
      final primaryColor = reqCounts.admissionsPending > 0
          ? const Color(0xFFEA580C) // Rich Orange for new admissions
          : const Color(0xFFD97706); // Warm Amber for other pending requests

      final String headline;
      final String subtitle;
      final IconData heroIcon;
      if (reqCounts.admissionsPending > 0) {
        headline = '${reqCounts.admissionsPending} Student Admission${reqCounts.admissionsPending > 1 ? "s" : ""} Waiting for Approval';
        subtitle = 'Tap to review submitted details, verify Gov ID & finalize seat allocation.';
        heroIcon = Icons.how_to_reg_rounded;
      } else if (reqCounts.seatChangesPending > 0) {
        headline = '${reqCounts.seatChangesPending} Seat Change Request${reqCounts.seatChangesPending > 1 ? "s" : ""} Pending';
        subtitle = 'Tap to review requested desk switches & approve seat transfers.';
        heroIcon = Icons.swap_horiz_rounded;
      } else if (reqCounts.renewalsPending > 0) {
        headline = '${reqCounts.renewalsPending} Membership Renewal${reqCounts.renewalsPending > 1 ? "s" : ""} to Confirm';
        subtitle = 'Tap to verify pending renewal payments & extend membership dates.';
        heroIcon = Icons.autorenew_rounded;
      } else {
        headline = '${reqCounts.totalPending} Pending Request${reqCounts.totalPending > 1 ? "s" : ""} Need Action';
        subtitle = 'Tap to review & clear all open operational requests.';
        heroIcon = Icons.pending_actions_rounded;
      }

      children.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: PulsingGlowContainer(
            isPulsing: true,
            glowColor: primaryColor,
            borderRadius: BorderRadius.circular(16),
            backgroundColor: isDark ? const Color(0xFF2C180B) : const Color(0xFFFFF7ED),
            borderWidth: 1.5,
            onTap: () {
              HapticFeedback.lightImpact();
              context.push(Routes.adminRequests);
            },
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    LiveRadarBadge(
                      label: 'ACTION REQUIRED',
                      color: primaryColor,
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: primaryColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        reqCounts.requestsSummaryText,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: isDark ? const Color(0xFFFED7AA) : const Color(0xFF9A3412),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: primaryColor.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(heroIcon, color: primaryColor, size: 24),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            headline,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.2,
                              color: isDark ? const Color(0xFFFFEDD5) : const Color(0xFF7C2D12),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            subtitle,
                            style: TextStyle(
                              fontSize: 11.5,
                              color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF475569),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.tonal(
                      onPressed: () {
                        HapticFeedback.lightImpact();
                        context.push(Routes.adminRequests);
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Review (${reqCounts.totalPending})',
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.arrow_forward_rounded, size: 14),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    }

    // 2. Separate Student Feedback Card (excludes silent_alert so zero duplicate count)
    if (hasFeedback) {
      const feedbackColor = Color(0xFFD97706);
      children.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: Material(
            color: isDark ? const Color(0xFF2B2110) : const Color(0xFFFFFBEB),
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                HapticFeedback.lightImpact();
                context.push(Routes.adminFeedback);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: feedbackColor.withValues(alpha: isDark ? 0.45 : 0.35),
                    width: 1.2,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: feedbackColor.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.feedback_outlined,
                        color: feedbackColor,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${reqCounts.openFeedbackCount} Student Feedback Open',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: isDark ? const Color(0xFFFDE68A) : const Color(0xFF92400E),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Tap to read student feedback & respond or mark resolved.',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF475569),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: feedbackColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        'Open →',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    // 3. Separate Waiting List Alert Card (navigates directly to /admin/waiting-queue)
    if (hasWaitlist) {
      const waitlistColor = Color(0xFF4F46E5);
      children.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: Material(
            color: isDark ? const Color(0xFF1A1E36) : const Color(0xFFEEF2FF),
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                HapticFeedback.lightImpact();
                context.push(Routes.adminWaitingQueue);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: waitlistColor.withValues(alpha: isDark ? 0.45 : 0.30),
                    width: 1.2,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: waitlistColor.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.hourglass_top_rounded,
                        color: waitlistColor,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${reqCounts.waitingListCount} Student${reqCounts.waitingListCount > 1 ? "s" : ""} on Waiting List',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: isDark ? const Color(0xFFC7D2FE) : const Color(0xFF312E81),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Tap to review waiting queue & assign desks when available.',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF475569),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: waitlistColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        'Queue →',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );
  }

  Widget _buildOccupancyRadarCard({
    required BuildContext context,
    required ThemeData theme,
    required AsyncValue<Map<String, int>> occupancyAsync,
    required int activeStudentsCount,
    int graceStudentsCount = 0,
    required int totalStudentsCount,
    required int renewalsDue,
    required String libId,
  }) {
    final isDark = theme.brightness == Brightness.dark;
    final occ = occupancyAsync.value ?? {'total': 0, 'occupied': 0, 'available': 0};
    final totalSeats = occ['total'] ?? 0;
    final occupiedSeats = occ['occupied'] ?? 0;
    final availableSeats = occ['available'] ?? (totalSeats > occupiedSeats ? totalSeats - occupiedSeats : 0);
    final percent = totalSeats > 0 ? (occupiedSeats / totalSeats * 100).round() : 0;
    final waitingListAsync = ref.watch(waitingListStreamProvider);
    final waitingCount = waitingListAsync.value?.length ?? 0;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E28) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white10 : const Color(0xFFE2E8F0),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.04),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      color: const Color(0xFF3B82F6).withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.radar_rounded, size: 18, color: Color(0xFF2563EB)),
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      AppLocalizations.of(context)?.facilityOccupancyRadar ?? 'Facility Occupancy Radar',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        letterSpacing: -0.3,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (waitingCount > 0) ...[
                    InkWell(
                      onTap: () => context.push(Routes.adminWaitingList),
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF6366F1).withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFF6366F1).withValues(alpha: 0.3)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.hourglass_top_rounded, size: 12, color: Color(0xFF4F46E5)),
                            const SizedBox(width: 4),
                            Text(
                              'Queue: $waitingCount',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF4F46E5),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                  ],
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: Color(0xFF10B981),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '$percent% Full',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF059669),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Builder(
            builder: (context) {
              final screenWidth = MediaQuery.of(context).size.width;
              final double gaugeDimension = screenWidth < 380 ? 86.0 : 104.0;
              final double gaugeSpacing = screenWidth < 380 ? 12.0 : 18.0;
              final int reservedSeats = occ['reserved'] ?? 0;

              return Column(
                children: [
                  Row(
                    children: [
                      // Merged Animated Multi-Segment Circular Occupancy Ring
                      GestureDetector(
                        onTap: () => context.go(Routes.adminSeats),
                        child: SizedBox(
                          width: gaugeDimension,
                          height: gaugeDimension,
                          child: TweenAnimationBuilder<double>(
                            tween: Tween<double>(begin: 0.0, end: 1.0),
                            duration: const Duration(milliseconds: 900),
                            curve: Curves.easeOutCubic,
                            builder: (context, animValue, _) {
                              final animatedPercent = (percent * animValue).round();
                              return Stack(
                                alignment: Alignment.center,
                                children: [
                                  CustomPaint(
                                    size: Size(gaugeDimension, gaugeDimension),
                                    painter: _LiveOccupancyRingPainter(
                                      occupied: occupiedSeats,
                                      available: availableSeats,
                                      reserved: reservedSeats,
                                      total: totalSeats,
                                      progress: animValue,
                                      strokeWidth: screenWidth < 380 ? 8.5 : 10.0,
                                      trackColor: isDark ? Colors.white12 : const Color(0xFFF1F5F9),
                                      occupiedColor: const Color(0xFFEF4444),
                                      reservedColor: const Color(0xFFF59E0B),
                                      availableColor: const Color(0xFF10B981),
                                    ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '$animatedPercent%',
                                        style: TextStyle(
                                          fontSize: screenWidth < 380 ? 17 : 20,
                                          fontWeight: FontWeight.w900,
                                          letterSpacing: -0.5,
                                        ),
                                      ),
                                      Text(
                                        '$occupiedSeats / $totalSeats',
                                        style: TextStyle(
                                          fontSize: screenWidth < 380 ? 9.5 : 10.5,
                                          fontWeight: FontWeight.w700,
                                          color: theme.colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                      SizedBox(width: gaugeSpacing),
                      // 4 Micro Metrics Grid
                      Expanded(
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: _buildMicroMetricTile(
                                    label: AppLocalizations.of(context)?.occupiedLabel ?? 'Occupied',
                                    value: '$occupiedSeats',
                                    subtext: 'of $totalSeats desks',
                                    color: const Color(0xFFEF4444),
                                    icon: Icons.event_seat_rounded,
                                    onTap: () => context.go(Routes.adminSeats),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: _buildMicroMetricTile(
                                    label: AppLocalizations.of(context)?.availableLabel ?? 'Available',
                                    value: '$availableSeats',
                                    subtext: reservedSeats > 0
                                        ? 'ready ($reservedSeats res)'
                                        : ((totalSeats - occupiedSeats - availableSeats) > 0
                                            ? 'ready (${totalSeats - occupiedSeats - availableSeats} maint/res)'
                                            : 'ready to assign'),
                                    color: const Color(0xFF10B981),
                                    icon: Icons.chair_rounded,
                                    onTap: () => context.go(Routes.adminSeats),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: _buildMicroMetricTile(
                                    label: screenWidth < 430
                                        ? 'Active'
                                        : (AppLocalizations.of(context)?.activeStudentsLabel ?? 'Active Students'),
                                    value: '$activeStudentsCount',
                                    subtext: graceStudentsCount > 0
                                        ? '$graceStudentsCount grace • $totalStudentsCount total'
                                        : '$totalStudentsCount enrolled',
                                    color: const Color(0xFF3B82F6),
                                    icon: Icons.school_rounded,
                                    onTap: () => context.go(Routes.adminStudents),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Consumer(
                                    builder: (context, ref, _) {
                                      final reqCounts = ref.watch(requestModuleCountsProvider);
                                      final count = reqCounts.totalPending;
                                      final hasPending = count > 0;
                                      return _buildMicroMetricTile(
                                        label: screenWidth < 430
                                            ? 'Requests'
                                            : (AppLocalizations.of(context)?.requestsHubTitle ?? 'Requests Hub'),
                                        value: '$count',
                                        subtext: hasPending ? reqCounts.requestsSummaryText : 'all cleared',
                                        color: hasPending ? const Color(0xFFF59E0B) : const Color(0xFF64748B),
                                        icon: hasPending ? Icons.pending_actions_rounded : Icons.check_circle_outline_rounded,
                                        isPulsing: hasPending,
                                        onTap: () => context.push(Routes.adminRequests),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Compact inline legend for the merged live occupancy ring
                  Wrap(
                    spacing: 16,
                    runSpacing: 6,
                    alignment: WrapAlignment.center,
                    children: [
                      _buildRingLegendDot(const Color(0xFFEF4444), 'Occupied: $occupiedSeats', isDark),
                      _buildRingLegendDot(const Color(0xFF10B981), 'Available: $availableSeats', isDark),
                      _buildRingLegendDot(const Color(0xFFF59E0B), 'On Hold: $reservedSeats', isDark),
                    ],
                  ),
                ],
              );
            },
          ),
          if (waitingCount > 0) ...[
            const SizedBox(height: 10),
            InkWell(
              onTap: () => context.push(Routes.adminWaitingQueue),
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF312E81).withValues(alpha: 0.3) : const Color(0xFFEEF2FF),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFF818CF8).withValues(alpha: 0.4)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          const Icon(Icons.hourglass_top_rounded, size: 15, color: Color(0xFF6366F1)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              '$waitingCount ${waitingCount == 1 ? "student" : "students"} in Waiting Queue',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: isDark ? const Color(0xFFC7D2FE) : const Color(0xFF3730A3),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'View Queue',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF6366F1),
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.arrow_forward_ios_rounded, size: 10, color: Color(0xFF6366F1)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 10),
          InkWell(
            onTap: () => context.go(Routes.adminSeats),
            borderRadius: BorderRadius.circular(10),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withValues(alpha: 0.05) : const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: isDark ? Colors.white10 : const Color(0xFFE2E8F0)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        const Icon(Icons.map_outlined, size: 15, color: Color(0xFF3B82F6)),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            AppLocalizations.of(context)?.interactiveFloorPlan ?? 'Interactive Floor Plan & Seat Sections',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white70 : const Color(0xFF334155),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, size: 12, color: Color(0xFF94A3B8)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMicroMetricTile({
    required String label,
    required String value,
    required String subtext,
    required Color color,
    required IconData icon,
    required VoidCallback onTap,
    bool isPulsing = false,
  }) {
    final tileContent = Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isPulsing ? 0.14 : 0.07),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: color.withValues(alpha: isPulsing ? 0.65 : 0.2),
          width: isPulsing ? 1.4 : 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Cozy3DIconBadge(
                icon: icon,
                color: color,
                size: 18,
                iconSize: 10,
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: color),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (isPulsing) ...[
                const SizedBox(width: 3),
                LiveRadarDot(color: color, size: 4.5),
              ],
            ],
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: color),
          ),
          Text(
            subtext,
            style: TextStyle(
              fontSize: 9,
              fontWeight: isPulsing ? FontWeight.w700 : FontWeight.normal,
              color: isPulsing ? color : Colors.grey.shade600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );

    if (isPulsing) {
      return PulsingGlowContainer(
        isPulsing: true,
        glowColor: color,
        borderRadius: BorderRadius.circular(10),
        padding: EdgeInsets.zero,
        onTap: onTap,
        child: tileContent,
      );
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: tileContent,
    );
  }

  Widget _buildFinancialPulseCard({
    required BuildContext context,
    required ThemeData theme,
    required List<StudentModel> students,
    required AsyncValue<NetProfitSummary> netProfitAsync,
    required bool canViewRevenue,
  }) {
    final isDark = theme.brightness == Brightness.dark;
    final defaulters = students.where((s) => (s.pendingDueBalance ?? 0) > 0).toList();
    final totalDueAmount = defaulters.fold<double>(0, (total, s) => total + (s.pendingDueBalance ?? 0));
    final fmt = NumberFormat('#,##,###');

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E28) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white10 : const Color(0xFFE2E8F0),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.04),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.account_balance_wallet_rounded, size: 18, color: Color(0xFF059669)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        AppLocalizations.of(context)?.financialPulse ?? 'Financial Pulse',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          letterSpacing: -0.3,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              if (canViewRevenue) ...[
                InkWell(
                  onTap: () => DailyCounterClosingSheet.show(context),
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF059669).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.point_of_sale_rounded, size: 13, color: Color(0xFF059669)),
                        SizedBox(width: 4),
                        Text(
                          'Closing',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 11.5,
                            color: Color(0xFF059669),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                InkWell(
                  onTap: () => context.push(Routes.adminRevenue),
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          AppLocalizations.of(context)?.analyticsLabel ?? 'Analytics',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(width: 2),
                        Icon(Icons.arrow_forward_rounded, size: 14, color: theme.colorScheme.primary),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 14),
          if (canViewRevenue)
            netProfitAsync.when(
              data: (np) {
                final isProfit = np.netProfit >= 0;
                return InkWell(
                  onTap: () => context.push(Routes.adminRevenue),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: isProfit
                            ? [const Color(0xFF065F46), const Color(0xFF047857)]
                            : [const Color(0xFF991B1B), const Color(0xFFB91C1C)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppLocalizations.of(context)?.netFacilityProfit ?? 'NET FACILITY PROFIT',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white.withValues(alpha: 0.8),
                                  letterSpacing: 0.8,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  '₹${fmt.format(np.netProfit)}',
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '${np.profitMargin.toStringAsFixed(1)}% Margin',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  '₹${fmt.format(np.grossRevenue)} Collected',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.white.withValues(alpha: 0.85),
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
              loading: () => Container(
                height: 70,
                decoration: BoxDecoration(
                  color: isDark ? Colors.white10 : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
              ),
              error: (_, _) => const SizedBox.shrink(),
            ),
          const SizedBox(height: 12),
          // Outstanding dues alert or healthy confirmation
          if (defaulters.isNotEmpty)
            InkWell(
              onTap: () => context.go(Uri(path: Routes.adminStudents, queryParameters: {'filter': 'Has Dues'}).toString()),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFFEF4444).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFEF4444).withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.warning_amber_rounded, size: 20, color: Color(0xFFDC2626)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '₹${fmt.format(totalDueAmount)} ${AppLocalizations.of(context)?.pendingFeeDuesLabel ?? 'Pending Fee Dues'}',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFDC2626),
                            ),
                          ),
                          Text(
                            '${defaulters.length} student(s) have overdue balances. Tap to review.',
                            style: TextStyle(
                              fontSize: 11,
                              color: isDark ? Colors.white70 : const Color(0xFF7F1D1D),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded, color: Color(0xFFDC2626)),
                  ],
                ),
              ),
            )
          else
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF10B981).withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF10B981).withValues(alpha: 0.2)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.check_circle_outline_rounded, size: 18, color: Color(0xFF059669)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      AppLocalizations.of(context)?.allFeesSettled ?? 'All Fees 100% Settled • Zero Unpaid Dues Across Facility',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white70 : const Color(0xFF065F46),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildOperationalDock({
    required BuildContext context,
    required ThemeData theme,
    required int newToday,
    required int expiredToday,
    required int renewalsDue,
  }) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 10),
          child: Text(
            l10n?.operationalActionDock ?? 'Operational Action Dock',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              letterSpacing: -0.3,
            ),
          ),
        ),
        // Primary 4-Action Dock (RBAC gated)
        Builder(
          builder: (context) {
            final staff = ref.watch(currentUserStaffProvider).value;
            final canManageStudents = staff?.canManageStudents ?? true;
            final canRecordPayments = staff?.canRecordPayments ?? true;
            final tiles = <Widget>[
              if (canManageStudents)
                Expanded(
                  child: _AdminDockTile(
                    icon: Icons.person_add_rounded,
                    label: l10n?.addStudent ?? 'Add Student',
                    color: const Color(0xFF2563EB),
                    onTap: () => context.push(Routes.adminStudentAdd),
                  ),
                ),
              if (canRecordPayments)
                Expanded(
                  child: _AdminDockTile(
                    icon: Icons.payments_rounded,
                    label: l10n?.collectFee ?? 'Collect Fee',
                    color: const Color(0xFF059669),
                    onTap: () => _showRecordPaymentPicker(context),
                  ),
                ),
              Expanded(
                child: _AdminDockTile(
                  icon: Icons.chair_rounded,
                  label: l10n?.seatRadar ?? 'Seat Radar',
                  color: const Color(0xFF7C3AED),
                  onTap: () => context.go(Routes.adminSeats),
                ),
              ),
              Expanded(
                child: _AdminDockTile(
                  icon: Icons.campaign_rounded,
                  label: l10n?.announceLabel ?? 'Announce',
                  color: const Color(0xFFD97706),
                  onTap: () => context.push(Routes.adminAnnouncements),
                ),
              ),
            ];
            return Row(
              children: [
                for (int i = 0; i < tiles.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  tiles[i],
                ],
              ],
            );
          },
        ),
        const SizedBox(height: 10),
        // Secondary Utilities Ribbon
        Row(
          children: [
            Expanded(
              child: _buildUtilityChip(
                context: context,
                theme: theme,
                icon: Icons.qr_code_scanner_rounded,
                label: 'Scan QR',
                onTap: () => context.push(Routes.adminQrScanner),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildUtilityChip(
                context: context,
                theme: theme,
                icon: Icons.qr_code_2_rounded,
                label: 'Share QR',
                onTap: () {
                  final currentLib = ref.read(currentLibraryProvider).value;
                  final libId = ref.read(currentLibraryIdProvider);
                  if (libId != null && libId.isNotEmpty) {
                    showDialog(
                      context: context,
                      builder: (_) => ShareQrDialog(
                        libraryId: libId,
                        libraryName: currentLib?.name ?? 'Study Library',
                        address: currentLib?.address,
                      ),
                    );
                  }
                },
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildUtilityChip(
                context: context,
                theme: theme,
                icon: Icons.alarm_rounded,
                label: '$renewalsDue Renewals',
                color: renewalsDue > 0 ? const Color(0xFFEA580C) : null,
                isPulsing: renewalsDue > 0,
                onTap: () => context.go(Uri(path: Routes.adminStudents, queryParameters: {'filter': 'Due Soon'}).toString()),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildUtilityChip({
    required BuildContext context,
    required ThemeData theme,
    required IconData icon,
    required String label,
    Color? color,
    required VoidCallback onTap,
    bool isPulsing = false,
  }) {
    final isDark = theme.brightness == Brightness.dark;
    final effColor = color ?? (isDark ? Colors.white70 : const Color(0xFF475569));

    final chipContent = Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      decoration: BoxDecoration(
        color: isPulsing
            ? effColor.withValues(alpha: 0.12)
            : (isDark ? Colors.white.withValues(alpha: 0.05) : const Color(0xFFF1F5F9)),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isPulsing
              ? effColor.withValues(alpha: 0.6)
              : (isDark ? Colors.white10 : const Color(0xFFE2E8F0)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 14, color: effColor),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isPulsing ? FontWeight.w800 : FontWeight.bold,
                color: effColor,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (isPulsing) ...[
            const SizedBox(width: 4),
            LiveRadarDot(color: effColor, size: 4.5),
          ],
        ],
      ),
    );

    if (isPulsing) {
      return PulsingGlowContainer(
        isPulsing: true,
        glowColor: effColor,
        borderRadius: BorderRadius.circular(10),
        padding: EdgeInsets.zero,
        onTap: onTap,
        child: chipContent,
      );
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: chipContent,
    );
  }

  Widget _buildTodaysBirthdaysCard({
    required BuildContext context,
    required ThemeData theme,
    required List<StudentModel> students,
  }) {
    final now = DateTime.now();
    final birthdayScholars = students.where((s) {
      if (s.dob == null) return false;
      if (s.membershipStatus == MembershipStatus.archived) return false;
      return s.dob!.month == now.month && s.dob!.day == now.day;
    }).toList();

    if (birthdayScholars.isEmpty) return const SizedBox.shrink();

    final isDark = theme.brightness == Brightness.dark;
    final lib = ref.watch(currentLibraryProvider).value;
    final libName = (lib?.name.isNotEmpty == true)
        ? lib!.name
        : RuntimeTenantResolver.effectiveAppName;
    final defaultLang = lib?.templateLanguage ?? 'mr';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [const Color(0xFF451A03), const Color(0xFF292524)]
              : [const Color(0xFFFFFBEB), const Color(0xFFFEF3C7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDark ? const Color(0xFFD97706).withValues(alpha: 0.45) : const Color(0xFFF59E0B).withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('🎂', style: TextStyle(fontSize: 20)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Today's Birthdays (${birthdayScholars.length})",
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: isDark ? const Color(0xFFFDE68A) : const Color(0xFF92400E),
                  ),
                ),
              ),
              if (birthdayScholars.length > 1)
                FilledButton.tonalIcon(
                  style: FilledButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    backgroundColor: const Color(0xFF16A34A).withValues(alpha: 0.14),
                    foregroundColor: const Color(0xFF15803D),
                  ),
                  onPressed: () async {
                    final customTpl = lib?.customTemplateFor('birthday_wish', defaultLang);
                    for (final bStudent in birthdayScholars) {
                      if (bStudent.phone.trim().isEmpty || !mounted) continue;
                      final bDesk = (bStudent.seatId != null && bStudent.seatId!.isNotEmpty)
                          ? SeatHelper.formatDeskLabel(seatId: bStudent.seatId)
                          : 'No Desk';
                      await ref.read(whatsappServiceProvider).sendBirthdayWish(
                            phone: bStudent.phone,
                            studentName: bStudent.name,
                            libraryName: libName,
                            seatLabel: bDesk,
                            language: defaultLang,
                            customTemplate: customTpl,
                          );
                    }
                  },
                  icon: const Icon(Icons.send_rounded, size: 13),
                  label: const Text('Wish All', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                )
              else
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF59E0B).withValues(alpha: isDark ? 0.25 : 0.18),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '1-Tap Wish',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: isDark ? const Color(0xFFFDE68A) : const Color(0xFFB45309),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          ...birthdayScholars.map((s) {
            final deskLabel = (s.seatId != null && s.seatId!.isNotEmpty)
                ? SeatHelper.formatDeskLabel(seatId: s.seatId)
                : 'No Desk';
            return Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () => context.push('/admin/students/${s.id}', extra: s),
                      borderRadius: BorderRadius.circular(8),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13.5,
                                color: isDark ? Colors.white : const Color(0xFF451A03),
                              ),
                            ),
                            Text(
                              deskLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11.5,
                                color: isDark ? Colors.amber.shade200 : const Color(0xFF92400E),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.icon(
                    onPressed: () {
                      ref.read(whatsappServiceProvider).sendBirthdayWish(
                            phone: s.phone,
                            studentName: s.name,
                            libraryName: libName,
                            seatLabel: deskLabel,
                            language: defaultLang,
                            customTemplate: lib?.customTemplateFor('birthday_wish', defaultLang),
                            context: context,
                          );
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF16A34A),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      minimumSize: const Size(0, 34),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    icon: const Icon(Icons.cake_rounded, size: 15),
                    label: const Text('Wish', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildRenewalForecastAndInboxCard({
    required BuildContext context,
    required ThemeData theme,
    required List<StudentModel> students,
    required bool canViewRevenue,
  }) {
    final isDark = theme.brightness == Brightness.dark;
    final plans = ref.watch(plansStreamProvider).value ?? [];
    final planById = {for (final p in plans) p.id: p};
    final graceSettings = ref.watch(gracePeriodSettingsStreamProvider).value;
    final now = DateTime.now();
    final todayMid = DateTime(now.year, now.month, now.day);
    final fmt = NumberFormat('#,##0', 'en_IN');

    int count7d = 0;
    double rev7d = 0;
    int count30d = 0;
    double rev30d = 0;
    int graceCount = 0;
    int dueCount = 0;
    int uniqueGraceOrDueCount = 0;
    double dueTotal = 0;

    for (final s in students) {
      if (s.deletedAt != null) continue;
      final graceDays = AppDateUtils.resolveGraceDays(graceSettings, planId: s.planId);
      final eff = s.effectiveStatusWithGrace(graceDays);
      if (eff == MembershipStatus.archived || eff == MembershipStatus.blocked) continue;

      final fee = s.customPlanFee ?? planById[s.planId]?.price ?? 0;
      final hasDue = (s.pendingDueBalance ?? 0) > 0;
      final isGrace = eff == MembershipStatus.grace;
      if (hasDue) {
        dueCount++;
        dueTotal += s.pendingDueBalance!;
      }
      if (isGrace) {
        graceCount++;
      }
      if (hasDue || isGrace) {
        uniqueGraceOrDueCount++;
      }

      final end = s.planEndDate;
      if (end != null && eff == MembershipStatus.active) {
        final daysLeft = DateTime(end.year, end.month, end.day).difference(todayMid).inDays;
        if (daysLeft >= 0 && daysLeft <= 7) {
          count7d++;
          rev7d += fee;
        }
        if (daysLeft >= 0 && daysLeft <= 30) {
          count30d++;
          rev30d += fee;
        }
      }
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.35 : 0.6),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.16 : 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Cozy3DIconBadge(
                icon: Icons.auto_graph_rounded,
                color: Color(0xFF0EA5E9),
                size: 36,
                iconSize: 18,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '30-Day Renewal Forecast & Action Inbox',
                      style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    Text(
                      'Upcoming renewals, pending dues & grace alerts',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _forecastTile(
                  theme: theme,
                  label: 'Next 7 Days',
                  count: '$count7d',
                  sub: canViewRevenue ? '₹${fmt.format(rev7d)}' : 'Renewals',
                  color: const Color(0xFFEA580C),
                  onTap: () => context.go('${Routes.adminStudents}?filter=due_soon'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _forecastTile(
                  theme: theme,
                  label: 'Next 30 Days',
                  count: '$count30d',
                  sub: canViewRevenue ? '₹${fmt.format(rev30d)}' : 'Renewals',
                  color: const Color(0xFF0284C7),
                  onTap: () => context.go('${Routes.adminStudents}?filter=active'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _forecastTile(
                  theme: theme,
                  label: 'Grace / Dues',
                  count: '$uniqueGraceOrDueCount',
                  sub: canViewRevenue && dueTotal > 0 ? '₹${fmt.format(dueTotal)} due' : '$graceCount grace',
                  color: const Color(0xFFDC2626),
                  onTap: () => context.go('${Routes.adminStudents}?filter=${dueCount > 0 ? 'has_dues' : 'grace'}'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (count7d == 0 && dueCount == 0 && graceCount == 0)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              decoration: BoxDecoration(
                color: const Color(0xFF10B981).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFF10B981).withValues(alpha: 0.3)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.check_circle_rounded, color: Color(0xFF059669), size: 17),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'All Caught Up — Zero urgent renewals or pending dues right now.',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF065F46)),
                    ),
                  ),
                ],
              ),
            )
          else ...[
            if (count7d > 0)
              _inboxActionRow(
                icon: Icons.event_repeat_rounded,
                color: const Color(0xFFEA580C),
                text: '$count7d membership${count7d == 1 ? '' : 's'} expiring in 7 days${canViewRevenue ? ' (₹${fmt.format(rev7d)})' : ''}',
                onTap: () => context.go('${Routes.adminStudents}?filter=due_soon'),
              ),
            if (dueCount > 0)
              _inboxActionRow(
                icon: Icons.currency_rupee_rounded,
                color: const Color(0xFFDC2626),
                text: '$dueCount student${dueCount == 1 ? '' : 's'} with pending dues${canViewRevenue ? ' (₹${fmt.format(dueTotal)})' : ''}',
                onTap: () => context.go('${Routes.adminStudents}?filter=has_dues'),
              ),
            if (graceCount > 0)
              _inboxActionRow(
                icon: Icons.hourglass_bottom_rounded,
                color: const Color(0xFFD97706),
                text: '$graceCount student${graceCount == 1 ? '' : 's'} currently in grace period',
                onTap: () => context.go('${Routes.adminStudents}?filter=grace'),
              ),
          ],
        ],
      ),
    );
  }

  Widget _forecastTile({
    required ThemeData theme,
    required String label,
    required String count,
    required String sub,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.25)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: theme.colorScheme.onSurfaceVariant)),
            const SizedBox(height: 2),
            Text(count, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: color)),
            Text(sub, style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: color.withValues(alpha: 0.85)), maxLines: 1, overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }

  Widget _inboxActionRow({
    required IconData icon,
    required Color color,
    required String text,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.07),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 8),
              Expanded(
                child: Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
              ),
              Icon(Icons.chevron_right_rounded, size: 18, color: color),
            ],
          ),
        ),
      ),
    );
  }
}

class _AdminDockTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _AdminDockTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: isDark ? 0.15 : 0.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withValues(alpha: isDark ? 0.35 : 0.2)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Cozy3DIconBadge(
              icon: icon,
              color: color,
              size: 38,
              iconSize: 19,
            ),
            const SizedBox(height: 7),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 11,
                color: isDark ? Colors.white : color,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildRingLegendDot(Color color, String label, bool isDark) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
      ),
      const SizedBox(width: 5),
      Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: isDark ? Colors.white70 : const Color(0xFF475569),
        ),
      ),
    ],
  );
}

class _LiveOccupancyRingPainter extends CustomPainter {
  final int occupied;
  final int available;
  final int reserved;
  final int total;
  final double progress;
  final double strokeWidth;
  final Color trackColor;
  final Color occupiedColor;
  final Color reservedColor;
  final Color availableColor;

  const _LiveOccupancyRingPainter({
    required this.occupied,
    required this.available,
    required this.reserved,
    required this.total,
    required this.progress,
    required this.strokeWidth,
    required this.trackColor,
    required this.occupiedColor,
    required this.reservedColor,
    required this.availableColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.shortestSide - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    // Background track
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    if (total <= 0) return;

    const double startBase = -1.5707963267948966; // -pi / 2 (12 o'clock)
    const double fullCircle = 6.283185307179586; // 2 * pi
    final double sweepLimit = fullCircle * progress.clamp(0.0, 1.0);

    final segments = <(int, Color)>[
      (occupied, occupiedColor),
      (reserved, reservedColor),
      (available, availableColor),
    ];

    double drawnAngle = 0.0;
    for (final (count, color) in segments) {
      if (count <= 0) continue;
      final segAngle = (count / total) * fullCircle;
      final visibleSweep = (drawnAngle + segAngle <= sweepLimit)
          ? segAngle
          : (sweepLimit - drawnAngle).clamp(0.0, segAngle);

      if (visibleSweep > 0.005) {
        final paint = Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.butt;
        canvas.drawArc(rect, startBase + drawnAngle, visibleSweep, false, paint);
      }
      drawnAngle += segAngle;
      if (drawnAngle >= sweepLimit) break;
    }
  }

  @override
  bool shouldRepaint(covariant _LiveOccupancyRingPainter oldDelegate) {
    return oldDelegate.occupied != occupied ||
        oldDelegate.available != available ||
        oldDelegate.reserved != reserved ||
        oldDelegate.total != total ||
        oldDelegate.progress != progress ||
        oldDelegate.trackColor != trackColor;
  }
}

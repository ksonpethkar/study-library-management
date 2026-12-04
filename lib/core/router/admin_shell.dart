import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'app_router.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:study_library/features/dashboard/presentation/widgets/quick_action_studio_sheet.dart';

import 'package:study_library/services/inactivity_lock_service.dart';
import 'package:study_library/services/biometric_service.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/core/utils/app_haptics.dart';
import 'package:study_library/core/utils/secure_screen_mixin.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/features/requests/presentation/providers/request_providers.dart';
import 'package:study_library/models/app_notification_model.dart';
import 'package:study_library/services/app_notification_service.dart';
import 'package:study_library/services/in_app_notification_toast.dart';
import 'package:study_library/services/notification_service.dart';
import 'package:study_library/services/quick_actions_service.dart';
import 'package:study_library/features/students/presentation/providers/student_providers.dart';
import 'package:study_library/features/seats/presentation/providers/seat_providers.dart';
import 'package:study_library/features/plans/presentation/providers/plan_providers.dart';
import 'package:study_library/features/settings/presentation/providers/settings_provider.dart';
import 'package:study_library/services/backup_service.dart';
import 'package:study_library/core/widgets/pulsing_glow_container.dart';
import 'package:study_library/core/widgets/cozy_3d_icon_badge.dart';

/// Stream provider for pending request count shown in the bottom nav badge.
final _pendingCountProvider = StreamProvider.autoDispose<int>((ref) {
  final libraryId = ref.watch(currentLibraryIdProvider);
  if (libraryId == null || libraryId.isEmpty) return Stream.value(0).asBroadcastStream();
  return FirebaseFirestore.instance
      .collection('libraries')
      .doc(libraryId)
      .collection('requests')
      .where('status', whereIn: ['pending', 'desk_payment_pending', 'payment_pending'])
      .snapshots()
      .handleError((_) {})
      .map((snap) => snap.docs.length);
});

/// Admin shell with PopScope exit-app dialog so back never closes the app silently.
class AdminShell extends ConsumerStatefulWidget {
  final Widget? child;
  final StatefulNavigationShell? navigationShell;
  const AdminShell({super.key, this.child, this.navigationShell});

  @override
  ConsumerState<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends ConsumerState<AdminShell> with WidgetsBindingObserver {
  DateTime? _shellStartTime;
  DateTime? _lastBackPressTime;
  final Set<String> _seenNotificationIds = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Guarantee Admin Portal is NEVER screenshot-locked (protection applies to Student Portal only)
    applyNativeSecureFlag(false);
    QuickActionsService.initializeForAdmin(context, (shortcut) {
      if (!mounted) return;
      switch (shortcut) {
        case 'add_student':
          context.push(Routes.adminStudentAdd);
          break;
        case 'record_payment':
          context.push(Routes.adminStudents);
          break;
        case 'scan_qr':
          context.push(Routes.adminQrScanner);
          break;
        case 'announcements':
          context.push(Routes.adminAnnouncements);
          break;
      }
    });
    InactivityLockService.initialize(
      onLock: () async {
        if (!mounted) return;
        try {
          final uri = GoRouterState.of(context).uri.toString();
          if (uri.isNotEmpty && !uri.contains(Routes.biometricLock) && !uri.contains(Routes.login)) {
            final prefs = await SharedPreferences.getInstance();
            await prefs.setString('last_active_route', uri);
          }
        } catch (_) {}
        if (mounted) context.push(Routes.biometricLock);
      },
      checkLockEnabled: () => BiometricService.isLockEnabled(isAdmin: true),
    );

    // Automated rolling daily cloud backup snapshot check
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final libId = ref.read(currentLibraryIdProvider);
      if (libId != null && libId.isNotEmpty) {
        ref.read(backupServiceProvider).checkAndRunRollingBackup(libId);
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    InactivityLockService.onAppLifecycleStateChanged(state);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  bool _isMainTab(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    return location == Routes.adminHome ||
        location == Routes.adminSeats ||
        location == Routes.adminStudents ||
        location == Routes.adminMore;
  }

  int _getSelectedIndex(BuildContext context) {
    if (widget.navigationShell != null) {
      return widget.navigationShell!.currentIndex;
    }
    final location = GoRouterState.of(context).uri.path;
    if (location == Routes.adminSeats) return 1;
    if (location == Routes.adminStudents) return 2;
    if (location == Routes.adminMore) return 3;
    return 0;
  }

  void _onItemTapped(BuildContext context, int index) {
    if (widget.navigationShell != null) {
      widget.navigationShell!.goBranch(
        index,
        initialLocation: index == widget.navigationShell!.currentIndex,
      );
      return;
    }
    switch (index) {
      case 0: context.go(Routes.adminHome); break;
      case 1: context.go(Routes.adminSeats); break;
      case 2: context.go(Routes.adminStudents); break;
      case 3: context.go(Routes.adminMore); break;
    }
  }

  void _showQuickActions(BuildContext context) {
    QuickActionStudioSheet.show(context, ref);
  }

  Widget _badgedIcon(IconData icon, int count, {bool selected = false}) {
    final baseIcon = Icon(selected
        ? (icon == Icons.more_horiz_outlined ? Icons.more_horiz_rounded : icon)
        : icon);
    if (count <= 0) return baseIcon;

    return Badge(
      isLabelVisible: true,
      backgroundColor: const Color(0xFFEA580C),
      label: Text(
        count > 99 ? '99+' : '$count',
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          baseIcon,
          Positioned(
            top: -2,
            right: -3,
            child: IgnorePointer(
              child: LiveRadarDot(
                color: const Color(0xFFEA580C),
                size: 5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMainTab = _isMainTab(context);
    final currentIndex = _getSelectedIndex(context);
    final reqCounts = ref.watch(requestModuleCountsProvider);
    final pendingCount = reqCounts.totalActionableItems > 0
        ? reqCounts.totalActionableItems
        : (ref.watch(_pendingCountProvider).value ?? 0);

    final libraryId = ref.watch(currentLibraryIdProvider);

    // Pre-warm core datasets for 0ms instant tab switching (Seats, Students, Plans, Settings)
    ref.watch(studentsStreamProvider);
    ref.watch(sectionsProvider);
    ref.watch(plansStreamProvider);
    ref.watch(idCardTemplateStreamProvider);
    ref.listen<AsyncValue<List<AppNotificationModel>>>(
      adminNotificationsStreamProvider,
      (previous, next) {
        final notifications = next.value;
        if (notifications == null || notifications.isEmpty) return;

        final now = DateTime.now();
        _shellStartTime ??= now;

        if (previous == null || previous.isLoading || previous.value == null) {
          _seenNotificationIds.addAll(notifications.map((n) => n.id));
          return;
        }

        for (final notif in notifications) {
          if (!_seenNotificationIds.contains(notif.id)) {
            _seenNotificationIds.add(notif.id);
            if (!notif.read &&
                notif.createdAt.isAfter(_shellStartTime!.subtract(const Duration(minutes: 2)))) {
              if (context.mounted && libraryId != null && libraryId.isNotEmpty) {
                InAppNotificationToast.show(
                  context,
                  notification: notif,
                  libraryId: libraryId,
                );
                NotificationService.showNotification(
                  title: notif.title,
                  body: notif.body,
                  payload: notif.actionRoute,
                );
              }
              break;
            }
          }
        }
      },
    );

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final currentIndex = _getSelectedIndex(context);
        if (currentIndex != 0) {
          // Layer 2: On secondary tabs (Seats, Students, More), return to Admin Home tab
          _onItemTapped(context, 0);
          return;
        }

        // Layer 3: Already on Home tab: double-tap back to exit with 2-second timeout (Leading app standard)
        final now = DateTime.now();
        final last = _lastBackPressTime;
        if (last == null || now.difference(last) > const Duration(seconds: 2)) {
          _lastBackPressTime = now;
          if (context.mounted) {
            ScaffoldMessenger.of(context).removeCurrentSnackBar();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Press back again to exit'),
                duration: Duration(seconds: 2),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
          return;
        }

        // Second press within 2 seconds: close app cleanly
        if (context.mounted) {
          await SystemNavigator.pop();
        }
      },
      child: CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.keyK, control: true): () => _openCommandPalette(context),
          const SingleActivator(LogicalKeyboardKey.keyK, meta: true): () => _openCommandPalette(context),
        },
        child: Focus(
          autofocus: false,
          child: Builder(
            builder: (context) {
              final isDesktop = MediaQuery.of(context).size.width >= 900;
              final showRail = isMainTab && isDesktop;
              final bodyContent = Listener(
                onPointerDown: (_) => InactivityLockService.recordInteraction(),
                child: widget.navigationShell ?? widget.child ?? const SizedBox.shrink(),
              );

              return Scaffold(
                extendBody: false,
                body: showRail
                    ? Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.surface,
                              border: Border(
                                right: BorderSide(
                                  color: Theme.of(context).dividerColor.withValues(alpha: 0.25),
                                ),
                              ),
                            ),
                            child: NavigationRail(
                              selectedIndex: currentIndex,
                              labelType: NavigationRailLabelType.all,
                              backgroundColor: Colors.transparent,
                              leading: Padding(
                                padding: const EdgeInsets.only(top: 10, bottom: 12),
                                child: Column(
                                  children: [
                                    InkWell(
                                      onTap: () => _showQuickActions(context),
                                      borderRadius: BorderRadius.circular(14),
                                      child: Cozy3DIconBadge(
                                        icon: Icons.add_rounded,
                                        color: Theme.of(context).colorScheme.primary,
                                        size: 44,
                                        iconSize: 22,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    IconButton(
                                      tooltip: 'Quick Command (Ctrl+K)',
                                      padding: EdgeInsets.zero,
                                      icon: const Cozy3DIconBadge(
                                        icon: Icons.search_rounded,
                                        color: Color(0xFF0EA5E9),
                                        size: 36,
                                        iconSize: 18,
                                        tapStyle: CozyIconTapStyle.pulse,
                                      ),
                                      onPressed: () => _openCommandPalette(context),
                                    ),
                                  ],
                                ),
                              ),
                              onDestinationSelected: (index) {
                                AppHaptics.light();
                                _onItemTapped(context, index);
                              },
                              destinations: [
                                NavigationRailDestination(
                                  icon: Cozy3DIconBadge(
                                    icon: Icons.home_rounded,
                                    color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.55),
                                    size: 28,
                                    iconSize: 15,
                                  ),
                                  selectedIcon: Cozy3DIconBadge(
                                    icon: Icons.home_rounded,
                                    color: Theme.of(context).colorScheme.primary,
                                    size: 34,
                                    iconSize: 18,
                                  ),
                                  label: Text(AppLocalizations.of(context)?.navHome ?? 'Home'),
                                ),
                                NavigationRailDestination(
                                  icon: Cozy3DIconBadge(
                                    icon: Icons.event_seat_rounded,
                                    color: const Color(0xFF059669).withValues(alpha: 0.55),
                                    size: 28,
                                    iconSize: 15,
                                  ),
                                  selectedIcon: const Cozy3DIconBadge(
                                    icon: Icons.event_seat_rounded,
                                    color: Color(0xFF059669),
                                    size: 34,
                                    iconSize: 18,
                                  ),
                                  label: Text(AppLocalizations.of(context)?.navSeats ?? 'Seats'),
                                ),
                                NavigationRailDestination(
                                  icon: Cozy3DIconBadge(
                                    icon: Icons.people_rounded,
                                    color: const Color(0xFF2563EB).withValues(alpha: 0.55),
                                    size: 28,
                                    iconSize: 15,
                                  ),
                                  selectedIcon: const Cozy3DIconBadge(
                                    icon: Icons.people_rounded,
                                    color: Color(0xFF2563EB),
                                    size: 34,
                                    iconSize: 18,
                                  ),
                                  label: Text(AppLocalizations.of(context)?.navStudents ?? 'Students'),
                                ),
                                NavigationRailDestination(
                                  icon: _badgedIcon(Icons.more_horiz_outlined, pendingCount),
                                  selectedIcon: _badgedIcon(Icons.more_horiz_rounded, pendingCount, selected: true),
                                  label: Text(AppLocalizations.of(context)?.navMore ?? 'More'),
                                ),
                              ],
                            ),
                          ),
                          Expanded(child: bodyContent),
                        ],
                      )
                    : bodyContent,
                floatingActionButton: (isMainTab && currentIndex == 0 && !isDesktop)
                    ? FloatingActionButton(
                        heroTag: 'admin_fab',
                        onPressed: () {
                          AppHaptics.medium();
                          _showQuickActions(context);
                        },
                        child: const Icon(Icons.add_rounded),
                      )
                    : null,
                floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
                bottomNavigationBar: (isMainTab && !showRail)
                    ? DecoratedBox(
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surface,
                          border: Border(
                            top: BorderSide(
                              color: Theme.of(context).dividerColor.withValues(alpha: 0.2),
                              width: 0.5,
                            ),
                          ),
                        ),
                        child: NavigationBar(
                          backgroundColor: Colors.transparent,
                          surfaceTintColor: Colors.transparent,
                          selectedIndex: currentIndex,
                          onDestinationSelected: (index) {
                            AppHaptics.light();
                            _onItemTapped(context, index);
                          },
                          destinations: [
                            NavigationDestination(
                              icon: Cozy3DIconBadge(
                                icon: Icons.home_rounded,
                                color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.55),
                                size: 28,
                                iconSize: 15,
                              ),
                              selectedIcon: Cozy3DIconBadge(
                                icon: Icons.home_rounded,
                                color: Theme.of(context).colorScheme.primary,
                                size: 32,
                                iconSize: 18,
                              ),
                              label: AppLocalizations.of(context)?.navHome ?? 'Home',
                            ),
                            NavigationDestination(
                              icon: Cozy3DIconBadge(
                                icon: Icons.event_seat_rounded,
                                color: const Color(0xFF059669).withValues(alpha: 0.55),
                                size: 28,
                                iconSize: 15,
                              ),
                              selectedIcon: const Cozy3DIconBadge(
                                icon: Icons.event_seat_rounded,
                                color: Color(0xFF059669),
                                size: 32,
                                iconSize: 18,
                              ),
                              label: AppLocalizations.of(context)?.navSeats ?? 'Seats',
                            ),
                            NavigationDestination(
                              icon: Cozy3DIconBadge(
                                icon: Icons.people_rounded,
                                color: const Color(0xFF2563EB).withValues(alpha: 0.55),
                                size: 28,
                                iconSize: 15,
                              ),
                              selectedIcon: const Cozy3DIconBadge(
                                icon: Icons.people_rounded,
                                color: Color(0xFF2563EB),
                                size: 32,
                                iconSize: 18,
                              ),
                              label: AppLocalizations.of(context)?.navStudents ?? 'Students',
                            ),
                            NavigationDestination(
                              icon: _badgedIcon(Icons.more_horiz_outlined, pendingCount),
                              selectedIcon: _badgedIcon(Icons.more_horiz_rounded, pendingCount, selected: true),
                              label: AppLocalizations.of(context)?.navMore ?? 'More',
                            ),
                          ],
                        ),
                      )
                    : null,
              );
            },
          ),
        ),
      ),
    );
  }

  void _openCommandPalette(BuildContext context) {
    final students = ref.read(studentsStreamProvider).value ?? const [];
    final quickActions = <({String label, String sub, IconData icon, String route})>[
      (label: 'Add Student', sub: 'Enroll new student & assign desk', icon: Icons.person_add_alt_1_rounded, route: Routes.adminStudentAdd),
      (label: 'Pending Requests', sub: 'Admissions, renewals & seat changes', icon: Icons.inbox_rounded, route: Routes.adminRequests),
      (label: 'Audit Trail & Activity Log', sub: 'Track all staff & system actions', icon: Icons.fact_check_outlined, route: Routes.adminAuditLog),
      (label: 'Membership Plans', sub: 'Edit plans, pricing & discounts', icon: Icons.card_membership_rounded, route: Routes.adminPlans),
      (label: 'Expenses Ledger', sub: 'Record & review facility expenses', icon: Icons.receipt_long_rounded, route: Routes.adminExpenses),
      (label: 'Backup & Restore', sub: 'Export JSON or restore snapshots', icon: Icons.cloud_sync_rounded, route: Routes.adminBackup),
      (label: 'Settings', sub: 'Library, security, ID card & receipt setup', icon: Icons.settings_rounded, route: Routes.adminSettings),
    ];

    String query = '';
    showDialog(
      context: context,
      builder: (dlgCtx) => StatefulBuilder(
        builder: (ctx, setDlgState) {
          final q = query.trim().toLowerCase();
          final matchedStudents = q.isEmpty
              ? students.take(4).toList()
              : students
                  .where((s) =>
                      s.name.toLowerCase().contains(q) ||
                      s.phone.toLowerCase().contains(q) ||
                      (s.membershipNumber ?? '').toLowerCase().contains(q) ||
                      (s.seatId ?? '').toLowerCase().contains(q))
                  .take(6)
                  .toList();
          final matchedActions = q.isEmpty
              ? quickActions
              : quickActions
                  .where((a) =>
                      a.label.toLowerCase().contains(q) ||
                      a.sub.toLowerCase().contains(q))
                  .toList();

          return Dialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 540, maxHeight: 520),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 12, 8),
                    child: TextField(
                      autofocus: true,
                      decoration: InputDecoration(
                        hintText: 'Jump to student, desk, or admin action… (Ctrl+K)',
                        prefixIcon: const Icon(Icons.search_rounded),
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.close_rounded),
                          onPressed: () => Navigator.pop(dlgCtx),
                        ),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        isDense: true,
                      ),
                      onChanged: (v) => setDlgState(() => query = v),
                    ),
                  ),
                  const Divider(height: 1),
                  Flexible(
                    child: ListView(
                      shrinkWrap: true,
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      children: [
                        if (matchedStudents.isNotEmpty) ...[
                          const Padding(
                            padding: EdgeInsets.fromLTRB(16, 8, 16, 4),
                            child: Text('STUDENTS', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: Colors.grey)),
                          ),
                          ...matchedStudents.map((s) => ListTile(
                                dense: true,
                                leading: const Icon(Icons.person_outline_rounded, size: 20),
                                title: Text(s.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                                subtitle: Text('${s.membershipNumber ?? ""} • ${s.phone}${s.seatId != null && s.seatId!.isNotEmpty ? " • ${SeatHelper.formatDeskLabel(seatId: s.seatId)}" : ""}'),
                                onTap: () {
                                  Navigator.pop(dlgCtx);
                                  context.push('/admin/students/${s.id}', extra: s);
                                },
                              )),
                        ],
                        if (matchedActions.isNotEmpty) ...[
                          const Padding(
                            padding: EdgeInsets.fromLTRB(16, 8, 16, 4),
                            child: Text('QUICK ACTIONS', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: Colors.grey)),
                          ),
                          ...matchedActions.map((a) => ListTile(
                                dense: true,
                                leading: Icon(a.icon, size: 20),
                                title: Text(a.label, style: const TextStyle(fontWeight: FontWeight.w600)),
                                subtitle: Text(a.sub, style: const TextStyle(fontSize: 11.5)),
                                onTap: () {
                                  Navigator.pop(dlgCtx);
                                  context.push(a.route);
                                },
                              )),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'app_router.dart';
import 'package:study_library/features/search/presentation/screens/global_search_screen.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:study_library/features/dashboard/presentation/widgets/quick_action_studio_sheet.dart';

import 'package:study_library/services/inactivity_lock_service.dart';
import 'package:study_library/services/biometric_service.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/core/utils/app_haptics.dart';
import 'package:study_library/core/utils/secure_screen_mixin.dart';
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
import 'package:study_library/core/widgets/cozy_3d_icon_badge.dart';
import 'package:study_library/core/widgets/offline_status_banner.dart';
import 'package:study_library/core/widgets/subscription_gate_banner.dart';
import 'package:study_library/core/providers/saas_providers.dart';
import 'package:study_library/core/services/saas_license_service.dart';
import 'package:study_library/features/super_admin/data/saas_package_models.dart';
import 'package:study_library/core/sentinel/sentinel_service.dart';
import 'package:study_library/models/library_model.dart';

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
  bool _handlingForceLogout = false;
  bool _handlingPinReset = false;

  Future<void> _showSubmitRentUtrDialog(BuildContext context, LibraryModel lib) async {
    if (lib.lastProvisionalUnlockAt != null &&
        DateTime.now().difference(lib.lastProvisionalUnlockAt!).inDays < 30) {
      final daysLeft = 30 - DateTime.now().difference(lib.lastProvisionalUnlockAt!).inDays;
      showSaasGateSnack(
        context,
        '48h self-serve unlock already used this cycle. Try again in $daysLeft day(s) or contact support.',
      );
      return;
    }

    final utrCtrl = TextEditingController();
    final submitted = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Submit Rent UTR (48h Unlock)'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Enter your UPI / Bank UTR reference to get an immediate 48-hour provisional unlock while the operator verifies payment.',
              style: TextStyle(fontSize: 12.5),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: utrCtrl,
              decoration: const InputDecoration(
                labelText: 'UTR / Reference Number',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Unlock 48h')),
        ],
      ),
    );

    if (submitted == true && utrCtrl.text.trim().isNotEmpty) {
      final unlockUntil = DateTime.now().add(const Duration(hours: 48)).toIso8601String();
      try {
        await FirebaseFirestore.instance.collection('libraries').doc(lib.id).set({
          'pendingRentUtr': utrCtrl.text.trim(),
          'subscriptionStatus': 'active',
          'provisionalUnlockUntil': unlockUntil,
          'lastProvisionalUnlockAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('48-hour provisional unlock activated ✓'),
              backgroundColor: Color(0xFF059669),
            ),
          );
        }
      } catch (e) {
        if (context.mounted) showSaasGateSnack(context, 'Failed to submit UTR: $e');
      }
    }
    utrCtrl.dispose();
  }

  void _showTenantRenewSheet(
    BuildContext context,
    LibraryModel activeLib,
    SaasLicenseState license,
  ) {
    showModalBottomSheet<void>(
      useRootNavigator: true,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Subscription & Plan Details',
              style: Theme.of(ctx).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              SaasPackageCalculator.summarizeLibraryPack(activeLib),
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5),
            ),
            const SizedBox(height: 6),
            Text(
              license.message.isNotEmpty
                  ? license.message
                  : 'Status: ${license.level.name.toUpperCase()}',
              style: TextStyle(fontSize: 12.5, color: Theme.of(ctx).colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  Navigator.pop(ctx);
                  _showSubmitRentUtrDialog(context, activeLib);
                },
                icon: const Icon(Icons.qr_code_2_rounded),
                label: const Text('Submit Renewal UTR (48h Instant Unlock)'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _shellStartTime = DateTime.now();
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
    if (!TenantConfig.isDemoMode) {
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
    }

    // Automated rolling daily cloud backup snapshot check
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final libId = ref.read(currentLibraryIdProvider);
      if (libId != null && libId.isNotEmpty) {
        ref.read(backupServiceProvider).checkAndRunRollingBackup(libId);
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    InactivityLockService.onAppLifecycleStateChanged(state);
    if (state == AppLifecycleState.paused || state == AppLifecycleState.hidden || state == AppLifecycleState.detached) {
      SentinelService.instance.pauseMonitoring();
    } else if (state == AppLifecycleState.resumed) {
      SentinelService.instance.resumeMonitoring();
    }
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

    return Semantics(
      label: '$count pending alerts',
      child: Badge(
        isLabelVisible: true,
        backgroundColor: const Color(0xFFEA580C),
        label: Text(
          count > 99 ? '99+' : '$count',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10),
        ),
        child: baseIcon,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMainTab = _isMainTab(context);
    final currentIndex = _getSelectedIndex(context);
    final reqCounts = ref.watch(requestModuleCountsProvider);
    final pendingCount = reqCounts.totalActionableItems;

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
              final activeLib = ref.watch(currentLibraryProvider).value;
              final licenseState = ref.watch(saasLicenseProvider);
              final branches = ref.watch(ownedBranchesProvider).value ?? const <LibraryModel>[];

              // Honor remote forceLogoutAt triggered by Super-Admin (skip in public Demo sandbox)
              final sessionRefTime = FirebaseAuth.instance.currentUser?.metadata.lastSignInTime ?? _shellStartTime;
              if (!TenantConfig.isDemoMode &&
                  !_handlingForceLogout &&
                  activeLib?.forceLogoutAt != null &&
                  sessionRefTime != null &&
                  activeLib!.forceLogoutAt!.isAfter(sessionRefTime)) {
                _handlingForceLogout = true;
                WidgetsBinding.instance.addPostFrameCallback((_) async {
                  try {
                    await FirebaseAuth.instance.signOut().timeout(const Duration(seconds: 5), onTimeout: () {});
                  } catch (_) {}
                  if (context.mounted) context.go(Routes.login);
                });
              }

              // Honor remote resetOrgAdminPin triggered by Super-Admin (skip in public Demo sandbox)
              final secSettings = (!TenantConfig.isDemoMode && activeLib != null && activeLib.id.isNotEmpty)
                  ? ref.watch(adminSecuritySettingsStreamProvider(activeLib.id)).value
                  : null;
              if (!TenantConfig.isDemoMode &&
                  !_handlingPinReset &&
                  activeLib != null &&
                  secSettings?['requirePinReSetup'] == true) {
                _handlingPinReset = true;
                final libId = activeLib.id;
                WidgetsBinding.instance.addPostFrameCallback((_) async {
                  try {
                    await BiometricService.clearPin();
                    await BiometricService.setBiometricEnabled(false);
                    InactivityLockService.setLocked(false);
                    await FirebaseFirestore.instance
                        .collection('libraries')
                        .doc(libId)
                        .collection('settings')
                        .doc('security')
                        .set({
                      'requirePinReSetup': false,
                      'pinHash': FieldValue.delete(),
                      'biometricEnabled': false,
                      'updatedAt': FieldValue.serverTimestamp(),
                    }, SetOptions(merge: true));
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Platform Support reset your Admin PIN. You can set up a new PIN in Security Settings.'),
                          duration: Duration(seconds: 6),
                        ),
                      );
                    }
                  } catch (_) {} finally {
                    _handlingPinReset = false;
                  }
                });
              }

              final bodyContent = Listener(
                onPointerDown: (_) => InactivityLockService.recordInteraction(),
                child: SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                    const OfflineStatusBanner(),
                    if (activeLib != null && licenseState.level != SaasAccessLevel.active)
                      SubscriptionGateBanner(
                        license: licenseState,
                        onSubmitUtrTap: () => _showSubmitRentUtrDialog(context, activeLib),
                        onRenewTap: () => _showTenantRenewSheet(context, activeLib, licenseState),
                      ),
                    if (branches.length > 1)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
                        child: Row(
                          children: [
                            const Icon(Icons.account_tree_outlined, size: 16),
                            const SizedBox(width: 8),
                            const Text('Branch:', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                            const SizedBox(width: 8),
                            Expanded(
                              child: DropdownButton<String>(
                                isExpanded: true,
                                value: branches.any((b) => b.id == activeLib?.id)
                                    ? activeLib?.id
                                    : branches.first.id,
                                isDense: true,
                                underline: const SizedBox.shrink(),
                                items: branches
                                    .map((b) => DropdownMenuItem(
                                          value: b.id,
                                          child: Text(b.name.isNotEmpty ? b.name : b.id, overflow: TextOverflow.ellipsis),
                                        ))
                                    .toList(),
                                onChanged: (newLibId) {
                                  if (newLibId != null && newLibId.isNotEmpty) {
                                    ref.read(currentLibraryIdProvider.notifier).set(newLibId);
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    Expanded(
                      child: widget.navigationShell ?? widget.child ?? const SizedBox.shrink(),
                    ),
                  ],
                ),
                ),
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
                                    Semantics(
                                      button: true,
                                      label: 'Quick actions',
                                      child: InkWell(
                                        onTap: () {
                                          if (licenseState.isReadOnlyAdmin) {
                                            showSaasGateSnack(
                                              context,
                                              licenseState.message.isNotEmpty
                                                  ? licenseState.message
                                                  : 'Subscription suspended: Read-only mode active.',
                                            );
                                            return;
                                          }
                                          _showQuickActions(context);
                                        },
                                        borderRadius: BorderRadius.circular(14),
                                        child: ExcludeSemantics(
                                          child: Cozy3DIconBadge(
                                            icon: Icons.add_rounded,
                                            color: Theme.of(context).colorScheme.primary,
                                            size: 44,
                                            iconSize: 22,
                                          ),
                                        ),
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
                                  icon: ExcludeSemantics(
                                    child: Cozy3DIconBadge(
                                      icon: Icons.home_rounded,
                                      color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.55),
                                      size: 28,
                                      iconSize: 15,
                                    ),
                                  ),
                                  selectedIcon: ExcludeSemantics(
                                    child: Cozy3DIconBadge(
                                      icon: Icons.home_rounded,
                                      color: Theme.of(context).colorScheme.primary,
                                      size: 34,
                                      iconSize: 18,
                                    ),
                                  ),
                                  label: Text(AppLocalizations.of(context)?.navHome ?? 'Home'),
                                ),
                                NavigationRailDestination(
                                  icon: ExcludeSemantics(
                                    child: Cozy3DIconBadge(
                                      icon: Icons.event_seat_rounded,
                                      color: const Color(0xFF059669).withValues(alpha: 0.55),
                                      size: 28,
                                      iconSize: 15,
                                    ),
                                  ),
                                  selectedIcon: const ExcludeSemantics(
                                    child: Cozy3DIconBadge(
                                      icon: Icons.event_seat_rounded,
                                      color: Color(0xFF059669),
                                      size: 34,
                                      iconSize: 18,
                                    ),
                                  ),
                                  label: Text(AppLocalizations.of(context)?.navSeats ?? 'Seats'),
                                ),
                                NavigationRailDestination(
                                  icon: ExcludeSemantics(
                                    child: Cozy3DIconBadge(
                                      icon: Icons.people_rounded,
                                      color: const Color(0xFF2563EB).withValues(alpha: 0.55),
                                      size: 28,
                                      iconSize: 15,
                                    ),
                                  ),
                                  selectedIcon: const ExcludeSemantics(
                                    child: Cozy3DIconBadge(
                                      icon: Icons.people_rounded,
                                      color: Color(0xFF2563EB),
                                      size: 34,
                                      iconSize: 18,
                                    ),
                                  ),
                                  label: Text(AppLocalizations.of(context)?.navStudents ?? 'Students'),
                                ),
                                NavigationRailDestination(
                                  icon: ExcludeSemantics(
                                    child: _badgedIcon(Icons.more_horiz_outlined, pendingCount),
                                  ),
                                  selectedIcon: ExcludeSemantics(
                                    child: _badgedIcon(Icons.more_horiz_rounded, pendingCount, selected: true),
                                  ),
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
                    ? Semantics(
                        button: true,
                        label: 'Open quick actions menu',
                        child: FloatingActionButton(
                          heroTag: 'admin_fab',
                          tooltip: 'Quick Actions',
                          onPressed: () {
                            AppHaptics.medium();
                            if (ref.read(saasLicenseProvider).isReadOnlyAdmin) {
                              showSaasGateSnack(context, 'Subscription suspended: Admin is in Read-Only / CSV Export mode.');
                              return;
                            }
                            _showQuickActions(context);
                          },
                          child: const Icon(Icons.add_rounded),
                        ),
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
    showDialog(
      context: context,
      builder: (dlgCtx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620, maxHeight: 580),
          child: const GlobalSearchScreen(isDialog: true),
        ),
      ),
    );
  }
}

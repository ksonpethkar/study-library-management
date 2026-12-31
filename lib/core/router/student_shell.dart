import 'package:flutter/material.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:study_library/core/providers/saas_providers.dart';
import 'package:study_library/core/services/saas_license_service.dart';
import 'package:study_library/core/utils/app_haptics.dart';
import 'package:study_library/core/utils/secure_screen_mixin.dart';
import 'package:study_library/features/students/presentation/providers/student_providers.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/features/plans/presentation/providers/plan_providers.dart';
import 'package:study_library/features/settings/presentation/providers/settings_provider.dart';
import 'package:study_library/models/app_notification_model.dart';
import 'package:study_library/services/app_notification_service.dart';
import 'package:study_library/services/in_app_notification_toast.dart';
import 'package:study_library/services/notification_service.dart';
import 'package:study_library/services/quick_actions_service.dart';
import 'package:study_library/services/inactivity_lock_service.dart';
import 'package:study_library/services/biometric_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_router.dart';
import 'package:study_library/core/widgets/cozy_3d_icon_badge.dart';
import 'package:study_library/core/widgets/offline_status_banner.dart';
import 'package:study_library/l10n/app_localizations.dart';

/// Student shell with PopScope exit-app dialog so back never closes the app silently,
/// and live foreground in-app toast notification stream listener.
class StudentShell extends ConsumerStatefulWidget {
  final Widget child;
  const StudentShell({super.key, required this.child});

  @override
  ConsumerState<StudentShell> createState() => _StudentShellState();
}

class _StudentShellState extends ConsumerState<StudentShell> with WidgetsBindingObserver {
  DateTime? _shellStartTime;
  DateTime? _lastBackPressTime;
  bool _handlingForceLogout = false;
  final Set<String> _seenNotificationIds = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final libId = ref.read(currentLibraryIdProvider);
      if (libId != null && libId.isNotEmpty) {
        loadScreenshotProtectionFromFirestore(libId);
      }
    });
    QuickActionsService.initializeForStudent(context, (shortcut) {
      if (!mounted) return;
      switch (shortcut) {
        case 'my_membership':
          context.push(Routes.studentMembership);
          break;
        case 'my_id_card':
          context.push(Routes.studentIdCard);
          break;
        case 'my_receipts':
          context.go(Routes.studentReceipts);
          break;
        case 'renew_plan':
          context.push(Routes.studentRenew);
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
        checkLockEnabled: () {
          if (!mounted) return Future.value(false);
          final authUid = FirebaseAuth.instance.currentUser?.uid;
          final studentId = ref.read(currentStudentProvider).value?.id;
          final libraryId = ref.read(currentLibraryIdProvider);
          return BiometricService.isLockEnabled(
            isAdmin: false,
            authUid: authUid,
            userId: studentId,
            libraryId: libraryId,
            candidateIds: [
              if (studentId != null && studentId.isNotEmpty) studentId,
              if (authUid != null && authUid.isNotEmpty) authUid,
            ],
          );
        },
      );
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    InactivityLockService.onAppLifecycleStateChanged(state);
  }

  @override
  void dispose() {
    applyNativeSecureFlag(false);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  bool _isMainTab(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    return location == Routes.studentHome ||
        location == Routes.studentMembership ||
        location == Routes.studentReceipts ||
        location == Routes.studentProfile;
  }

  int _getSelectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    if (location == Routes.studentMembership) return 1;
    if (location == Routes.studentReceipts) return 2;
    if (location == Routes.studentProfile) return 3;
    return 0;
  }

  void _onItemTapped(BuildContext context, int index) {
    switch (index) {
      case 0: context.go(Routes.studentHome); break;
      case 1: context.go(Routes.studentMembership); break;
      case 2: context.go(Routes.studentReceipts); break;
      case 3: context.go(Routes.studentProfile); break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMainTab = _isMainTab(context);
    final libraryId = ref.watch(currentLibraryIdProvider);
    final student = ref.watch(currentStudentProvider).value;

    // Pre-warm plans & template settings for 0ms instant tab switching
    ref.watch(plansStreamProvider);
    ref.watch(idCardTemplateStreamProvider);

    // Real-time security/status fence: if Admin blocks, archives, or deletes this student,
    // immediately route back to StudentHomeScreen where the status gate is displayed.
    if (student != null &&
        (student.membershipStatus == MembershipStatus.blocked ||
            student.membershipStatus == MembershipStatus.archived ||
            student.deletedAt != null)) {
      final loc = GoRouterState.of(context).matchedLocation;
      if (loc != Routes.studentHome) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) context.go(Routes.studentHome);
        });
      }
    }
    final authUid = FirebaseAuth.instance.currentUser?.uid;
    final effectiveId = (student?.id != null && student!.id.isNotEmpty)
        ? student.id
        : authUid;

    // Listen to real-time student notifications for foreground floating toast
    if (effectiveId != null && effectiveId.isNotEmpty) {
      ref.listen<AsyncValue<List<AppNotificationModel>>>(
        studentNotificationsStreamProvider(effectiveId),
        (previous, next) {
          final notifications = next.value;
          if (notifications == null || notifications.isEmpty) return;

          final now = DateTime.now();
          _shellStartTime ??= now;

          if (previous == null || previous.isLoading || previous.value == null) {
            _seenNotificationIds.addAll(notifications.map((n) => n.id));
            final recentUnread = notifications
                .where((n) => !n.read && n.createdAt.isAfter(now.subtract(const Duration(hours: 24))))
                .toList();
            if (recentUnread.isNotEmpty && context.mounted && libraryId != null && libraryId.isNotEmpty) {
              final latest = recentUnread.first;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (!mounted) return;
                InAppNotificationToast.show(
                  context,
                  notification: latest,
                  libraryId: libraryId,
                );
              });
            }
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
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        if (!isMainTab) {
          if (context.canPop()) {
            context.pop();
          } else {
            context.go(Routes.studentHome);
          }
          return;
        }
        final currentIndex = _getSelectedIndex(context);
        if (currentIndex != 0) {
          // Layer 2: On secondary tabs (Membership, Receipts, Profile), return to Home tab
          _onItemTapped(context, 0);
          return;
        }

        // Layer 3: Already on Home tab: double-tap back to exit with 2-second timeout (Leading app standard)
        final now = DateTime.now();
        if (_lastBackPressTime == null || now.difference(_lastBackPressTime!) > const Duration(seconds: 2)) {
          _lastBackPressTime = now;
          if (context.mounted) {
            ScaffoldMessenger.of(context).removeCurrentSnackBar();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(AppLocalizations.of(context)?.pressBackAgainToExit ?? 'Press back again to exit'),
                duration: const Duration(seconds: 2),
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
      child: Scaffold(
        extendBody: false,
        body: Builder(
          builder: (context) {
            final activeLib = ref.watch(currentLibraryProvider).value;
            final licenseState = ref.watch(saasLicenseProvider);
            final sessionRefTime = FirebaseAuth.instance.currentUser?.metadata.lastSignInTime ?? _shellStartTime;
            if (!TenantConfig.isDemoMode &&
                !_handlingForceLogout &&
                activeLib?.forceLogoutAt != null &&
                sessionRefTime != null &&
                activeLib!.forceLogoutAt!.isAfter(sessionRefTime)) {
              _handlingForceLogout = true;
              WidgetsBinding.instance.addPostFrameCallback((_) async {
                try {
                  await ref.read(authRepositoryProvider).signOut().timeout(const Duration(seconds: 5), onTimeout: () {});
                } catch (_) {}
                if (context.mounted) context.go(Routes.login);
              });
            }
            return InactivityDetectorWrapper(
              child: Column(
                children: [
                  const OfflineStatusBanner(),
                  if (activeLib != null &&
                      !activeLib.isGrandfathered &&
                      licenseState.level == SaasAccessLevel.suspended)
                    MaterialBanner(
                      backgroundColor: Colors.amber.shade50,
                      leading: Icon(Icons.pause_circle_outline_rounded, color: Colors.amber.shade900),
                      content: Text(
                        'Library portal is temporarily paused. Please contact reception for assistance.',
                        style: TextStyle(color: Colors.amber.shade900, fontSize: 12.5, fontWeight: FontWeight.w600),
                      ),
                      actions: const [SizedBox.shrink()],
                    ),
                  Expanded(child: widget.child),
                ],
              ),
            );
          },
        ),
        bottomNavigationBar: isMainTab
            ? SafeArea(
                top: false,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    border: Border(
                      top: BorderSide(
                        color: Theme.of(context).dividerColor.withValues(alpha: 0.2),
                        width: 0.5,
                      ),
                    ),
                  ),
                  child: Semantics(
                    container: true,
                    label: 'Student bottom navigation bar',
                    child: NavigationBar(
                    backgroundColor: Colors.transparent,
                    surfaceTintColor: Colors.transparent,
                    selectedIndex: _getSelectedIndex(context),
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
                          icon: Icons.card_membership_rounded,
                          color: const Color(0xFF7C3AED).withValues(alpha: 0.55),
                          size: 28,
                          iconSize: 15,
                        ),
                        selectedIcon: const Cozy3DIconBadge(
                          icon: Icons.card_membership_rounded,
                          color: Color(0xFF7C3AED),
                          size: 32,
                          iconSize: 18,
                        ),
                        label: AppLocalizations.of(context)?.navMembership ?? 'Membership',
                      ),
                      NavigationDestination(
                        icon: Cozy3DIconBadge(
                          icon: Icons.receipt_long_rounded,
                          color: const Color(0xFF059669).withValues(alpha: 0.55),
                          size: 28,
                          iconSize: 15,
                        ),
                        selectedIcon: const Cozy3DIconBadge(
                          icon: Icons.receipt_long_rounded,
                          color: Color(0xFF059669),
                          size: 32,
                          iconSize: 18,
                        ),
                        label: AppLocalizations.of(context)?.navReceipts ?? 'Receipts',
                      ),
                      NavigationDestination(
                        icon: Cozy3DIconBadge(
                          icon: Icons.person_rounded,
                          color: const Color(0xFF2563EB).withValues(alpha: 0.55),
                          size: 28,
                          iconSize: 15,
                        ),
                        selectedIcon: const Cozy3DIconBadge(
                          icon: Icons.person_rounded,
                          color: Color(0xFF2563EB),
                          size: 32,
                          iconSize: 18,
                        ),
                        label: AppLocalizations.of(context)?.navProfile ?? 'Profile',
                      ),
                    ],
                    ),
                  ),
                ),
              )
            : null,
      ),
    );
  }
}

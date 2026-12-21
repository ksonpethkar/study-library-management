import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/core/providers/theme_provider.dart';
import 'package:study_library/core/providers/locale_provider.dart';
import 'package:study_library/core/widgets/language_picker_sheet.dart';
import 'package:study_library/core/widgets/cozy_3d_icon_badge.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:study_library/features/search/presentation/screens/global_search_screen.dart';
import 'package:study_library/features/dashboard/presentation/widgets/notification_center_sheet.dart';
import 'package:study_library/features/settings/presentation/screens/security_settings_dialog.dart';
import 'package:study_library/features/settings/presentation/widgets/typography_settings_sheet.dart';
import 'package:study_library/features/students/presentation/providers/student_providers.dart';
import 'package:study_library/features/seats/presentation/providers/seat_providers.dart';
import 'package:study_library/services/biometric_service.dart';
import 'package:study_library/services/inactivity_lock_service.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/services/badge_service.dart';
import 'package:study_library/services/quick_actions_service.dart';
import 'package:study_library/services/seat_widget_service.dart';

/// Modern, unified Quick Control Center bottom sheet.
/// Consolidates all header actions (Instant Lock, Theme, Sync, Search/Pass,
/// Typography, Notifications, and Security) into a single 1-tap thumb-friendly hub.
class QuickControlCenterSheet extends ConsumerWidget {
  final bool isStudent;
  final String libraryId;
  final String? studentId;
  final String? authUid;
  final int unreadNotificationsCount;
  final int pendingRequestsCount;
  final int renewalsDueCount;
  final int? totalBadgeCount;

  const QuickControlCenterSheet({
    super.key,
    required this.isStudent,
    required this.libraryId,
    this.studentId,
    this.authUid,
    this.unreadNotificationsCount = 0,
    this.pendingRequestsCount = 0,
    this.renewalsDueCount = 0,
    this.totalBadgeCount,
  });

  static Future<void> show(
    BuildContext context, {
    required bool isStudent,
    required String libraryId,
    String? studentId,
    String? authUid,
    int unreadNotificationsCount = 0,
    int pendingRequestsCount = 0,
    int renewalsDueCount = 0,
    int? totalBadgeCount,
  }) {
    HapticFeedback.lightImpact();
    return showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => QuickControlCenterSheet(
        isStudent: isStudent,
        libraryId: libraryId,
        studentId: studentId,
        authUid: authUid,
        unreadNotificationsCount: unreadNotificationsCount,
        pendingRequestsCount: pendingRequestsCount,
        renewalsDueCount: renewalsDueCount,
        totalBadgeCount: totalBadgeCount,
      ),
    );
  }

  static Future<void> triggerInstantLock(
    BuildContext context,
    WidgetRef ref, {
    required bool isStudent,
    String? studentId,
    String? authUid,
    String? libraryId,
  }) async {
    HapticFeedback.heavyImpact();

    final effectiveLibId = (libraryId != null && libraryId.isNotEmpty)
        ? libraryId
        : ref.read(currentLibraryIdProvider) ?? '';
    final uid = authUid;
    final effectiveAuthUid = (uid != null && uid.isNotEmpty)
        ? uid
        : FirebaseAuth.instance.currentUser?.uid;

    final isLockEnabled = await BiometricService.isLockEnabled(
      isAdmin: !isStudent,
      userId: studentId,
      authUid: effectiveAuthUid,
      libraryId: effectiveLibId,
    );

    final safeContext = rootNavigatorKey.currentContext ?? context;
    if (!safeContext.mounted) return;

    if (isLockEnabled) {
      try {
        final currentUri = GoRouterState.of(safeContext).uri.path;
        if (currentUri.isNotEmpty && currentUri != Routes.biometricLock) {
          SharedPreferences.getInstance().then((prefs) {
            prefs.setString('last_active_route', currentUri);
          }).catchError((_) {});
        }
      } catch (_) {}

      InactivityLockService.setLocked(true);
      safeContext.push(Routes.biometricLock);
    } else {
      _showPinSetupPrompt(
        safeContext,
        isStudent: isStudent,
        effectiveAuthUid: effectiveAuthUid,
        studentId: studentId,
        effectiveLibId: effectiveLibId,
      );
    }
  }

  static void _showPinSetupPrompt(
    BuildContext context, {
    required bool isStudent,
    String? effectiveAuthUid,
    String? studentId,
    required String effectiveLibId,
  }) {
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.lock_outline_rounded, color: Color(0xFFEF4444), size: 26),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Set Up Quick App Lock',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        content: Text(
          isStudent
              ? 'Your student account does not have a 4-digit PIN configured yet. Set up a PIN or Fingerprint to lock your screen with 1 tap anytime.'
              : 'The counter terminal does not have an Admin PIN configured yet. Set up an Admin PIN to lock the reception screen with 1 tap.',
          style: const TextStyle(fontSize: 14, height: 1.45),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton.icon(
            icon: const Icon(Icons.key_rounded, size: 18),
            label: const Text('Set Up PIN Now'),
            onPressed: () {
              Navigator.of(dialogCtx).pop();
              WidgetsBinding.instance.addPostFrameCallback((_) {
                final rootCtx = rootNavigatorKey.currentContext;
                if (rootCtx != null && rootCtx.mounted) {
                  SecuritySettingsDialog.show(
                    rootCtx,
                    isStudent: isStudent,
                    authUid: effectiveAuthUid,
                    studentId: studentId,
                    libraryId: effectiveLibId,
                  );
                }
              });
            },
          ),
        ],
      ),
    );
  }

  Future<void> _handleInstantLock(BuildContext context, WidgetRef ref) async {
    HapticFeedback.heavyImpact();

    final effectiveLibId = (libraryId.isNotEmpty)
        ? libraryId
        : ref.read(currentLibraryIdProvider) ?? '';
    final uid = authUid;
    final effectiveAuthUid = (uid != null && uid.isNotEmpty)
        ? uid
        : FirebaseAuth.instance.currentUser?.uid;

    final isLockEnabled = await BiometricService.isLockEnabled(
      isAdmin: !isStudent,
      userId: studentId,
      authUid: effectiveAuthUid,
      libraryId: effectiveLibId,
    );

    // 1. Pop the bottom sheet first so the overlay cleanly unmounts
    if (context.mounted && Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }

    // 2. Dispatch the lock screen or setup prompt cleanly on the next frame via root navigator
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final rootCtx = rootNavigatorKey.currentContext;
      if (rootCtx == null || !rootCtx.mounted) return;

      if (isLockEnabled) {
        try {
          final currentUri = GoRouterState.of(rootCtx).uri.path;
          if (currentUri.isNotEmpty && currentUri != Routes.biometricLock) {
            SharedPreferences.getInstance().then((prefs) {
              prefs.setString('last_active_route', currentUri);
            }).catchError((_) {});
          }
        } catch (_) {}

        InactivityLockService.setLocked(true);
        rootCtx.push(Routes.biometricLock);
      } else {
        _showPinSetupPrompt(
          rootCtx,
          isStudent: isStudent,
          effectiveAuthUid: effectiveAuthUid,
          studentId: studentId,
          effectiveLibId: effectiveLibId,
        );
      }
    });
  }

  void _handleDataSync(BuildContext context, WidgetRef ref) {
    HapticFeedback.mediumImpact();
    ref.invalidate(currentLibraryProvider);
    if (isStudent) {
      ref.invalidate(currentStudentProvider);
    } else {
      ref.invalidate(studentsStreamProvider);
      ref.invalidate(occupancyProvider);
      ref.invalidate(allSeatsProvider);
      final libId = ref.read(currentLibraryIdProvider) ?? CurrentLibraryNotifier.defaultLibraryId;
      if (libId.isNotEmpty) {
        ref.read(seatRepositoryProvider).reconcileSeatStudentBindings(libId).ignore();
      }
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle_rounded, color: Colors.greenAccent, size: 20),
            SizedBox(width: 10),
            Text('Synchronizing latest library & profile data...'),
          ],
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final themeMode = ref.watch(themeNotifierProvider);
    final isDark = themeMode == ThemeMode.dark;
    final totalUnread = totalBadgeCount ?? (unreadNotificationsCount + pendingRequestsCount + renewalsDueCount);
    final l10n = AppLocalizations.of(context);

    return Align(
      alignment: Alignment.bottomCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 540,
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.15),
                blurRadius: 20,
                offset: const Offset(0, -6),
              ),
            ],
          ),
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Top Drag Handle
                    Center(
                      child: Container(
                        width: 44,
                        height: 5,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(2.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Sheet Header
                    Row(
                      children: [
                        Cozy3DIconBadge(
                          icon: Icons.tune_rounded,
                          color: theme.colorScheme.primary,
                          size: 42,
                          iconSize: 22,
                          floatIdle: true,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n?.quickControls ?? 'Quick Control Center',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: -0.3,
                                ),
                              ),
                              Text(
                                isStudent
                                    ? (l10n?.personalPrivacyShortcuts ?? 'Student Privacy & Screen Shortcuts')
                                    : (l10n?.frontDeskSecurityShortcuts ?? 'Front-Desk & Terminal Security Shortcuts'),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close_rounded),
                          tooltip: l10n?.close ?? 'Close',
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // Deterministic Action Rows (Zero LayoutBuilder/Wrap to prevent Web intrinsic freeze)
                    // Row 1: Instant Screen Lock & Theme Toggle
                    Row(
                      children: [
                        Expanded(
                          child: _buildControlTile(
                            context,
                            icon: Icons.lock_rounded,
                            iconColor: const Color(0xFFEF4444),
                            bgColor: const Color(0xFFEF4444).withValues(alpha: 0.12),
                            title: l10n?.instantLock ?? 'Instant Lock',
                            subtitle: l10n?.shieldScreenImmediately ?? 'Shield screen immediately',
                            onTap: () => _handleInstantLock(context, ref),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildControlTile(
                            context,
                            icon: isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                            iconColor: isDark ? const Color(0xFFF59E0B) : const Color(0xFF6366F1),
                            bgColor: (isDark ? const Color(0xFFF59E0B) : const Color(0xFF6366F1)).withValues(alpha: 0.12),
                            title: isDark ? (l10n?.lightTheme ?? 'Light Theme') : (l10n?.darkTheme ?? 'Dark Theme'),
                            subtitle: isDark ? (l10n?.switchToLightMode ?? 'Switch to light mode') : (l10n?.switchToDarkMode ?? 'Switch to dark mode'),
                            onTap: () {
                              HapticFeedback.selectionClick();
                              ref.read(themeNotifierProvider.notifier).toggleTheme();
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Row 2: Sync Live Data & Typography
                    Row(
                      children: [
                        Expanded(
                          child: _buildControlTile(
                            context,
                            icon: Icons.sync_rounded,
                            iconColor: const Color(0xFF10B981),
                            bgColor: const Color(0xFF10B981).withValues(alpha: 0.12),
                            title: l10n?.syncLiveData ?? 'Sync Live Data',
                            subtitle: l10n?.refreshCloudData ?? 'Refresh cloud data',
                            onTap: () => _handleDataSync(context, ref),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildControlTile(
                            context,
                            icon: Icons.format_size_rounded,
                            iconColor: const Color(0xFF8B5CF6),
                            bgColor: const Color(0xFF8B5CF6).withValues(alpha: 0.12),
                            title: l10n?.typography ?? 'Typography',
                            subtitle: l10n?.textSizeFontStyles ?? 'Text size & font styles',
                            onTap: () {
                              Navigator.of(context).pop();
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                final rootCtx = rootNavigatorKey.currentContext;
                                if (rootCtx != null && rootCtx.mounted) {
                                  TypographySettingsSheet.show(rootCtx);
                                }
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Row 3: Search / ID Card & Notifications
                    Row(
                      children: [
                        Expanded(
                          child: !isStudent
                              ? _buildControlTile(
                                  context,
                                  icon: Icons.search_rounded,
                                  iconColor: const Color(0xFF0284C7),
                                  bgColor: const Color(0xFF0284C7).withValues(alpha: 0.12),
                                  title: l10n?.globalSearch ?? 'Global Search',
                                  subtitle: l10n?.searchStudentsSeats ?? 'Students, desks & plans',
                                  onTap: () {
                                    Navigator.of(context).pop();
                                    WidgetsBinding.instance.addPostFrameCallback((_) {
                                      final rootCtx = rootNavigatorKey.currentContext;
                                      if (rootCtx != null && rootCtx.mounted) {
                                        Navigator.of(rootCtx, rootNavigator: true).push(
                                          MaterialPageRoute(builder: (_) => const GlobalSearchScreen()),
                                        );
                                      }
                                    });
                                  },
                                )
                              : _buildControlTile(
                                  context,
                                  icon: Icons.badge_outlined,
                                  iconColor: const Color(0xFF0284C7),
                                  bgColor: const Color(0xFF0284C7).withValues(alpha: 0.12),
                                  title: l10n?.digitalIdCard ?? 'My ID Card',
                                  subtitle: l10n?.viewYourPass ?? 'Digital pass & barcode',
                                  onTap: () {
                                    Navigator.of(context).pop();
                                    WidgetsBinding.instance.addPostFrameCallback((_) {
                                      final rootCtx = rootNavigatorKey.currentContext;
                                      if (rootCtx != null && rootCtx.mounted) {
                                        rootCtx.push(Routes.studentIdCard);
                                      }
                                    });
                                  },
                                ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildControlTile(
                            context,
                            icon: Icons.notifications_active_rounded,
                            iconColor: totalUnread > 0 ? const Color(0xFFF97316) : const Color(0xFF64748B),
                            bgColor: (totalUnread > 0 ? const Color(0xFFF97316) : const Color(0xFF64748B)).withValues(alpha: 0.12),
                            badgeText: totalUnread > 0 ? '$totalUnread' : null,
                            title: l10n?.notifications ?? 'Notifications',
                            subtitle: totalUnread > 0 ? '$totalUnread ${l10n?.actionableItemsSuffix ?? 'actionable items'}' : (l10n?.noticesAndAlerts ?? 'View history & updates'),
                            onTap: () {
                              Navigator.of(context).pop();
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                final rootCtx = rootNavigatorKey.currentContext;
                                if (rootCtx != null && rootCtx.mounted) {
                                  NotificationCenterSheet.show(
                                    rootCtx,
                                    libraryId: libraryId,
                                    role: isStudent ? 'student' : 'admin',
                                    studentId: studentId,
                                    pendingRequestsCount: pendingRequestsCount,
                                    renewalsDueCount: renewalsDueCount,
                                  );
                                }
                              });
                            },
                          ),
                        ),
                      ],
                    ),

                    // Row 4 (Admin only): Sentinel AI Guardian & Audit Trail
                    if (!isStudent) ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _buildControlTile(
                              context,
                              icon: Icons.health_and_safety_rounded,
                              iconColor: const Color(0xFF059669),
                              bgColor: const Color(0xFF059669).withValues(alpha: 0.12),
                              title: l10n?.cozySentinelTitle ?? 'AI System Guardian',
                              subtitle: l10n?.systemDiagnosticsHealth ?? 'Health & integrity audit',
                              onTap: () {
                                Navigator.of(context).pop();
                                WidgetsBinding.instance.addPostFrameCallback((_) {
                                  final rootCtx = rootNavigatorKey.currentContext;
                                  if (rootCtx != null && rootCtx.mounted) {
                                    rootCtx.push(Routes.sentinelDiagnostics);
                                  }
                                });
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildControlTile(
                              context,
                              icon: Icons.history_rounded,
                              iconColor: const Color(0xFF0D9488),
                              bgColor: const Color(0xFF0D9488).withValues(alpha: 0.12),
                              title: l10n?.auditTrailLog ?? 'Audit Log',
                              subtitle: l10n?.staffAndPermissions ?? 'Staff activity & events',
                              onTap: () {
                                Navigator.of(context).pop();
                                WidgetsBinding.instance.addPostFrameCallback((_) {
                                  final rootCtx = rootNavigatorKey.currentContext;
                                  if (rootCtx != null && rootCtx.mounted) {
                                    rootCtx.push(Routes.adminAuditLog);
                                  }
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 12),

                    // Individual Per-User App Language Switcher
                    Builder(
                      builder: (ctx) {
                        final currentCode = ref.watch(localeProvider).languageCode;
                        final l10n = AppLocalizations.of(ctx);
                        return _buildControlTile(
                          ctx,
                          icon: Icons.translate_rounded,
                          iconColor: const Color(0xFF0284C7),
                          bgColor: const Color(0xFF0284C7).withValues(alpha: 0.12),
                          title: l10n?.appLanguage ?? 'App Language',
                          subtitle: LocaleNotifier.displayNameFor(currentCode),
                          onTap: () => showLanguagePickerSheet(ctx, ref),
                        );
                      },
                    ),
                    const SizedBox(height: 16),

                    // Sign Out Action (Both Admin & Student Portals)
                    OutlinedButton.icon(
                      onPressed: () async {
                        // Read Riverpod providers BEFORE popping this sheet, otherwise
                        // unmounting disposes `ref` and `ref.read` throws StateError.
                        final rootCtx = rootNavigatorKey.currentContext ?? context;
                        final authRepo = ref.read(authRepositoryProvider);
                        final roleNotifier = ref.read(userRoleProvider.notifier);
                        final libNotifier = ref.read(currentLibraryIdProvider.notifier);
                        final currentLibId = ref.read(currentLibraryIdProvider) ?? libraryId;

                        Navigator.of(context).pop();
                        final confirm = await showDialog<bool>(
                          context: rootCtx,
                          builder: (ctx) => AlertDialog(
                            title: Text(l10n?.signOut ?? 'Sign Out'),
                            content: Text(l10n?.signOutConfirm ?? 'Are you sure you want to sign out of this session?'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, false),
                                child: Text(l10n?.cancel ?? 'Cancel'),
                              ),
                              FilledButton(
                                style: FilledButton.styleFrom(backgroundColor: Colors.red.shade700),
                                onPressed: () => Navigator.pop(ctx, true),
                                child: Text(l10n?.signOut ?? 'Sign Out'),
                              ),
                            ],
                          ),
                        );
                        if (confirm == true) {
                          try {
                            await authRepo.signOut(
                                  libraryId: currentLibId.isNotEmpty ? currentLibId : null,
                                );
                          } catch (_) {
                            await FirebaseAuth.instance.signOut();
                          }
                          await BadgeService.clearBadge();
                          QuickActionsService.clearShortcuts();
                          await SeatWidgetService.clearWidget();
                          roleNotifier.clear();
                          libNotifier.clear();
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.remove('cached_current_user_role');
                          await prefs.remove('persisted_role');
                          await prefs.remove('persisted_uid');
                          await prefs.remove('cached_current_library_id');
                          await prefs.remove('last_active_route');
                          if (rootCtx.mounted) {
                            rootCtx.go(Routes.login);
                          }
                        }
                      },
                      icon: const Icon(Icons.logout_rounded, color: Colors.red, size: 18),
                      label: Text(
                        l10n?.signOut ?? 'Sign Out',
                        style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w600),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.red.withValues(alpha: 0.45)),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Bottom Pro-Tip Bar
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.security_rounded, size: 18, color: Color(0xFF10B981)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              isStudent
                                  ? 'Instant Lock shields your active screen with PIN / Fingerprint.'
                                  : 'Reception staff can 1-tap lock the terminal before stepping away.',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: theme.colorScheme.onSurfaceVariant,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          TextButton(
                            style: TextButton.styleFrom(
                              visualDensity: VisualDensity.compact,
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                            ),
                            onPressed: () {
                              Navigator.of(context).pop();
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                final rootCtx = rootNavigatorKey.currentContext;
                                if (rootCtx != null && rootCtx.mounted) {
                                  SecuritySettingsDialog.show(
                                    rootCtx,
                                    isStudent: isStudent,
                                    authUid: authUid,
                                    studentId: studentId,
                                    libraryId: libraryId,
                                  );
                                }
                              });
                            },
                            child: const Text('Security', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildControlTile(
    BuildContext context, {
    double? width,
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    String? badgeText,
  }) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: width,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
          ),
          color: theme.colorScheme.surfaceContainerLow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Cozy3DIconBadge(
                  icon: icon,
                  color: iconColor,
                  size: 38,
                  iconSize: 19,
                  borderRadius: BorderRadius.circular(11),
                ),
                if (badgeText != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEF4444),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      badgeText,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 11,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

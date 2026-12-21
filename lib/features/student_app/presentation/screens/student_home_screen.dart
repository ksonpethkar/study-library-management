import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/features/dashboard/presentation/widgets/app_update_banner.dart';
import 'package:study_library/features/dashboard/presentation/widgets/notification_center_sheet.dart';
import 'package:study_library/features/dashboard/presentation/widgets/quick_control_center_sheet.dart';
import 'package:study_library/features/students/presentation/providers/student_providers.dart';
import 'package:study_library/features/settings/presentation/screens/security_settings_dialog.dart';
import 'package:study_library/services/biometric_service.dart';
import 'package:study_library/features/announcements/presentation/screens/announcement_list_screen.dart';
import 'package:study_library/features/student_app/presentation/widgets/student_notice_detail_sheet.dart';
import 'package:study_library/features/student_app/presentation/widgets/student_daily_focus_card.dart';
import 'package:study_library/features/holidays/presentation/screens/holiday_calendar_screen.dart';
import 'package:study_library/features/plans/presentation/providers/plan_providers.dart';
import 'package:study_library/features/seats/presentation/providers/seat_providers.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/models/library_model.dart';
import 'package:study_library/models/plan_model.dart';
import 'package:study_library/services/image_service.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/core/widgets/cozy_3d_icon_badge.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:study_library/core/theme/app_decorations.dart';
import 'package:study_library/core/widgets/cozy_pressable.dart';
import 'package:study_library/core/widgets/holographic_card_3d.dart';
import 'package:study_library/services/whats_new_service.dart';
import 'package:study_library/services/expiry_scheduler_service.dart';
import 'package:study_library/services/expiry_notification_service.dart';
import 'package:study_library/core/utils/error_formatter.dart';
import 'package:study_library/core/utils/secure_screen_mixin.dart';
import 'package:study_library/services/app_notification_service.dart';
import 'package:study_library/services/notification_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/services/quick_actions_service.dart';
import 'package:study_library/services/seat_widget_service.dart';
import 'package:study_library/core/widgets/update_reminder_dialog.dart';
import 'package:study_library/core/widgets/facility_tour_sheet.dart';
import 'package:study_library/models/id_card_template_model.dart';
import 'package:study_library/features/settings/presentation/screens/id_card_customizer_screen.dart';
import 'package:study_library/features/student_app/presentation/widgets/silent_reception_help_sheet.dart';
import 'package:study_library/features/legal/presentation/widgets/policy_agreement_dialog.dart';
import 'package:study_library/features/settings/presentation/providers/settings_provider.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:image_picker/image_picker.dart';

/// Real-time stream of the current student's pending registration request.
/// Returns the newest active/pending request document, or null when cleared/approved.
/// This enables the home screen to auto-update when admin approves without restart.
final pendingRequestProvider = StreamProvider<Map<String, dynamic>?>((ref) {
  final rawLibraryId = ref.watch(currentLibraryIdProvider);
  final libraryId = (rawLibraryId != null && rawLibraryId.isNotEmpty)
      ? rawLibraryId
      : CurrentLibraryNotifier.defaultLibraryId;
  final uid = FirebaseAuth.instance.currentUser?.uid;
  if (uid == null || uid.isEmpty) return Stream<Map<String, dynamic>?>.value(null).asBroadcastStream();

  return FirebaseFirestore.instance
      .collection('libraries')
      .doc(libraryId)
      .collection('requests')
      .where('studentId', isEqualTo: uid)
      .snapshots()
      .handleError((_) {})
      .map((snap) {
    final activeDocs = snap.docs.where((d) {
      final status = (d.data()['status'] ?? '').toString().trim().toLowerCase();
      return status == 'pending' ||
          status == 'desk_payment_pending' ||
          status == 'payment_pending';
    }).toList();
    if (activeDocs.isEmpty) return null;
    activeDocs.sort((a, b) {
      final aRaw = a.data()['createdAt'];
      final bRaw = b.data()['createdAt'];
      final aDt = aRaw is Timestamp ? aRaw.toDate() : DateTime.fromMillisecondsSinceEpoch(0);
      final bDt = bRaw is Timestamp ? bRaw.toDate() : DateTime.fromMillisecondsSinceEpoch(0);
      return bDt.compareTo(aDt);
    });
    return {'id': activeDocs.first.id, ...activeDocs.first.data()};
  });
});

class StudentHomeScreen extends ConsumerStatefulWidget {
  const StudentHomeScreen({super.key});

  @override
  ConsumerState<StudentHomeScreen> createState() => _StudentHomeScreenState();
}

class _StudentHomeScreenState extends ConsumerState<StudentHomeScreen>
    with TickerProviderStateMixin, SecureScreenMixin {
  late final AnimationController _refreshAnimController;
  late final AnimationController _cardFlipController;
  bool _birthdayDismissed = false;
  bool _hasCheckedStartupDialogs = false;
  final Set<String> _dismissedRejectedRequests = {};
  int _activePassTabIndex = 0; // 0 = Desk & Access, 1 = Target & Focus
  bool _isPassFlipped = false;
  String? _lastWidgetSyncKey;
  int _gracePeriodDays = 3;

  Future<void> _checkDismissedRejectedRequests() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final keys = prefs.getKeys().where((k) => k.startsWith('dismissed_rejected_'));
      if (mounted && keys.isNotEmpty) {
        setState(() {
          for (final k in keys) {
            if (prefs.getBool(k) == true) {
              _dismissedRejectedRequests.add(k.replaceFirst('dismissed_rejected_', ''));
            }
          }
        });
      }
    } catch (_) {}
  }

  @override
  void initState() {
    super.initState();
    _checkBirthdayDismissed();
    _checkDismissedRejectedRequests();
    _refreshAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    _cardFlipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    QuickActionsService.initializeForStudent(context, (shortcutType) {
      if (!mounted) return;
      switch (shortcutType) {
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

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _hasCheckedStartupDialogs) return;
      _hasCheckedStartupDialogs = true;
      _runStartupDialogChecks();
    });
  }

  Future<void> _runStartupDialogChecks() async {
    if (!mounted) return;
    final student = ref.read(currentStudentProvider).value;
    final library = ref.read(currentLibraryProvider).value;
    NotificationService.ensureAutoMorningMotivation(libraryName: library?.name);
    if (student != null && library != null) {
      await PolicyAgreementDialog.checkAndShow(context, student: student, library: library);
    }
    if (!mounted) return;
    await WhatsNewService.checkAndShow(context, isStudent: true);
    if (!mounted) return;
    await UpdateReminderDialog.checkAndShow(context, ref);
    if (!mounted) return;
    await FacilityTourSheet.checkAndShow(
      context,
      library: ref.read(currentLibraryProvider).value,
    );
  }

  @override
  void dispose() {
    _refreshAnimController.dispose();
    _cardFlipController.dispose();
    super.dispose();
  }

  void _toggleCardFlip() {
    HapticFeedback.selectionClick();
    setState(() => _isPassFlipped = !_isPassFlipped);
  }

  Widget _buildPassTabPill({
    required ThemeData theme,
    required int index,
    required IconData icon,
    required String label,
  }) {
    final isSelected = _activePassTabIndex == index;
    return GestureDetector(
      onTap: () {
        if (_activePassTabIndex != index) {
          HapticFeedback.selectionClick();
          setState(() => _activePassTabIndex = index);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          color: isSelected ? theme.colorScheme.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 16,
              color: isSelected ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _checkBirthdayDismissed() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final now = DateTime.now();
      final todayKey = 'birthday_dismissed_${now.year}_${now.month}_${now.day}';
      if (prefs.getBool(todayKey) == true && mounted) {
        setState(() => _birthdayDismissed = true);
      }
    } catch (_) {}
  }

  Future<void> _dismissBirthdayBanner(String studentId) async {
    HapticFeedback.lightImpact();
    setState(() => _birthdayDismissed = true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final now = DateTime.now();
      final todayKey = 'birthday_dismissed_${now.year}_${now.month}_${now.day}';
      await prefs.setBool(todayKey, true);
    } catch (_) {}
  }

  bool _isBirthdayToday(DateTime? dob) {
    if (dob == null) return false;
    final now = DateTime.now();
    return dob.month == now.month && dob.day == now.day;
  }

  Future<void> _refreshAll() async {
    HapticFeedback.mediumImpact();
    _refreshAnimController.forward(from: 0.0);
    ref.invalidate(currentLibraryProvider);
    ref.invalidate(currentStudentProvider);
    ref.invalidate(sectionsProvider);
    ref.invalidate(plansStreamProvider);
    ref.invalidate(announcementsStreamProvider);
    ref.invalidate(pendingRequestProvider);
    final studentId = ref.read(currentStudentProvider).value?.id;
    if (studentId != null && studentId.isNotEmpty) {
      ref.invalidate(studentNotificationsStreamProvider(studentId));
    }
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✨ Synchronized latest library & profile data'),
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _scheduleRemindersIfNeeded(StudentModel student, {String libraryName = '', int renewalDays = 7}) {
    final planEndDate = student.planEndDate;
    if (planEndDate == null) return;
    if (student.membershipStatus != MembershipStatus.active &&
        student.membershipStatus != MembershipStatus.grace) {
      return;
    }

    ExpirySchedulerService.scheduleExpiryReminders(
      expiryDate: planEndDate,
      studentName: student.name,
      libraryName: libraryName,
      reminderDays: renewalDays,
    ).ignore();

    // Trigger local proactive self-check without requiring an admin dashboard trigger
    ExpiryNotificationService.checkStudentSelfExpiry(
      studentName: student.name,
      planEndDate: planEndDate,
      seatLabel: student.seatId ?? '',
    ).ignore();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final libraryAsync = ref.watch(currentLibraryProvider);
    final studentAsync = ref.watch(currentStudentProvider);
    final plansAsync = ref.watch(plansStreamProvider);
    final sectionsAsync = ref.watch(sectionsProvider);

    final library = libraryAsync.value;
    final libraryName = library?.name.isNotEmpty == true ? library!.name : 'Study Library';
    final sections = sectionsAsync.value ?? [];

    ref.listen<AsyncValue<StudentModel?>>(currentStudentProvider, (_, next) {
      next.whenData((student) {
        if (student != null) {
          _scheduleRemindersIfNeeded(student, libraryName: libraryName, renewalDays: library?.renewalReminderDays ?? 7);
          if (library != null) {
            PolicyAgreementDialog.checkAndShow(context, student: student, library: library);
          }
        }
      });
    });

    ref.listen<AsyncValue<LibraryModel?>>(currentLibraryProvider, (_, next) {
      next.whenData((lib) {
        final currentStudent = ref.read(currentStudentProvider).value;
        if (lib != null && currentStudent != null) {
          PolicyAgreementDialog.checkAndShow(context, student: currentStudent, library: lib);
        }
      });
    });

    final graceSettings = ref.watch(gracePeriodSettingsStreamProvider).value;
    _gracePeriodDays = (graceSettings?['gracePeriodDays'] as num?)?.toInt() ?? 3;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leading: library?.logoUrl.isNotEmpty == true
            ? Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  backgroundColor: theme.colorScheme.surfaceContainerHighest,
                  backgroundImage: ImageService.getAvatarProvider(library!.logoUrl, size: 120),
                ),
              )
            : null,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              libraryName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            if (library?.tagline.isNotEmpty == true)
              Text(
                library!.tagline,
                maxLines: 1,
                style: TextStyle(
                  fontSize: 10.5,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  fontWeight: FontWeight.normal,
                ),
                overflow: TextOverflow.ellipsis,
              ),
          ],
        ),
        actions: [
          // 1. Student Notification Center with Live Unread Badge (Urgent Passive Visibility)
          Consumer(
            builder: (context, ref, _) {
              final student = studentAsync.value;
              final studentId = student?.id;
              final effectiveId = (studentId != null && studentId.isNotEmpty)
                  ? studentId
                  : FirebaseAuth.instance.currentUser?.uid;
              if (effectiveId == null || effectiveId.isEmpty) return const SizedBox.shrink();
              final notifs = ref.watch(studentNotificationsStreamProvider(effectiveId)).value ?? [];
              final unreadCount = notifs.where((n) => !n.read).length;

              return Badge(
                isLabelVisible: unreadCount > 0,
                label: Text('$unreadCount'),
                backgroundColor: Colors.redAccent,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  icon: Cozy3DIconBadge(
                    icon: unreadCount > 0
                        ? Icons.notifications_active_rounded
                        : Icons.notifications_rounded,
                    color: unreadCount > 0
                        ? const Color(0xFFF59E0B)
                        : const Color(0xFF6366F1),
                    size: 34,
                    iconSize: 18,
                    tapStyle: CozyIconTapStyle.wiggle,
                  ),
                  tooltip: 'My Notifications ($unreadCount)',
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    final libId = library?.id ?? ref.read(currentLibraryIdProvider) ?? '';
                    NotificationCenterSheet.show(
                      context,
                      libraryId: libId,
                      role: 'student',
                      studentId: effectiveId,
                    );
                  },
                ),
              );
            },
          ),
          // 2. Cozy Quick Control Center & Instant Lock Hub (All Top-Bar Utilities in 1 Tap)
          Consumer(
            builder: (context, ref, _) {
              final student = studentAsync.value;
              final studentId = student?.id;
              final effectiveAuthUid = FirebaseAuth.instance.currentUser?.uid;
              final effectiveId = (studentId != null && studentId.isNotEmpty)
                  ? studentId
                  : effectiveAuthUid;
              final libId = library?.id ?? ref.read(currentLibraryIdProvider) ?? '';
              final notifs = effectiveId != null && effectiveId.isNotEmpty
                  ? (ref.watch(studentNotificationsStreamProvider(effectiveId)).value ?? [])
                  : [];
              final unreadCount = notifs.where((n) => !n.read).length;

              return IconButton(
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
                    isStudent: true,
                    libraryId: libId,
                    studentId: studentId,
                    authUid: effectiveAuthUid,
                    unreadNotificationsCount: unreadCount,
                  );
                },
              );
            },
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: studentAsync.when(
        data: (student) {
          final studentName = student?.name ?? 'Student';
          final photoUrl = student?.photoUrl ?? '';

          // Look up assigned seat & section
          final seatId = student?.seatId;
          final sectionId = student?.sectionId;
          final planId = student?.planId;

          final section = sections.where((s) => s.id == sectionId).firstOrNull;
          final sectionName = section?.name ?? (sectionId != null && sectionId.isNotEmpty ? 'Main Hall' : '');
          final seatLabel = (seatId != null && seatId.isNotEmpty)
              ? SeatHelper.formatSeatLabel(seatId: seatId, cols: section?.cols)
              : 'No Seat Assigned';

          // Look up plan details
          final plans = plansAsync.value ?? [];
          final plan = plans.where((p) => p.id == planId).firstOrNull ??
              (student?.planId == 'custom'
                  ? PlanModel(
                      id: 'custom',
                      libraryId: ref.read(currentLibraryIdProvider) ?? '',
                      name: student?.customPlanName?.isNotEmpty == true ? student!.customPlanName! : 'Custom Plan',
                      price: student?.customPlanFee ?? 500.0,
                      duration: 1,
                      durationUnit: DurationUnit.months,
                      description: student?.customDiscountReason ?? '',
                      gracePeriodDays: 0,
                      isActive: true,
                      isFeatured: false,
                      displayOrder: 0,
                    )
                  : null);

          // No student doc yet — check for a pending registration request in real-time
          if (student == null) {
            final pendingAsync = ref.watch(pendingRequestProvider);
            return pendingAsync.when(
              data: (request) {
                final reqStatus = (request?['status'] ?? '').toString().trim().toLowerCase();
                if (request != null &&
                    (reqStatus == 'pending' ||
                        reqStatus == 'desk_payment_pending' ||
                        reqStatus == 'payment_pending')) {
                  // Student has an active/pending request — show waiting UI
                  // This view auto-disappears when admin completes/activates it
                  return _buildRealTimePendingView(context, theme, request);
                }
                // No request and no student profile yet — show friendly sync screen
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(28.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.school_rounded, size: 48, color: theme.colorScheme.primary),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'Setting up your student dashboard…',
                          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Connecting to $libraryName. If this takes more than a moment, tap Retry.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: theme.colorScheme.onSurfaceVariant, fontSize: 13),
                        ),
                        const SizedBox(height: 24),
                        FilledButton.icon(
                          onPressed: _refreshAll,
                          icon: const Icon(Icons.refresh_rounded, size: 18),
                          label: Text(AppLocalizations.of(context)?.retryConnection ?? 'Retry Connection'),
                        ),
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: () async {
                            ref.read(userRoleProvider.notifier).clear();
                            final prefs = await SharedPreferences.getInstance();
                            await prefs.remove('cached_current_user_role');
                            await prefs.remove('persisted_role');
                            await prefs.remove('persisted_uid');
                            await FirebaseAuth.instance.signOut();
                            if (context.mounted) context.go(Routes.login);
                          },
                          child: const Text('Sign Out / Switch Account'),
                        ),
                      ],
                    ),
                  ),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Scaffold(
                body: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.wifi_off_rounded, size: 64, color: Colors.orange),
                        const SizedBox(height: 16),
                        const Text(
                          'Offline Mode Active',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Could not sync with the library server. Check your connection or retry.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        const SizedBox(height: 24),
                        FilledButton.icon(
                          onPressed: () {
                            ref.invalidate(currentStudentProvider);
                            ref.invalidate(pendingRequestProvider);
                          },
                          icon: const Icon(Icons.refresh_rounded),
                          label: Text(AppLocalizations.of(context)?.retryConnection ?? 'Retry Connection'),
                        ),
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: () async {
                            ref.read(userRoleProvider.notifier).clear();
                            await FirebaseAuth.instance.signOut();
                            if (context.mounted) context.go(Routes.login);
                          },
                          child: Text(AppLocalizations.of(context)?.signOut ?? 'Sign Out'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }
          if (student.membershipStatus == MembershipStatus.pending) {
            return _buildPendingApprovalView(context, theme, student);
          }
          if (student.membershipStatus == MembershipStatus.blocked ||
              student.membershipStatus == MembershipStatus.archived ||
              student.deletedAt != null) {
            final isBlocked = student.membershipStatus == MembershipStatus.blocked;
            final graceSettings = ref.watch(gracePeriodSettingsStreamProvider).value;
    _gracePeriodDays = (graceSettings?['gracePeriodDays'] as num?)?.toInt() ?? 3;

    return Scaffold(
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isBlocked ? Icons.block_rounded : Icons.archive_outlined,
                        size: 64,
                        color: isBlocked ? Colors.red : Colors.orange,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        isBlocked
                            ? (AppLocalizations.of(context)?.accountBlocked ?? 'Account Blocked')
                            : 'Membership Archived',
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        isBlocked
                            ? (student.blockedReason ?? 'Your account has been temporarily suspended. Please contact the library admin.')
                            : 'Your membership record has been archived by the library admin. Please contact reception to reactivate.',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 24),
                      OutlinedButton(
                        onPressed: () async {
                          await ref.read(authRepositoryProvider).signOut();
                          if (context.mounted) context.go(Routes.login);
                        },
                        child: Text(AppLocalizations.of(context)?.signOut ?? 'Sign Out'),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

          // Sync Android Home Screen Widget with student's assigned desk & remaining days
          final widgetKey = '${student.name}|$seatLabel|${student.daysRemaining}|$libraryName';
          if (_lastWidgetSyncKey != widgetKey) {
            _lastWidgetSyncKey = widgetKey;
            SeatWidgetService.updateStudentPassWidget(
              studentName: studentName,
              deskLabel: seatLabel,
              daysRemaining: student.daysRemaining,
              libraryName: libraryName,
            );
          }

          return RefreshIndicator(
            onRefresh: _refreshAll,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 110.0),
              children: [
                _buildHolidayNoticeBanner(context, ref),
                const AppUpdateBanner(),
                _buildPinResetNoticeBanner(context, ref, student),
                // Header Greeting
                Row(
                  children: [
                    Builder(
                      builder: (context) {
                        final studentPhotoProvider = ImageService.getAvatarProvider(photoUrl, size: 160);
                        return GestureDetector(
                          onTap: () {
                            if (photoUrl.isNotEmpty) {
                              ImageService.showImageViewer(context, imageUrl: photoUrl, title: studentName);
                            }
                          },
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: theme.colorScheme.primaryContainer,
                            child: ClipOval(
                              child: studentPhotoProvider != null
                                  ? Image(
                                      image: studentPhotoProvider,
                                      width: 60,
                                      height: 60,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) => Center(
                                        child: Text(
                                          studentName.isNotEmpty ? studentName[0].toUpperCase() : 'S',
                                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    )
                                  : Center(
                                      child: Text(
                                        studentName.isNotEmpty ? studentName[0].toUpperCase() : 'S',
                                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(AppLocalizations.of(context)?.welcomeBack ?? 'Welcome back,', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                          Text(
                            studentName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: studentName.length > 25 ? 16.5 : 18.5,
                              height: 1.25,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Chip(
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      label: Text(student.effectiveStatusWithGrace(_gracePeriodDays).name.toUpperCase()),
                      backgroundColor: student.effectiveStatusWithGrace(_gracePeriodDays) == MembershipStatus.active
                          ? Colors.green.shade100
                          : (student.effectiveStatusWithGrace(_gracePeriodDays) == MembershipStatus.grace
                              ? Colors.orange.shade100
                              : Colors.red.shade100),
                      labelStyle: TextStyle(
                        color: student.effectiveStatusWithGrace(_gracePeriodDays) == MembershipStatus.active
                            ? Colors.green.shade900
                            : (student.effectiveStatusWithGrace(_gracePeriodDays) == MembershipStatus.grace
                                ? Colors.orange.shade900
                                : Colors.red.shade900),
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Sticky Unread In-App Alerts Banner (unmissable when unread alerts exist)
                Consumer(
                  builder: (context, ref, _) {
                    final effUid = student.id.isNotEmpty
                        ? student.id
                        : (FirebaseAuth.instance.currentUser?.uid ?? '');
                    if (effUid.isEmpty) return const SizedBox.shrink();
                    final notifs = ref.watch(studentNotificationsStreamProvider(effUid)).value ?? const [];
                    final unread = notifs.where((n) => !n.read).toList();
                    if (unread.isEmpty) return const SizedBox.shrink();
                    final latest = unread.first;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () {
                          final libId = library?.id ?? ref.read(currentLibraryIdProvider) ?? '';
                          NotificationCenterSheet.show(
                            context,
                            libraryId: libId,
                            role: 'student',
                            studentId: effUid,
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.amber.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: Colors.amber.shade400),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.notifications_active_rounded, size: 18, color: Colors.amber.shade900),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  '${unread.length} New Alert${unread.length > 1 ? 's' : ''}: ${latest.title}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.amber.shade900,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'View',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.amber.shade900,
                                ),
                              ),
                              Icon(Icons.chevron_right_rounded, size: 18, color: Colors.amber.shade900),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),

                // Wallet Credit Balance Card (Visible to student whenever > 0)
                if ((student.walletBalance ?? 0) > 0) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFF10B981).withValues(alpha: 0.35)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF10B981).withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.account_balance_wallet_rounded, size: 18, color: Color(0xFF059669)),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Wallet Credit Balance: ₹${student.walletBalance!.toStringAsFixed(0)}',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5, color: Color(0xFF047857)),
                              ),
                              const Text(
                                'Available for your next renewal • Auto-deducted at billing',
                                style: TextStyle(fontSize: 11, color: Color(0xFF065F46)),
                              ),
                            ],
                          ),
                        ),
                        TextButton(
                          style: TextButton.styleFrom(
                            foregroundColor: const Color(0xFF047857),
                            visualDensity: VisualDensity.compact,
                          ),
                          onPressed: () => context.push(Routes.studentRenew),
                          child: Text(
                            AppLocalizations.of(context)?.renewLabel ?? 'Renew',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],

                // Birthday Celebration Banner (Delightful immediate celebration for enrolled students)
                if (_isBirthdayToday(student.dob)) ...[
                  if (!_birthdayDismissed)
                    _buildBirthdayBanner(context, theme, student, libraryName)
                  else
                    _buildCompactBirthdayPill(context, student, libraryName),
                ],

                // Active Announcement Carousel (isolated Consumer scope)
                Consumer(
                  builder: (context, ref, _) {
                    final announcementsAsync = ref.watch(announcementsStreamProvider);
                    return announcementsAsync.when(
                      data: (announcements) {
                        final activeAnnouncements = announcements
                            .where((a) => a.isActive && !a.isExpired)
                            .toList();
                        if (activeAnnouncements.isEmpty) return const SizedBox.shrink();

                        return _NoticeCarouselBanner(
                          announcements: activeAnnouncements,
                          onTapAnnouncement: (announcement) {
                            HapticFeedback.lightImpact();
                            StudentNoticeDetailSheet.show(
                              context,
                              announcement: announcement,
                              studentId: student.id,
                              libraryId: library?.id ?? ref.read(currentLibraryIdProvider) ?? '',
                            );
                          },
                        );
                      },
                      loading: () => const SizedBox.shrink(),
                      error: (_, _) => const SizedBox.shrink(),
                    );
                  },
                ),

                // Contextual Renewal In-Progress Banner OR Rejected Alert Banner OR Expiry Alert Banner
                Consumer(
                  builder: (context, ref, _) {
                    final pendingRenewal = ref.watch(studentPendingRenewalProvider).value;
                    final rejectedRequest = ref.watch(studentRecentRejectedRequestProvider).value;
                    if (pendingRenewal != null) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildPendingRenewalCard(
                            context: context,
                            theme: theme,
                            libraryId: library?.id ?? ref.read(currentLibraryIdProvider) ?? '',
                            pendingData: pendingRenewal,
                            student: student,
                            library: library,
                          ),
                          const SizedBox(height: 14),
                        ],
                      );
                    }
                    if (rejectedRequest != null && !_dismissedRejectedRequests.contains(rejectedRequest['id']?.toString() ?? '')) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildRejectedRequestBanner(
                            context: context,
                            theme: theme,
                            rejectedData: rejectedRequest,
                            student: student,
                            library: library,
                          ),
                          const SizedBox(height: 14),
                        ],
                      );
                    }
                    if (student.membershipStatus == MembershipStatus.inactive &&
                        student.planEndDate == null) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: theme.brightness == Brightness.dark
                                  ? const Color(0xFF1E293B)
                                  : const Color(0xFFEFF6FF),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xFF2563EB).withValues(alpha: 0.35),
                                width: 1.2,
                              ),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF2563EB).withValues(alpha: 0.14),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.verified_user_rounded, size: 20, color: Color(0xFF2563EB)),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Admission Approved — Pay Fee to Activate',
                                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Your profile is approved. Complete your first plan payment to activate your Digital Pass${seatLabel.isNotEmpty ? " & confirm $seatLabel" : ""}.',
                                        style: TextStyle(fontSize: 12.5, color: theme.colorScheme.onSurfaceVariant),
                                      ),
                                      const SizedBox(height: 10),
                                      SizedBox(
                                        width: double.infinity,
                                        child: FilledButton.icon(
                                          onPressed: () => context.push(Routes.studentRenew),
                                          icon: const Icon(Icons.bolt_rounded, size: 17),
                                          label: const Text('Pay & Activate Pass'),
                                          style: FilledButton.styleFrom(
                                            backgroundColor: const Color(0xFF2563EB),
                                            padding: const EdgeInsets.symmetric(vertical: 10),
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                        ],
                      );
                    }
                    if (student.isExpired ||
                        (student.daysRemaining != null && student.daysRemaining! <= 7) ||
                        student.effectiveStatusWithGrace(_gracePeriodDays) == MembershipStatus.grace) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildStudentExpiryAlertBanner(context, theme, student, seatLabel),
                          const SizedBox(height: 14),
                        ],
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),

                // Pinned Urgent Announcements Banner (remains until student taps "Got it ✓")
                _buildPinnedAnnouncementsBanner(
                  context,
                  theme,
                  student,
                  library?.id ?? ref.read(currentLibraryIdProvider) ?? '',
                ),

                // Dynamic Outstanding Fee Balance / Due Payment Card
                if ((student.pendingDueBalance ?? 0) > 0) ...[
                  _buildPendingDueCard(
                    context: context,
                    ref: ref,
                    student: student,
                    library: library,
                    theme: theme,
                  ),
                  const SizedBox(height: 14),
                ],

                // 1. 3D Holographic Flip Smart Access Pass
                _buildDigitalSmartPass(
                  context: context,
                  theme: theme,
                  student: student,
                  plan: plan,
                  seatLabel: seatLabel,
                  sectionName: sectionName,
                  library: library,
                  libraryName: libraryName,
                ),
                const SizedBox(height: 14),

                // 2. Native Mobile Segmented Switcher (Desk & Access vs Target & Focus)
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildPassTabPill(
                          theme: theme,
                          index: 0,
                          icon: Icons.event_seat_rounded,
                          label: AppLocalizations.of(context)?.deskAndAccess ?? 'Desk & Access',
                        ),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: _buildPassTabPill(
                          theme: theme,
                          index: 1,
                          icon: Icons.flag_rounded,
                          label: AppLocalizations.of(context)?.targetAndFocus ?? 'Target & Focus',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 240),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  child: _activePassTabIndex == 0
                      ? Column(
                          key: const ValueKey('tab_desk_access'),
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (student.planEndDate != null) ...[
                              _buildDaysRemainingRingCard(context, theme, student, plan),
                              const SizedBox(height: 14),
                            ],
                            // Dedicated Seat Change In-Progress + High-Readability Seat Radar Card (isolated Consumer scope)
                            Consumer(
                              builder: (context, ref, _) {
                                final pendingSeatChange = ref.watch(studentPendingSeatChangeProvider).value;
                                return Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    if (pendingSeatChange != null) ...[
                                      _buildPendingSeatChangeCard(
                                        context: context,
                                        theme: theme,
                                        libraryId: library?.id ?? ref.read(currentLibraryIdProvider) ?? '',
                                        pendingData: pendingSeatChange,
                                      ),
                                      const SizedBox(height: 14),
                                    ],
                                    _buildAssignedSeatCard(
                                      context,
                                      theme,
                                      seatLabel,
                                      sectionName,
                                      seatId,
                                      effectiveStatus: student.effectiveStatusWithGrace(_gracePeriodDays),
                                      pendingSeatChange: pendingSeatChange,
                                    ),
                                  ],
                                );
                              },
                            ),
                            const SizedBox(height: 14),
                            if (library != null && library.hasWifi) ...[
                              _buildWifiCard(context, theme, library),
                              const SizedBox(height: 14),
                            ],
                            _buildOperatingHoursBanner(context, theme, library),
                          ],
                        )
                      : Column(
                          key: const ValueKey('tab_target_focus'),
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _buildExamCountdownWidget(
                              context,
                              theme,
                              student,
                              library?.id ?? ref.read(currentLibraryIdProvider) ?? '',
                            ),
                            const SizedBox(height: 14),
                            StudentDailyFocusCard(
                              student: student,
                              seatLabel: seatLabel,
                            ),
                          ],
                        ),
                ),
                const SizedBox(height: 14),

                // 4. Ergonomic Quick Services Dock (4-column primary + 2-item secondary)
                _buildQuickServicesDock(
                  context,
                  theme,
                  library,
                  student: student,
                  seatLabel: seatLabel,
                  libraryId: library?.id ?? ref.read(currentLibraryIdProvider) ?? '',
                ),
                const SizedBox(height: 20),

                // 5. Compact Manager & Helpline Contact Dock
                _buildCompactContactCard(context, theme, library, libraryName),
                const SizedBox(height: 48),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.sync_problem_rounded, size: 48, color: Colors.amber),
                ),
                const SizedBox(height: 18),
                Text(
                  'Profile Syncing in Progress',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  'Your student profile is updating from the cloud. Please tap retry to refresh.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: theme.colorScheme.onSurfaceVariant, fontSize: 13),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: _refreshAll,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Retry Connection'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStudentExpiryAlertBanner(
    BuildContext context,
    ThemeData theme,
    StudentModel student,
    String seatLabel,
  ) {
    final isExpired = student.isExpired;
    final isInGrace = student.effectiveStatusWithGrace(_gracePeriodDays) == MembershipStatus.grace;
    final days = student.daysRemaining ?? 0;
    final hasSeat = student.seatId != null && student.seatId!.isNotEmpty;
    final isDark = theme.brightness == Brightness.dark;

    // Palette: Red for expired, Amber for imminent (<3d), Emerald for 4-7d proactive protection
    final Color color;
    final Color bgColor;
    final Color borderColor;

    if (isExpired) {
      color = const Color(0xFFEF4444);
      bgColor = isDark ? const Color(0xFF3F1D1D) : const Color(0xFFFEF2F2);
      borderColor = isDark ? const Color(0xFFEF4444).withValues(alpha: 0.4) : const Color(0xFFFECACA);
    } else if (isInGrace || days <= 3) {
      color = const Color(0xFFD97706);
      bgColor = isDark ? const Color(0xFF3B2D12) : const Color(0xFFFFFBEB);
      borderColor = isDark ? const Color(0xFFF59E0B).withValues(alpha: 0.45) : const Color(0xFFFDE68A);
    } else {
      // 4-7 days: Reassuring proactive hold guarantee
      color = const Color(0xFF0D9488);
      bgColor = isDark ? const Color(0xFF132E2B) : const Color(0xFFF0FDFA);
      borderColor = isDark ? const Color(0xFF14B8A6).withValues(alpha: 0.45) : const Color(0xFFCCFBF1);
    }

    final String titleText;
    final String bodyText;
    final String buttonLabel;

    if (hasSeat) {
      final deskNum = SeatHelper.formatSeatNumberOnly(seatId: student.seatId, rawLabel: seatLabel);
      final deskName = deskNum.isNotEmpty ? 'Desk #$deskNum' : seatLabel;
      if (isExpired) {
        titleText = '⚠️ $deskName In Grace Hold';
        bodyText = 'Your membership has ended. $deskName is reserved temporarily before reallocation. Renew now to retain your spot.';
        buttonLabel = '🔒 Keep $deskName • 1-Tap Renew';
      } else if (isInGrace || days < 0) {
        final overdueDays = days < 0 ? days.abs() : 1;
        titleText = '⏳ $deskName In Grace Hold ($overdueDays Day${overdueDays > 1 ? "s" : ""} Past Expiry)';
        bodyText = 'Your plan ended on ${student.planEndDate != null ? DateFormat("dd MMM yyyy").format(student.planEndDate!) : "recently"}. $deskName is protected during your grace period—renew now to keep it locked.';
        buttonLabel = '🔒 Keep $deskName • 1-Tap Renew';
      } else if (days == 0) {
        titleText = '🔒 $deskName Held • Expires Today';
        bodyText = 'Keep your personal study $deskName locked in with 1-tap instant renewal without interruption.';
        buttonLabel = '🔒 Keep $deskName • 1-Tap Renew';
      } else if (days <= 3) {
        titleText = '🔒 $deskName Held For You ($days Day${days > 1 ? "s" : ""} Left)';
        bodyText = 'Your dedicated $deskName is protected. Renew online anytime to keep your spot guaranteed.';
        buttonLabel = '🔒 Keep $deskName • 1-Tap Renew';
      } else {
        titleText = '🔒 $deskName Reservation Active';
        bodyText = 'Valid until ${student.planEndDate != null ? DateFormat("dd MMM yyyy").format(student.planEndDate!) : "soon"} ($days days). Renew early to guarantee your desk stays locked.';
        buttonLabel = '🔒 Keep $deskName • 1-Tap Renew';
      }
    } else {
      if (isExpired) {
        titleText = 'Membership Expired';
        bodyText = 'Your plan has ended. Renew online to immediately restore your digital library pass and facilities.';
        buttonLabel = '⚡ 1-Tap Renew Membership';
      } else if (isInGrace || days < 0) {
        final overdueDays = days < 0 ? days.abs() : 1;
        titleText = '⏳ Grace Period Active ($overdueDays Day${overdueDays > 1 ? "s" : ""} Past Expiry)';
        bodyText = 'Plan ended on ${student.planEndDate != null ? DateFormat("dd MMM yyyy").format(student.planEndDate!) : "recently"}. Renew during grace to continue without losing your spot.';
        buttonLabel = '⚡ 1-Tap Renew Plan';
      } else if (days == 0) {
        titleText = 'Plan Expires Today!';
        bodyText = 'Renew today to maintain continuous access to high-speed Wi-Fi, air conditioning, and library perks.';
        buttonLabel = '⚡ 1-Tap Renew Plan';
      } else {
        titleText = 'Plan Expires in $days Day${days > 1 ? "s" : ""}';
        bodyText = 'Valid until ${student.planEndDate != null ? DateFormat("dd MMM yyyy").format(student.planEndDate!) : "soon"}. Renew now to enjoy uninterrupted library access.';
        buttonLabel = '⚡ 1-Tap Renew Plan';
      }
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: isDark ? 0.15 : 0.08),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              hasSeat
                  ? Icons.lock_rounded
                  : (isExpired ? Icons.error_outline_rounded : Icons.schedule_rounded),
              size: 20,
              color: color,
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
                        titleText,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.bold,
                          color: isExpired
                              ? (isDark ? const Color(0xFFFCA5A5) : const Color(0xFF991B1B))
                              : (days <= 3 || isInGrace
                                  ? (isDark ? const Color(0xFFFDE68A) : const Color(0xFF92400E))
                                  : (isDark ? const Color(0xFF5EEAD4) : const Color(0xFF0F766E))),
                        ),
                      ),
                    ),
                    if (hasSeat) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          AppLocalizations.of(context)?.seatHeldBadge ?? 'Seat Held',
                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: color),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  bodyText,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: isDark ? const Color(0xFFE2E8F0) : const Color(0xFF475569),
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 10),
                FilledButton.tonal(
                  style: FilledButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    backgroundColor: isExpired
                        ? const Color(0xFFDC2626)
                        : (days <= 3 || isInGrace ? const Color(0xFFD97706) : const Color(0xFF0D9488)),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () {
                    HapticFeedback.selectionClick();
                    context.push(Routes.studentRenew);
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(hasSeat ? Icons.lock_open_rounded : Icons.autorenew_rounded, size: 15),
                      const SizedBox(width: 6),
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            buttonLabel,
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                            maxLines: 1,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Color> _getThemeGradient(String themeId, Color libraryAccent) {
    final cleanHex = themeId.replaceAll('#', '').trim();
    if (cleanHex.length == 6 || cleanHex.length == 8) {
      final parsed = int.tryParse(cleanHex.length == 6 ? 'FF$cleanHex' : cleanHex, radix: 16);
      if (parsed != null) {
        final c = Color(parsed);
        return [c, Color.lerp(c, Colors.black, 0.45) ?? Colors.black];
      }
    }
    switch (themeId) {
      case 'royalNavy':
        return const [Color(0xFF1E3A8A), Color(0xFF0F172A)];
      case 'emeraldAcademic':
        return const [Color(0xFF065F46), Color(0xFF022C22)];
      case 'darkSlate':
        return const [Color(0xFF1E293B), Color(0xFF0F172A)];
      case 'amberClassic':
        return const [Color(0xFF78350F), Color(0xFF451A03)];
      case 'amethystPurple':
        return const [Color(0xFF4C1D95), Color(0xFF1E1B4B)];
      case 'customBrand':
        return [libraryAccent, Color.lerp(libraryAccent, Colors.black, 0.45) ?? Colors.black];
      case 'crimsonExecutive':
      default:
        return const [Color(0xFF881337), Color(0xFF4C0519)];
    }
  }

  Widget _buildDigitalSmartPass({
    required BuildContext context,
    required ThemeData theme,
    required StudentModel student,
    required dynamic plan,
    required String seatLabel,
    required String sectionName,
    required dynamic library,
    required String libraryName,
  }) {
    final templateAsync = ref.watch(idCardTemplateProvider);
    final savedSettings = templateAsync.value ?? const IdCardTemplateSettings();
    final activeTheme = savedSettings.customColorHex ?? savedSettings.cardTheme;
    final libAccentInt = library?.accentColor is int ? (library.accentColor as int) : 0;
    final effectiveAccentInt = libAccentInt != 0 ? libAccentInt : 0xFF1E3A8A;
    final gradientColors = _getThemeGradient(
      activeTheme,
      Color(effectiveAccentInt),
    );

    return RepaintBoundary(
      child: HolographicCard3D(
        isFlipped: _isPassFlipped,
        onFlipTap: _toggleCardFlip,
        borderRadius: BorderRadius.circular(20),
        front: _buildPassFront(
          student,
          plan,
          seatLabel,
          sectionName,
          library,
          libraryName,
          theme,
          gradientColors: gradientColors,
          savedSettings: savedSettings,
        ),
        back: _buildPassBack(
          student,
          library,
          libraryName,
          theme,
          seatLabel: seatLabel,
          gradientColors: gradientColors,
          savedSettings: savedSettings,
        ),
      ),
    );
  }

  Widget _buildPassFront(
    StudentModel student,
    dynamic plan,
    String seatLabel,
    String sectionName,
    dynamic library,
    String libraryName,
    ThemeData theme, {
    required List<Color> gradientColors,
    IdCardTemplateSettings savedSettings = const IdCardTemplateSettings(),
  }) {
    final photoUrl = student.photoUrl;
    final studentName = student.name;
    final prefix = (library is LibraryModel && library.membershipPrefix.isNotEmpty) ? library.membershipPrefix : 'CC';
    final membershipId = student.membershipNumber?.isNotEmpty == true
        ? student.membershipNumber!
        : '$prefix${student.id.length >= 8 ? student.id.substring(0, 8).toUpperCase() : student.id.toUpperCase()}';

    final daysLeft = student.daysRemaining ?? 0;
    final totalDays = (student.planStartDate != null && student.planEndDate != null)
        ? student.planEndDate!.difference(student.planStartDate!).inDays
        : 30;
    final progress = totalDays > 0 ? (daysLeft / totalDays).clamp(0.0, 1.0) : 0.0;
    final progressColor = daysLeft > 7
        ? const Color(0xFF10B981)
        : daysLeft > 0
            ? const Color(0xFFF59E0B)
            : const Color(0xFFEF4444);

    final l10n = AppLocalizations.of(context);
    final status = student.effectiveStatusWithGrace(_gracePeriodDays);
    final (statusColor, statusLabel, statusIcon) = switch (status) {
      MembershipStatus.active => (const Color(0xFF10B981), l10n?.activePassBadge ?? 'ACTIVE PASS', Icons.verified_rounded),
      MembershipStatus.grace => (const Color(0xFFF59E0B), 'GRACE PERIOD', Icons.hourglass_top_rounded),
      MembershipStatus.expired => (const Color(0xFFEF4444), 'EXPIRED', Icons.error_outline_rounded),
      MembershipStatus.blocked => (const Color(0xFFEF4444), 'LOCKED / BLOCKED', Icons.gpp_bad_rounded),
      MembershipStatus.inactive || MembershipStatus.archived => (const Color(0xFFEF4444), l10n?.inactivePassBadge ?? 'INACTIVE PASS', Icons.cancel_outlined),
      _ => (const Color(0xFF6366F1), 'PENDING', Icons.schedule_rounded),
    };

    final logoUrl = (library != null && (library.logoUrl as String?)?.isNotEmpty == true)
        ? library.logoUrl as String
        : '';
    final logoProvider = logoUrl.isNotEmpty ? ImageService.getImageProvider(logoUrl) : null;

    return Stack(
      children: [
        Container(
          constraints: const BoxConstraints(minHeight: 278),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: gradientColors,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: statusColor.withValues(alpha: 0.75), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: statusColor.withValues(alpha: 0.22),
                blurRadius: 14,
                spreadRadius: 1.0,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: const Color(0xFF0F172A).withValues(alpha: 0.6),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            border: Border.all(color: const Color(0xFF818CF8).withValues(alpha: 0.6), width: 1.2),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.2),
                                blurRadius: 4,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: logoProvider != null
                              ? Image(
                                  image: logoProvider,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) => const Center(
                                    child: Icon(Icons.school_rounded, color: Color(0xFF4F46E5), size: 18),
                                  ),
                                )
                              : const Center(
                                  child: Icon(Icons.school_rounded, color: Color(0xFF4F46E5), size: 18),
                                ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                libraryName.toUpperCase(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.8,
                                ),
                              ),
                              Text(
                                l10n?.studentSmartAccessCard ?? 'STUDENT SMART ACCESS CARD',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Color(0xFF94A3B8),
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3.5),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.22),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: statusColor.withValues(alpha: 0.75), width: 1.1),
                      boxShadow: [
                        BoxShadow(
                          color: statusColor.withValues(alpha: 0.25),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(statusIcon, size: 11, color: statusColor),
                        const SizedBox(width: 4),
                        Text(
                          statusLabel,
                          style: TextStyle(
                            color: statusColor,
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
          const SizedBox(height: 14),
          // Student Profile Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (savedSettings.showPhoto) ...[
                Column(
                  children: [
                    Builder(
                      builder: (context) {
                        final cardPhotoProvider = ImageService.getImageProvider(photoUrl);
                        return CircleAvatar(
                          radius: 34,
                          backgroundColor: const Color(0xFF312E81),
                          child: ClipOval(
                            child: cardPhotoProvider != null
                                ? Image(
                                    image: cardPhotoProvider,
                                    width: 68,
                                    height: 68,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) => Center(
                                      child: Text(
                                        studentName.isNotEmpty ? studentName[0].toUpperCase() : 'S',
                                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                                      ),
                                    ),
                                  )
                                : Center(
                                    child: Text(
                                      studentName.isNotEmpty ? studentName[0].toUpperCase() : 'S',
                                      style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                                    ),
                                  ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: statusColor.withValues(alpha: 0.45)),
                      ),
                      child: Text(
                        switch (status) {
                          MembershipStatus.active => l10n?.verifiedBadge ?? 'VERIFIED',
                          MembershipStatus.grace => 'GRACE',
                          MembershipStatus.expired => 'EXPIRED',
                          MembershipStatus.blocked => 'BLOCKED',
                          MembershipStatus.inactive || MembershipStatus.archived => 'INACTIVE',
                          _ => 'PENDING',
                        },
                        style: TextStyle(
                          color: status == MembershipStatus.active
                              ? const Color(0xFF34D399)
                              : statusColor,
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Anti-Screenshot Live Clock Ticker (ONLY when Active; static status badge otherwise)
                    if (status == MembershipStatus.active)
                      _LivePassClockBadge(
                        borderColor: statusColor.withValues(alpha: 0.5),
                        dotColor: statusColor,
                        textColor: const Color(0xFFE2E8F0),
                        fontSize: 7.5,
                        showDot: true,
                      )
                    else
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: statusColor.withValues(alpha: 0.5),
                            width: 0.7,
                          ),
                        ),
                        child: Text(
                          status == MembershipStatus.grace
                              ? 'GRACE HOLD'
                              : (status == MembershipStatus.expired
                                  ? 'EXPIRED'
                                  : (status == MembershipStatus.pending ? 'PENDING' : 'PASS INACTIVE')),
                          style: TextStyle(
                            color: statusColor,
                            fontSize: 7.5,
                            fontFamily: 'monospace',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 14),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      studentName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 3),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFF4338CA).withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'ID: $membershipId',
                        style: const TextStyle(
                          color: Color(0xFFC7D2FE),
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (student.phone.isNotEmpty)
                      Text(
                        'Phone: ${student.phone}',
                        style: const TextStyle(color: Color(0xFFCBD5E1), fontSize: 11),
                      ),
                    if (student.college.isNotEmpty)
                      Text(
                        'College: ${student.college}',
                        style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 10),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    if (student.course.isNotEmpty)
                      Text(
                        'Course: ${student.course}',
                        style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 10),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        if (savedSettings.showSeat && student.seatId != null && student.seatId!.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0284C7).withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: const Color(0xFF0284C7).withValues(alpha: 0.4)),
                            ),
                            child: Text(
                              'SEAT: ${SeatHelper.formatSeatNumberOnly(seatId: student.seatId, rawLabel: seatLabel)}',
                              style: const TextStyle(
                                color: Color(0xFF38BDF8),
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        if (student.isCurrentlyFrozen)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF59E0B).withValues(alpha: 0.25),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: const Color(0xFFF59E0B)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.ac_unit_rounded, size: 10, color: Color(0xFFFCD34D)),
                                const SizedBox(width: 3),
                                Text(
                                  student.freezeEndDate != null
                                      ? 'FROZEN: Resumes ${DateFormat('dd MMM').format(student.freezeEndDate!.add(const Duration(days: 1)))}'
                                      : 'PASS FROZEN',
                                  style: const TextStyle(
                                    color: Color(0xFFFCD34D),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ],
                            ),
                          )
                        else if (savedSettings.showValidTill && student.planEndDate != null)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF59E0B).withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: const Color(0xFFF59E0B).withValues(alpha: 0.4)),
                            ),
                            child: Text(
                              '${l10n?.validTillPrefix ?? "VALID TILL"}: ${DateFormat('dd MMM yyyy').format(student.planEndDate!)}',
                              style: const TextStyle(
                                color: Color(0xFFFCD34D),
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        if (student.hasPowerSurcharge)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEAB308).withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: const Color(0xFFEAB308).withValues(alpha: 0.5)),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.bolt_rounded, size: 10, color: Color(0xFFFDE047)),
                                SizedBox(width: 2),
                                Text(
                                  'AC POWER',
                                  style: TextStyle(
                                    color: Color(0xFFFDE047),
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(color: Color(0xFF334155), height: 1),
          const SizedBox(height: 10),
          // Progress bar & Settled indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  student.isCurrentlyFrozen
                      ? (student.freezeEndDate != null
                          ? 'Pass Frozen • Resumes ${DateFormat('dd MMM yyyy').format(student.freezeEndDate!.add(const Duration(days: 1)))}'
                          : 'Pass Frozen (Study Leave)')
                      : (daysLeft == 1
                          ? (AppLocalizations.of(context)?.oneDayRemaining ?? '1 Day Remaining')
                          : (daysLeft > 1
                              ? '$daysLeft Days Remaining'
                              : (daysLeft == 0 && student.planEndDate != null
                                  ? 'Expires Today'
                                  : (student.planEndDate != null
                                      ? 'Expired ${-daysLeft}d ago'
                                      : (student.seatId != null ? 'Admission Approved • Awaiting Fee' : 'No Active Plan'))))),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: student.isCurrentlyFrozen ? const Color(0xFFFCD34D) : progressColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Row(
                children: [
                  if ((student.pendingDueBalance ?? 0) > 0) ...[
                    const Icon(Icons.warning_amber_rounded, size: 12, color: Color(0xFFF59E0B)),
                    const SizedBox(width: 4),
                    Text(
                      'Due ₹${(student.pendingDueBalance ?? 0).toStringAsFixed(0)} Pending',
                      style: const TextStyle(
                        color: Color(0xFFFBBF24),
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ] else if (student.planEndDate == null ||
                      student.effectiveStatusWithGrace(_gracePeriodDays) == MembershipStatus.inactive ||
                      student.effectiveStatusWithGrace(_gracePeriodDays) == MembershipStatus.pending) ...[
                    const Icon(Icons.schedule_rounded, size: 12, color: Color(0xFFF59E0B)),
                    const SizedBox(width: 4),
                    Text(
                      plan != null ? 'Fee ₹${plan.price.toStringAsFixed(0)} Pending' : 'Payment Awaiting',
                      style: const TextStyle(
                        color: Color(0xFFFDE68A),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ] else ...[
                    const Icon(Icons.check_circle_rounded, size: 12, color: Color(0xFF10B981)),
                    const SizedBox(width: 4),
                    Text(
                      plan != null ? '₹${plan.price.toStringAsFixed(0)} ${l10n?.feeSettledLabel ?? "Settled"}' : (l10n?.activePassBadge ?? 'Active Pass'),
                      style: const TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              color: progressColor,
              backgroundColor: const Color(0xFF334155),
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 12),
          // Flip hint footer
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.flip_to_back_rounded, size: 12, color: Colors.white.withValues(alpha: 0.6)),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  AppLocalizations.of(context)?.tapCardToFlip ?? 'Tap card to flip for Barcode & Emergency Contacts 🔄',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
        // Subtle 3D Watermark of Organization Logo in Background (Dead Center)
        if (logoProvider != null)
          Positioned.fill(
            child: Center(
              child: IgnorePointer(
                child: Opacity(
                  opacity: 0.08,
                  child: ClipOval(
                    child: Image(
                      image: logoProvider,
                      width: 140,
                      height: 140,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildPassBack(
    StudentModel student,
    dynamic library,
    String libraryName,
    ThemeData theme, {
    String seatLabel = '',
    required List<Color> gradientColors,
    IdCardTemplateSettings savedSettings = const IdCardTemplateSettings(),
  }) {
    final prefix = (library is LibraryModel && library.membershipPrefix.isNotEmpty) ? library.membershipPrefix : 'CC';
    final membershipId = student.membershipNumber?.isNotEmpty == true
        ? student.membershipNumber!
        : '$prefix${student.id.length >= 8 ? student.id.substring(0, 8).toUpperCase() : student.id.toUpperCase()}';

    final status = student.effectiveStatusWithGrace(_gracePeriodDays);
    final statusColor = switch (status) {
      MembershipStatus.active => const Color(0xFF10B981),
      MembershipStatus.grace => const Color(0xFFF59E0B),
      MembershipStatus.expired || MembershipStatus.blocked => const Color(0xFFEF4444),
      _ => const Color(0xFF6366F1),
    };

    final logoUrl = (library != null && (library.logoUrl as String?)?.isNotEmpty == true)
        ? library.logoUrl as String
        : '';
    final logoProvider = logoUrl.isNotEmpty ? ImageService.getImageProvider(logoUrl) : null;

    return Stack(
      children: [
        Container(
          constraints: const BoxConstraints(minHeight: 278),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: gradientColors,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: statusColor.withValues(alpha: 0.75), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: statusColor.withValues(alpha: 0.22),
                blurRadius: 14,
                spreadRadius: 1.0,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: const Color(0xFF0F172A).withValues(alpha: 0.6),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Text(
                  'TERMS OF ACCESS & CONDUCT',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Color(0xFF38BDF8),
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Text(
                'Issued: ${student.createdAt != null ? DateFormat('dd MMM yyyy').format(student.createdAt!) : 'Active'}',
                style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 9),
              ),
            ],
          ),
          const SizedBox(height: 6),
          // Dynamic Clean Summary Rules from Settings or Library
          if (savedSettings.showRules) ...[
            ...IdCardTemplateSettings.resolveSummaryRules(
              customRulesText: savedSettings.customRulesText,
              libraryRulesText: library is LibraryModel ? library.rulesText : null,
              maxRules: 2,
            ).map((rule) => Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('• ', style: TextStyle(color: Color(0xFF38BDF8), fontSize: 9.5)),
                      Expanded(
                        child: Text(
                          rule,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Color(0xFFCBD5E1), fontSize: 9.5, height: 1.2),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
          // Guardian & Blood Group in unified single compact row to prevent height overflow
          if ((savedSettings.showFatherName && student.fatherName.isNotEmpty) ||
              (savedSettings.showBloodGroup && student.bloodGroup != null && student.bloodGroup!.isNotEmpty))
            Padding(
              padding: const EdgeInsets.only(bottom: 4, top: 1),
              child: Row(
                children: [
                  if (savedSettings.showFatherName && student.fatherName.isNotEmpty) ...[
                    const Text('• ', style: TextStyle(color: Color(0xFF38BDF8), fontSize: 9.5)),
                    Expanded(
                      child: Text('Guardian: ${student.fatherName}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Color(0xFFCBD5E1), fontSize: 9.5)),
                    ),
                  ],
                  if (savedSettings.showBloodGroup && student.bloodGroup != null && student.bloodGroup!.isNotEmpty) ...[
                    if (savedSettings.showFatherName && student.fatherName.isNotEmpty) const SizedBox(width: 8),
                    const Text('• ', style: TextStyle(color: Color(0xFF38BDF8), fontSize: 9.5)),
                    Text('Blood: ${student.bloodGroup}',
                        style: const TextStyle(color: Color(0xFFCBD5E1), fontSize: 9.5)),
                  ],
                ],
              ),
            ),
          if (savedSettings.showEmergencyContact || savedSettings.showHelpline) ...[
            const SizedBox(height: 4),
            // Emergency Red Strip
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFEF4444).withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: const Color(0xFFEF4444).withValues(alpha: 0.4)),
              ),
              child: Row(
                children: [
                  if (savedSettings.showEmergencyContact)
                    Expanded(
                      child: Text(
                        'EMERGENCY: ${student.emergencyContact.isNotEmpty ? student.emergencyContact : student.phone}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFFFCA5A5),
                          fontSize: 9.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  if (savedSettings.showEmergencyContact && savedSettings.showHelpline)
                    const SizedBox(width: 6),
                  if (savedSettings.showHelpline)
                    Expanded(
                      child: Text(
                        'Reception: ${(library is LibraryModel && library.helplineNumber.isNotEmpty) ? library.helplineNumber : (library is LibraryModel && library.contact.isNotEmpty ? library.contact : "Desk")}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: savedSettings.showEmergencyContact ? TextAlign.end : TextAlign.start,
                        style: const TextStyle(
                          color: Color(0xFFCBD5E1),
                          fontSize: 9,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 6),
          // QR Barcode & Seal Row
          Row(
            children: [
              if (savedSettings.showQrCode)
              GestureDetector(
                onTap: () => _showEnlargedQrDialog(
                  context,
                  student: student,
                  membershipId: membershipId,
                  seatLabel: seatLabel,
                  libraryName: libraryName,
                  library: library,
                ),
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
                        ),
                        child: QrImageView(
                          data: jsonEncode({
                            'type': 'STUDENT_PASS',
                            'id': student.id,
                            'lib': library?.id ?? '',
                            'name': student.name,
                            'memNo': membershipId,
                            'phone': student.phone,
                            'bloodGroup': student.bloodGroup ?? '',
                            'emergency': student.emergencyContact,
                            'seat': seatLabel.isNotEmpty ? seatLabel : (student.seatId ?? 'Unassigned'),
                            'expiry': student.planEndDate != null ? DateFormat('dd/MM/yyyy').format(student.planEndDate!) : 'Active',
                            'isFrozen': student.isCurrentlyFrozen,
                          }),
                          size: 60,
                          eyeStyle: const QrEyeStyle(eyeShape: QrEyeShape.square, color: Colors.black),
                          dataModuleStyle: const QrDataModuleStyle(dataModuleShape: QrDataModuleShape.square, color: Colors.black),
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        '🔍 Tap to Zoom',
                        style: TextStyle(
                          color: Color(0xFF38BDF8),
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          membershipId,
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (status == MembershipStatus.active)
                          _LivePassClockBadge(
                            borderColor: const Color(0xFF10B981).withValues(alpha: 0.45),
                            dotColor: const Color(0xFF10B981),
                            textColor: const Color(0xFF6EE7B7),
                            fontSize: 8,
                            showDot: false,
                          )
                        else
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(
                                color: (status == MembershipStatus.grace
                                        ? const Color(0xFFF59E0B)
                                        : const Color(0xFFEF4444))
                                    .withValues(alpha: 0.55),
                                width: 0.6,
                              ),
                            ),
                            child: Text(
                              status == MembershipStatus.grace
                                  ? 'GRACE HOLD'
                                  : (status == MembershipStatus.expired
                                      ? 'EXPIRED'
                                      : (status == MembershipStatus.pending ? 'PENDING' : 'PASS INACTIVE')),
                              style: TextStyle(
                                color: status == MembershipStatus.grace
                                    ? const Color(0xFFFCD34D)
                                    : const Color(0xFFFCA5A5),
                                fontSize: 8,
                                fontFamily: 'monospace',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Official property of $libraryName. Card must be presented upon request.',
                      style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 9),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Flip back hint
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.flip_to_front_rounded, size: 11, color: Colors.white.withValues(alpha: 0.6)),
              const SizedBox(width: 5),
              Text(
                AppLocalizations.of(context)?.tapCardToFlipBack ?? 'Tap card to flip back 🔄',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6),
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
        // Subtle 3D Watermark of Organization Logo in Background (Dead Center)
        if (logoProvider != null)
          Positioned.fill(
            child: Center(
              child: IgnorePointer(
                child: Opacity(
                  opacity: 0.08,
                  child: ClipOval(
                    child: Image(
                      image: logoProvider,
                      width: 140,
                      height: 140,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  void _showEnlargedQrDialog(
    BuildContext context, {
    required StudentModel student,
    required String membershipId,
    required String seatLabel,
    required String libraryName,
    dynamic library,
  }) {
    final qrData = jsonEncode({
      'type': 'STUDENT_PASS',
      'id': student.id,
      'lib': library?.id ?? '',
      'name': student.name,
      'memNo': membershipId,
      'phone': student.phone,
      'bloodGroup': student.bloodGroup ?? '',
      'emergency': student.emergencyContact,
      'seat': seatLabel.isNotEmpty ? seatLabel : (student.seatId ?? 'Unassigned'),
      'expiry': student.planEndDate != null
          ? DateFormat('dd/MM/yyyy').format(student.planEndDate!)
          : 'Active',
    });

    showDialog(
      context: context,
      useRootNavigator: true,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Container(
          padding: const EdgeInsets.all(24),
          constraints: const BoxConstraints(maxWidth: 360),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Student QR Pass',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        Text(
                          membershipId,
                          style: TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: QrImageView(
                  data: qrData,
                  version: QrVersions.auto,
                  size: 220,
                  eyeStyle: const QrEyeStyle(
                    eyeShape: QrEyeShape.square,
                    color: Color(0xFF0F172A),
                  ),
                  dataModuleStyle: const QrDataModuleStyle(
                    dataModuleShape: QrDataModuleShape.square,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                student.name,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                'Desk: ${seatLabel.isNotEmpty ? seatLabel : (student.seatId ?? "Seat Assigned")} • $libraryName',
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.qr_code_scanner_rounded, size: 16, color: Color(0xFF10B981)),
                    SizedBox(width: 6),
                    Text(
                      'Ready for Biometric & Desk Scanner',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF059669),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPendingSeatChangeCard({
    required BuildContext context,
    required ThemeData theme,
    required String libraryId,
    required Map<String, dynamic> pendingData,
  }) {
    final isDark = theme.brightness == Brightness.dark;
    final requestId = (pendingData['id'] ?? pendingData['requestId'] ?? '').toString();
    final targetLabel = SeatHelper.formatSeatLabel(
      seatId: pendingData['targetSeatId'] as String?,
      rawLabel: pendingData['targetSeatLabel'] as String?,
    );
    final targetSec = (pendingData['targetSectionName'] as String?) ?? 'Cozy Hall';
    final reason = (pendingData['reason'] as String?)?.trim();
    final ts = pendingData['createdAt'] as Timestamp?;
    final createdDate = ts?.toDate();

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2E200C) : const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFF59E0B).withValues(alpha: isDark ? 0.6 : 0.45),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF59E0B).withValues(alpha: 0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.hourglass_top_rounded, color: Color(0xFFD97706), size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Seat Change Request In Progress',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.5,
                    color: isDark ? const Color(0xFFFDE68A) : const Color(0xFF78350F),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF78350F) : const Color(0xFFFDE68A),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'WAITING FOR ADMIN',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    color: isDark ? const Color(0xFFFDE68A) : const Color(0xFF78350F),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Requested Desk: $targetLabel ($targetSec)',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: isDark ? const Color(0xFFFCD34D) : const Color(0xFF92400E),
            ),
          ),
          if (reason != null && reason.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              'Reason: "$reason"',
              style: TextStyle(
                fontSize: 12,
                color: isDark ? Colors.grey.shade300 : Colors.grey.shade800,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
          const SizedBox(height: 10),
          Divider(height: 1, color: const Color(0xFFF59E0B).withValues(alpha: 0.3)),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                createdDate != null
                    ? 'Submitted: ${DateFormat("dd MMM, hh:mm a").format(createdDate)}'
                    : 'Submitted to library admin',
                style: TextStyle(
                  fontSize: 11.5,
                  color: isDark ? Colors.grey.shade400 : Colors.grey.shade700,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      foregroundColor: theme.colorScheme.primary,
                    ),
                    icon: const Icon(Icons.map_rounded, size: 15),
                    label: const Text('View Map', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                    onPressed: () {
                      HapticFeedback.selectionClick();
                      context.push(Routes.studentSeatMap);
                    },
                  ),
                  if (requestId.isNotEmpty) ...[
                    const SizedBox(width: 4),
                    TextButton.icon(
                      style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        foregroundColor: Colors.red.shade700,
                      ),
                      icon: const Icon(Icons.cancel_outlined, size: 15),
                      label: const Text('Cancel', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      onPressed: () => _confirmCancelSeatChange(context, libraryId, requestId),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _confirmCancelSeatChange(
    BuildContext context,
    String libraryId,
    String requestId,
  ) async {
    HapticFeedback.mediumImpact();
    final confirm = await showModalBottomSheet<bool>(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const CircleAvatar(
                radius: 28,
                backgroundColor: Color(0xFFFEE2E2),
                child: Icon(Icons.cancel_outlined, size: 30, color: Colors.red),
              ),
              const SizedBox(height: 12),
              const Text(
                'Cancel Seat Change Request?',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Are you sure you want to cancel your pending seat change request? You can select another available desk at any time.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, height: 1.4, color: Colors.grey.shade700),
              ),
              const SizedBox(height: 20),
              FilledButton(
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  backgroundColor: Colors.red.shade700,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('Cancel Request'),
              ),
              const SizedBox(height: 8),
              TextButton(
                style: TextButton.styleFrom(
                  minimumSize: const Size.fromHeight(44),
                ),
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Keep Current Request'),
              ),
            ],
          ),
        ),
      ),
    );

    if (confirm == true) {
      try {
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(libraryId)
            .collection('requests')
            .doc(requestId)
            .delete();
        ref.invalidate(studentPendingSeatChangeProvider);
        if (context.mounted) {
          HapticFeedback.lightImpact();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Seat change request cancelled.'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      } catch (e) {
        if (context.mounted) {
          AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'seat');
        }
      }
    }
  }

  Widget _buildRejectedRequestBanner({
    required BuildContext context,
    required ThemeData theme,
    required Map<String, dynamic> rejectedData,
    required StudentModel student,
    required LibraryModel? library,
  }) {
    final isDark = theme.brightness == Brightness.dark;
    final requestId = (rejectedData['id'] ?? '').toString();
    final type = (rejectedData['type'] ?? 'request').toString().toLowerCase();
    final reqTitle = switch (type) {
      'renewal' || 'plan_renewal' => 'Plan Renewal Request',
      'registration' || 'newregistration' => 'Admission Application',
      'seat_change' || 'seatchange' => 'Seat Change Request',
      'profile_update' => 'Profile Update Request',
      _ => 'Request',
    };
    final reason = (rejectedData['rejectionReason'] ?? 'Application could not be approved at this time.').toString().trim();
    final rejectedAtTs = rejectedData['rejectedAt'] as Timestamp? ?? rejectedData['processedAt'] as Timestamp?;
    final dateStr = rejectedAtTs != null ? DateFormat('dd MMM, hh:mm a').format(rejectedAtTs.toDate()) : null;

    final primaryRed = const Color(0xFFDC2626);
    final bgColor = isDark ? const Color(0xFF2D1214) : const Color(0xFFFEF2F2);
    final borderColor = isDark ? const Color(0xFF991B1B) : const Color(0xFFFECACA);

    final cleanContact = (library?.effectiveContact ?? library?.phone ?? '').replaceAll(RegExp(r'\D'), '');

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: primaryRed.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: primaryRed.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.cancel_outlined, color: primaryRed, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$reqTitle Update • Action Required',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: isDark ? const Color(0xFFFCA5A5) : const Color(0xFF991B1B),
                      ),
                    ),
                    if (dateStr != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        'Recorded on $dateStr',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: isDark ? Colors.white60 : Colors.black54,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close_rounded, size: 20),
                tooltip: 'Dismiss notice',
                onPressed: () {
                  HapticFeedback.lightImpact();
                  setState(() {
                    _dismissedRejectedRequests.add(requestId);
                  });
                  SharedPreferences.getInstance().then((prefs) {
                    prefs.setBool('dismissed_rejected_$requestId', true);
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: isDark ? Colors.black26 : Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: borderColor.withValues(alpha: 0.7)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline_rounded, color: primaryRed, size: 16),
                const SizedBox(width: 8),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 13,
                        color: isDark ? Colors.white70 : Colors.black87,
                        fontFamily: theme.textTheme.bodyMedium?.fontFamily,
                      ),
                      children: [
                        const TextSpan(
                          text: 'Note from Reception: ',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(
                          text: '"$reason"',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: isDark ? const Color(0xFFF87171) : primaryRed,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF16A34A),
                  side: const BorderSide(color: Color(0xFF16A34A)),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                icon: const Icon(Icons.chat_bubble_outline, size: 16),
                label: const Text('Contact Reception 💬', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold)),
                onPressed: () async {
                  HapticFeedback.lightImpact();
                  final message = 'Hello ${library?.name ?? 'Reception'}, my $reqTitle was not approved (Reason: "$reason"). Please help me with the next steps.';
                  final clean = cleanContact.startsWith('91') ? cleanContact : '91$cleanContact';
                  final uri = Uri.parse('https://wa.me/$clean?text=${Uri.encodeComponent(message)}');
                  try {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  } catch (_) {}
                },
              ),
              if (type == 'renewal' || type == 'plan_renewal')
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: theme.colorScheme.onPrimary,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.autorenew_rounded, size: 16),
                  label: const Text('Re-apply / Change Plan', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold)),
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    context.push(Routes.studentRenew);
                  },
                )
              else if (type == 'seat_change' || type == 'seatchange')
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: theme.colorScheme.onPrimary,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.event_seat_rounded, size: 16),
                  label: const Text('Select Another Desk', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold)),
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    context.push(Routes.studentSeatMap);
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDaysRemainingRingCard(
    BuildContext context,
    ThemeData theme,
    StudentModel student,
    PlanModel? plan,
  ) {
    final isDark = theme.brightness == Brightness.dark;
    final end = student.planEndDate!;
    final now = DateTime.now();
    final todayMid = DateTime(now.year, now.month, now.day);
    final endMid = DateTime(end.year, end.month, end.day);
    final daysLeft = endMid.difference(todayMid).inDays;

    final fallbackDays = plan == null
        ? 30
        : (plan.durationUnit == DurationUnit.months
            ? plan.duration * 30
            : (plan.durationUnit == DurationUnit.weeks ? plan.duration * 7 : plan.duration));
    final start = student.planStartDate ?? end.subtract(Duration(days: fallbackDays));
    final totalDays = endMid.difference(DateTime(start.year, start.month, start.day)).inDays.clamp(1, 3650);
    final progress = (daysLeft / totalDays).clamp(0.0, 1.0);

    final Color ringColor = daysLeft <= 0
        ? const Color(0xFFEF4444)
        : (daysLeft <= 7 ? const Color(0xFFEA580C) : const Color(0xFF059669));
    final planLabel = student.customPlanName?.isNotEmpty == true
        ? student.customPlanName!
        : (plan?.displayName ?? 'Active Membership');

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: ringColor.withValues(alpha: isDark ? 0.4 : 0.25),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.16 : 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 56,
            height: 56,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 54,
                  height: 54,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 5.5,
                    backgroundColor: ringColor.withValues(alpha: 0.14),
                    valueColor: AlwaysStoppedAnimation<Color>(ringColor),
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      daysLeft >= 0 ? '$daysLeft' : '0',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                        color: ringColor,
                        height: 1.0,
                      ),
                    ),
                    Text(
                      daysLeft == 1 ? 'day' : 'days',
                      style: TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  planLabel,
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  daysLeft < 0
                      ? 'Expired on ${DateFormat('dd MMM yyyy').format(end)}'
                      : (daysLeft == 0
                          ? 'Expires Today (${DateFormat('dd MMM yyyy').format(end)})'
                          : 'Valid till ${DateFormat('dd MMM yyyy').format(end)} • $daysLeft of $totalDays days left'),
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          if (daysLeft <= 7) ...[
            const SizedBox(width: 8),
            FilledButton.tonal(
              onPressed: () => context.push(Routes.studentRenew),
              style: FilledButton.styleFrom(
                visualDensity: VisualDensity.compact,
                backgroundColor: ringColor.withValues(alpha: 0.14),
                foregroundColor: ringColor,
              ),
              child: const Text('Renew', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRequestStatusTracker(ThemeData theme, {required bool isDeskPayment}) {
    final activeColor = isDeskPayment ? const Color(0xFF0284C7) : const Color(0xFF059669);
    Widget stepDot({required String label, required bool done, required bool active}) {
      final color = done || active ? activeColor : theme.colorScheme.outlineVariant;
      return Expanded(
        child: Column(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: done ? activeColor : (active ? activeColor.withValues(alpha: 0.15) : Colors.transparent),
                shape: BoxShape.circle,
                border: Border.all(color: color, width: 1.8),
              ),
              child: Icon(
                done ? Icons.check_rounded : (active ? Icons.hourglass_bottom_rounded : Icons.circle_outlined),
                size: 12,
                color: done ? Colors.white : color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: done || active ? FontWeight.w700 : FontWeight.w500,
                color: done || active ? activeColor : theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          stepDot(label: 'Submitted', done: true, active: false),
          Expanded(child: Divider(color: activeColor.withValues(alpha: 0.5), thickness: 1.5)),
          stepDot(label: isDeskPayment ? 'Pay at Desk' : 'Admin Review', done: false, active: true),
          Expanded(child: Divider(color: theme.colorScheme.outlineVariant, thickness: 1.5)),
          stepDot(label: 'Receipt Ready', done: false, active: false),
        ],
      ),
    );
  }

  Widget _buildPendingRenewalCard({
    required BuildContext context,
    required ThemeData theme,
    required String libraryId,
    required Map<String, dynamic> pendingData,
    required StudentModel student,
    required LibraryModel? library,
  }) {
    final isDark = theme.brightness == Brightness.dark;
    final requestId = (pendingData['id'] ?? pendingData['requestId'] ?? '').toString();
    final planName = (pendingData['requestedPlanName'] ?? 'Membership Plan').toString();
    final amount = (pendingData['amount'] as num?)?.toDouble() ?? 0.0;
    final status = (pendingData['status'] ?? 'pending').toString().toLowerCase();
    final isDeskPayment = status == 'desk_payment_pending' ||
        (pendingData['paymentMethod'] ?? '').toString().toLowerCase().contains('cash') ||
        (pendingData['paymentMethod'] ?? '').toString().toLowerCase().contains('desk');
    final refNumber = (pendingData['referenceNumber'] ?? '').toString().trim();
    final ts = pendingData['createdAt'] as Timestamp?;
    final createdDate = ts?.toDate();
    final seatLabel = SeatHelper.formatSeatLabel(seatId: student.seatId ?? student.previousSeatId);

    final borderColor = isDeskPayment
        ? const Color(0xFF0284C7).withValues(alpha: isDark ? 0.6 : 0.45)
        : const Color(0xFF10B981).withValues(alpha: isDark ? 0.6 : 0.45);
    final bgColor = isDeskPayment
        ? (isDark ? const Color(0xFF0C243B) : const Color(0xFFF0F9FF))
        : (isDark ? const Color(0xFF063327) : const Color(0xFFF0FDF4));
    final headerTextColor = isDeskPayment
        ? (isDark ? const Color(0xFFBAE6FD) : const Color(0xFF0369A1))
        : (isDark ? const Color(0xFFA7F3D0) : const Color(0xFF065F46));
    final badgeBgColor = isDeskPayment
        ? (isDark ? const Color(0xFF0284C7) : const Color(0xFFBAE6FD))
        : (isDark ? const Color(0xFF059669) : const Color(0xFFA7F3D0));
    final badgeTextColor = isDeskPayment
        ? (isDark ? Colors.white : const Color(0xFF0369A1))
        : (isDark ? Colors.white : const Color(0xFF065F46));

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: (isDeskPayment ? const Color(0xFF0284C7) : const Color(0xFF10B981)).withValues(alpha: 0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isDeskPayment ? Icons.storefront_rounded : Icons.hourglass_top_rounded,
                color: isDeskPayment ? const Color(0xFF0284C7) : const Color(0xFF059669),
                size: 22,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  isDeskPayment ? 'Desk Renewal Registered' : 'Renewal Payment In Review',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.5,
                    color: headerTextColor,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: badgeBgColor,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  isDeskPayment ? 'PAY CASH AT RECEPTION' : 'PAYMENT UNDER REVIEW 🙏',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    color: badgeTextColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _buildRequestStatusTracker(theme, isDeskPayment: isDeskPayment),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      planName,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isDeskPayment
                          ? 'Please deposit fee at reception to activate pass'
                          : (refNumber.isNotEmpty && !refNumber.startsWith('Desk')
                              ? 'Payment Reference: $refNumber • Under Review'
                              : 'Payment received at bank • Pass activating shortly'),
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? Colors.grey.shade300 : Colors.grey.shade700,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: borderColor),
                ),
                child: Text(
                  '₹${amount.toStringAsFixed(0)}',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                    color: isDeskPayment ? const Color(0xFF0284C7) : const Color(0xFF059669),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(Icons.shield_rounded, size: 14, color: isDeskPayment ? const Color(0xFF0284C7) : const Color(0xFF059669)),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    student.seatId != null
                        ? 'Your allocated $seatLabel is locked & protected while request is active'
                        : 'Your pass will be activated immediately upon admin confirmation',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.grey.shade300 : Colors.grey.shade800,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Divider(height: 1, color: borderColor.withValues(alpha: 0.3)),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                createdDate != null
                    ? 'Submitted ${DateFormat('dd MMM, hh:mm a').format(createdDate)}'
                    : 'Submitted recently',
                style: TextStyle(
                  fontSize: 11,
                  color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (library?.whatsappNumber.isNotEmpty == true || library?.contact.isNotEmpty == true) ...[
                    TextButton.icon(
                      style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                        foregroundColor: const Color(0xFF25D366),
                      ),
                      icon: const Icon(Icons.chat_rounded, size: 14),
                      label: const Text('Contact Desk', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                      onPressed: () async {
                        final rawPhone = (library?.whatsappNumber.isNotEmpty == true
                                ? library!.whatsappNumber
                                : library?.contact ?? '')
                            .replaceAll(RegExp(r'\D'), '');
                        if (rawPhone.isNotEmpty) {
                          final targetPhone = rawPhone.length == 10 ? '91$rawPhone' : rawPhone;
                          final msg = Uri.encodeComponent(
                            'Hi, I have submitted a renewal request for $planName (₹${amount.toStringAsFixed(0)}). ${refNumber.isNotEmpty && !refNumber.startsWith("Desk") ? "UTR: $refNumber" : ""}\nPlease review and activate.',
                          );
                          final uri = Uri.parse('https://wa.me/$targetPhone?text=$msg');
                          try {
                            await launchUrl(uri, mode: LaunchMode.externalApplication);
                          } catch (_) {}
                        }
                      },
                    ),
                    const SizedBox(width: 4),
                  ],
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                      visualDensity: VisualDensity.compact,
                      foregroundColor: Colors.redAccent,
                    ),
                    icon: const Icon(Icons.cancel_outlined, size: 14),
                    label: const Text('Cancel', style: TextStyle(fontSize: 11)),
                    onPressed: () async {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('Cancel Renewal Request?'),
                          content: const Text(
                            'Are you sure you want to cancel this renewal request? You can submit another request or pay at the desk anytime.',
                          ),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Keep')),
                            FilledButton(
                              style: FilledButton.styleFrom(backgroundColor: Colors.red),
                              onPressed: () => Navigator.pop(ctx, true),
                              child: const Text('Cancel Request'),
                            ),
                          ],
                        ),
                      );
                      if (confirm == true) {
                        try {
                          await FirebaseFirestore.instance
                              .collection('libraries')
                              .doc(libraryId)
                              .collection('requests')
                              .doc(requestId)
                              .delete();
                          ref.invalidate(studentPendingRenewalProvider);
                          if (context.mounted) {
                            HapticFeedback.lightImpact();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Renewal request cancelled.'),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          }
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Error: $e')),
                            );
                          }
                        }
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPendingDueCard({
    required BuildContext context,
    required WidgetRef ref,
    required StudentModel student,
    required dynamic library,
    required ThemeData theme,
  }) {
    final due = (student.pendingDueBalance ?? 0).toDouble();
    final isDark = theme.brightness == Brightness.dark;
    final libraryId = library?.id ?? ref.read(currentLibraryIdProvider) ?? 'lib_cozy_corner';
    final libraryName = library?.name?.toString() ?? 'Study Library';
    
    // Dynamically watch Payment Methods settings configured by Admin
    final paymentSettings = ref.watch(paymentMethodsStreamProvider).value;
    final methods = (paymentSettings?['methods'] as List?)?.whereType<Map>().toList();
    final libMethods = library?.enabledPaymentMethods;
    final bool isUpiEnabled = methods != null && methods.isNotEmpty
        ? methods.any((m) => m['id'] == 'upi' && m['active'] == true)
        : (libMethods != null && libMethods.isNotEmpty ? libMethods.contains('upi') : true);
    final upiId = (paymentSettings?['upiId'] ?? library?.upiId ?? '').toString().trim();

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF291E0B) : const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFF59E0B).withValues(alpha: isDark ? 0.6 : 0.4),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF59E0B).withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF59E0B).withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.account_balance_wallet_rounded,
                  color: Color(0xFFD97706),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Outstanding Fee Balance',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14.5,
                      ),
                    ),
                    Text(
                      'Please clear dues to keep your desk reserved',
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFD97706),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '₹${due.toInt()}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(height: 1),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              if (isUpiEnabled && upiId.isNotEmpty)
                FilledButton.icon(
                  onPressed: () async {
                    final cleanName = Uri.encodeComponent(libraryName);
                    final cleanNote = Uri.encodeComponent('Due Fee Payment - ${student.name}');
                    final uri = Uri.parse(
                      'upi://pay?pa=$upiId&pn=$cleanName&am=${due.toStringAsFixed(2)}&cu=INR&tn=$cleanNote',
                    );
                    try {
                      if (await canLaunchUrl(uri)) {
                        await launchUrl(uri, mode: LaunchMode.externalApplication);
                      } else {
                        if (context.mounted) {
                          _showUpiCopyDialog(context, upiId, due);
                        }
                      }
                    } catch (_) {
                      if (context.mounted) {
                        _showUpiCopyDialog(context, upiId, due);
                      }
                    }
                  },
                  icon: const Icon(Icons.flash_on_rounded, size: 16),
                  label: const Text('Pay via UPI'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFD97706),
                    foregroundColor: Colors.white,
                    visualDensity: VisualDensity.compact,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              OutlinedButton.icon(
                onPressed: () {
                  _showSubmitDuePaymentSheet(
                    context: context,
                    ref: ref,
                    student: student,
                    dueAmount: due,
                    libraryId: libraryId,
                    paymentSettings: paymentSettings,
                    library: library,
                  );
                },
                icon: const Icon(Icons.upload_file_rounded, size: 16),
                label: const Text('Submit Payment Proof / Pay at Reception'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFD97706),
                  side: const BorderSide(color: Color(0xFFD97706)),
                  visualDensity: VisualDensity.compact,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showUpiCopyDialog(BuildContext context, String upiId, double amount) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.qr_code_rounded, color: Color(0xFFD97706)),
            SizedBox(width: 8),
            Text('Pay Outstanding Due'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Amount Due: ₹${amount.toInt()}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            const Text('UPI ID:'),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: SelectableText(
                      upiId,
                      style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF0F172A)),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.copy_rounded, size: 18),
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: upiId));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('UPI ID copied to clipboard!')),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Please copy the UPI ID above and complete the payment using any UPI app (GPay, PhonePe, Paytm). Once done, tap "Submit Payment Proof" or visit reception so our team can immediately activate your pass. 🙏',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showSubmitDuePaymentSheet({
    required BuildContext context,
    required WidgetRef ref,
    required StudentModel student,
    required double dueAmount,
    required String libraryId,
    Map<String, dynamic>? paymentSettings,
    LibraryModel? library,
  }) {
    final utrController = TextEditingController();
    final notesController = TextEditingController();
    String? paymentProofDataUrl;

    // Filter available payment modes dynamically based on admin settings
    final methods = (paymentSettings?['methods'] as List?)?.whereType<Map>().toList();
    final libMethods = library?.enabledPaymentMethods;
    final availableModes = <Map<String, String>>[];

    final bool hasUpi = methods != null && methods.isNotEmpty
        ? methods.any((m) => m['id'] == 'upi' && m['active'] == true)
        : (libMethods != null && libMethods.isNotEmpty ? libMethods.contains('upi') : true);

    final bool hasCash = methods != null && methods.isNotEmpty
        ? methods.any((m) => m['id'] == 'cash' && m['active'] == true)
        : (libMethods != null && libMethods.isNotEmpty ? libMethods.contains('cash') : true);

    final bool hasBank = methods != null && methods.isNotEmpty
        ? methods.any((m) => m['id'] == 'bank' && m['active'] == true)
        : (libMethods != null && libMethods.isNotEmpty ? libMethods.contains('bank') : false);

    if (hasUpi) {
      availableModes.add({'value': 'UPI / Online', 'label': 'UPI / Online Payment'});
    }
    if (hasCash) {
      availableModes.add({'value': 'Cash at Desk', 'label': 'Paid Cash at Reception'});
    }
    if (hasBank) {
      availableModes.add({'value': 'Bank Transfer / NEFT', 'label': 'Bank Transfer / NEFT'});
    }
    if (availableModes.isEmpty) {
      availableModes.add({'value': 'Cash at Desk', 'label': 'Paid Cash at Reception'});
    }

    String selectedMode = availableModes.first['value']!;
    bool isSubmitting = false;

    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (bCtx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          final isCash = selectedMode == 'Cash at Desk';
          final isBank = selectedMode == 'Bank Transfer / NEFT';

          String fieldLabel = '12-Digit UPI Transaction ID / UTR Number';
          String fieldHint = 'e.g. 421098234120';
          String fieldHelper = 'Find the 12-digit UTR in your payment app';
          IconData fieldIcon = Icons.qr_code_scanner_rounded;

          if (isCash) {
            fieldLabel = 'Staff Name / Received By at Counter (Optional)';
            fieldHint = 'e.g. Paid to Rahul Sir at reception';
            fieldHelper = 'Name of library desk staff who received the cash';
            fieldIcon = Icons.person_pin_circle_outlined;
          } else if (isBank) {
            fieldLabel = 'Bank Transfer / NEFT / IMPS Reference Number';
            fieldHint = 'e.g. IMPS/NEFT Ref: 202611210045';
            fieldHelper = 'Enter transaction or UTR number from bank receipt';
            fieldIcon = Icons.account_balance_outlined;
          }

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 540),
              child: Padding(
                padding: EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 20,
                  bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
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
                            color: Colors.grey.withValues(alpha: 0.4),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const Icon(Icons.receipt_long_rounded, color: Color(0xFFD97706)),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: Text(
                              'Submit Due Clearance Details',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => Navigator.pop(ctx),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Clearing Outstanding Balance of ₹${dueAmount.toInt()}',
                        style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFFD97706)),
                      ),
                      const SizedBox(height: 16),

                      // Payment Mode Dropdown
                      const Text('Payment Mode', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                      const SizedBox(height: 6),
                      DropdownButtonFormField<String>(
                        initialValue: selectedMode,
                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            isCash
                                ? Icons.payments_rounded
                                : (isBank ? Icons.account_balance_rounded : Icons.flash_on_rounded),
                            color: const Color(0xFFD97706),
                            size: 20,
                          ),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        ),
                        items: availableModes.map((m) {
                          return DropdownMenuItem<String>(
                            value: m['value'],
                            child: Text(m['label']!),
                          );
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) {
                            setModalState(() {
                              selectedMode = val;
                              utrController.clear();
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 14),

                      // Informational Banner based on selectedMode
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isCash
                              ? const Color(0xFFFEF3C7)
                              : (isBank ? const Color(0xFFEFF6FF) : const Color(0xFFF3E8FF)),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isCash
                                ? const Color(0xFFF59E0B).withValues(alpha: 0.3)
                                : (isBank ? const Color(0xFF3B82F6).withValues(alpha: 0.3) : const Color(0xFFA855F7).withValues(alpha: 0.3)),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.info_outline_rounded,
                              size: 16,
                              color: isCash
                                  ? const Color(0xFFD97706)
                                  : (isBank ? const Color(0xFF2563EB) : const Color(0xFF7E22CE)),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                isCash
                                    ? 'Hand over cash directly at the reception counter. Counter staff will verify and clear your balance.'
                                    : (isBank
                                        ? 'Please ensure your bank NEFT/IMPS reference is accurate for bank reconciliation.'
                                        : 'Please enter the 12-digit UTR from GPay / PhonePe / Paytm for instant clearance.'),
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: isCash
                                      ? const Color(0xFF92400E)
                                      : (isBank ? const Color(0xFF1E40AF) : const Color(0xFF6B21A8)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Dynamic Reference / Handover Field
                      Text(fieldLabel, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                      const SizedBox(height: 6),
                      TextField(
                        controller: utrController,
                        decoration: InputDecoration(
                          prefixIcon: Icon(fieldIcon, size: 20),
                          hintText: fieldHint,
                          helperText: fieldHelper,
                          helperStyle: const TextStyle(fontSize: 11),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Notes / Remarks
                      const Text('Notes / Remarks (Optional)', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                      const SizedBox(height: 6),
                      TextField(
                        controller: notesController,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.chat_bubble_outline_rounded, size: 20),
                          hintText: 'Any message for the administrator',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Optional Screenshot Upload
                      if (!isCash) ...[
                        Row(
                          children: [
                            OutlinedButton.icon(
                              onPressed: () async {
                                final dataUrl = await ImageService.pickImageAsDataUrl(
                                  source: ImageSource.gallery,
                                  maxWidth: 600,
                                  quality: 75,
                                );
                                if (dataUrl != null) {
                                  setModalState(() => paymentProofDataUrl = dataUrl);
                                }
                              },
                              icon: const Icon(Icons.attach_file_rounded, size: 16),
                              label: Text(paymentProofDataUrl == null ? 'Attach Screenshot (Optional)' : 'Screenshot Attached ✅'),
                            ),
                            if (paymentProofDataUrl != null) ...[
                              const SizedBox(width: 8),
                              IconButton(
                                icon: const Icon(Icons.cancel_rounded, color: Colors.red, size: 20),
                                tooltip: 'Remove Screenshot',
                                onPressed: () => setModalState(() => paymentProofDataUrl = null),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 10),
                      ],

                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: isSubmitting
                              ? null
                              : () async {
                                  final refNum = utrController.text.trim();
                                  if (!isCash && refNum.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Please enter the Transaction ID / UTR')),
                                    );
                                    return;
                                  }
                                  setModalState(() => isSubmitting = true);
                                  try {
                                    final reqDoc = FirebaseFirestore.instance
                                        .collection('libraries')
                                        .doc(libraryId)
                                        .collection('requests')
                                        .doc();

                                    final effectiveRef = refNum.isNotEmpty
                                        ? refNum
                                        : (isCash ? 'Cash at Reception' : '');

                                    final currentAuthUid = FirebaseAuth.instance.currentUser?.uid ?? '';
                                    final resolvedUserId = currentAuthUid.isNotEmpty
                                        ? currentAuthUid
                                        : (student.userId ?? '');

                                    await reqDoc.set({
                                      'id': reqDoc.id,
                                      'userId': resolvedUserId,
                                      'studentId': student.id,
                                      'studentName': student.name,
                                      'studentPhone': student.phone,
                                      'studentUserId': resolvedUserId,
                                      'type': 'due_payment',
                                      'amount': dueAmount,
                                      'referenceNumber': effectiveRef,
                                      'paymentMode': selectedMode,
                                      'paymentMethod': selectedMode,
                                      'paymentModeLabel': isCash ? 'Paid Cash at Reception' : selectedMode,
                                      'paymentProofUrl': ?paymentProofDataUrl,
                                      'notes': notesController.text.trim(),
                                      'status': 'pending',
                                      'createdAt': FieldValue.serverTimestamp(),
                                      'libraryId': libraryId,
                                    });

                                    // Dispatch admin in-app notification
                                    AppNotificationService.sendNotification(
                                      libraryId: libraryId,
                                      title: 'Due Payment Clearance Submitted • ₹${dueAmount.toStringAsFixed(0)} 💰',
                                      body: '${student.name} submitted $selectedMode proof to clear pending fee dues. Tap to verify and approve.',
                                      type: 'due_clearance',
                                      targetRole: 'admin',
                                      actionRoute: '${Routes.adminRequests}/${reqDoc.id}',
                                      metadata: {
                                        'requestId': reqDoc.id,
                                        'studentId': student.id,
                                        'studentName': student.name,
                                      },
                                    ).ignore();

                                    if (context.mounted) {
                                      Navigator.pop(ctx);
                                      HapticFeedback.mediumImpact();
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Row(
                                            children: [
                                              Icon(Icons.check_circle_rounded, color: Colors.greenAccent),
                                              SizedBox(width: 8),
                                              Expanded(
                                                child: Text(
                                                  'Payment proof submitted! Admin will verify and clear your balance shortly.',
                                                ),
                                              ),
                                            ],
                                          ),
                                          backgroundColor: Color(0xFF1E293B),
                                          behavior: SnackBarBehavior.floating,
                                        ),
                                      );
                                    }
                                  } catch (e) {
                                    setModalState(() => isSubmitting = false);
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text('Submission failed: $e')),
                                      );
                                    }
                                  }
                                },
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFFD97706),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: isSubmitting
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                )
                              : const Text('Submit for Verification', style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAssignedSeatCard(
    BuildContext context,
    ThemeData theme,
    String seatLabel,
    String sectionName,
    String? seatId, {
    MembershipStatus effectiveStatus = MembershipStatus.active,
    Map<String, dynamic>? pendingSeatChange,
  }) {
    final isDark = theme.brightness == Brightness.dark;
    final isExpired = effectiveStatus == MembershipStatus.expired || effectiveStatus == MembershipStatus.blocked;
    final isGrace = effectiveStatus == MembershipStatus.grace;
    final bool hasPendingChange = pendingSeatChange != null;

    final String targetSeatLabel = hasPendingChange
        ? SeatHelper.formatSeatLabel(
            seatId: pendingSeatChange['targetSeatId'] as String?,
            rawLabel: pendingSeatChange['targetSeatLabel'] as String?,
          )
        : '';
    final String targetSecName = hasPendingChange
        ? (pendingSeatChange['targetSectionName'] as String? ?? sectionName)
        : sectionName;

    final bool hasSeat = seatLabel != 'No Seat Assigned' && seatLabel.trim().isNotEmpty;
    final Color accentColor = isExpired
        ? const Color(0xFFEF4444)
        : (hasPendingChange
            ? const Color(0xFFF59E0B)
            : (isGrace
                ? const Color(0xFFF59E0B)
                : (hasSeat ? const Color(0xFF10B981) : const Color(0xFF64748B))));

    final l10n = AppLocalizations.of(context);
    final String badgeLabel = isExpired
        ? 'EXPIRED'
        : (hasPendingChange
            ? 'CHANGE IN PROGRESS'
            : (isGrace
                ? 'GRACE PERIOD'
                : (hasSeat ? (l10n?.allocatedBadge ?? 'ALLOCATED') : 'UNASSIGNED')));

    return CozyPressable(
      onTap: () {
        if (isExpired) {
          context.push(Routes.studentRenew);
        } else {
          context.push(Routes.studentSeatMap);
        }
      },
      pressScale: 0.985,
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E293B) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: accentColor.withValues(alpha: isDark ? (hasPendingChange ? 0.6 : 0.35) : (hasPendingChange ? 0.5 : 0.25)),
            width: hasPendingChange ? 1.5 : 1.2,
          ),
          boxShadow: AppDecorations.softShadows(context, elevation: hasPendingChange ? 1.0 : 0.8),
        ),
        child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: accentColor.withValues(alpha: 0.15),
          child: Icon(
            hasPendingChange
                ? Icons.swap_horiz_rounded
                : (isExpired ? Icons.event_seat_rounded : Icons.chair_rounded),
            color: accentColor,
          ),
        ),
        title: Row(
          children: [
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      seatLabel,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    if (hasPendingChange) ...[
                      const SizedBox(width: 6),
                      const Icon(Icons.arrow_forward_rounded, size: 15, color: Color(0xFFF59E0B)),
                      const SizedBox(width: 6),
                      Text(
                        targetSeatLabel,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Color(0xFFD97706),
                        ),
                      ),
                    ],
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: accentColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: accentColor.withValues(alpha: 0.3)),
                      ),
                      child: Text(
                        badgeLabel,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: accentColor,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Wrap(
            spacing: 6,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                isExpired
                    ? 'Desk access inactive • Renew to reactivate'
                    : (hasPendingChange
                        ? 'Requested move to $targetSeatLabel ($targetSecName) • Waiting for admin approval'
                        : (isGrace
                            ? 'Desk temporarily reserved • Grace active'
                            : (!hasSeat
                                ? 'No desk assigned yet • Tap Select Seat to pick your desk'
                                : (sectionName.isNotEmpty ? 'Section: $sectionName • Tap Change Desk to choose a new seat' : 'Reserved Study Desk • Tap Change Desk to choose a new seat')))),
                style: TextStyle(
                  color: isExpired
                      ? const Color(0xFFEF4444)
                      : (hasPendingChange
                          ? (isDark ? const Color(0xFFFCD34D) : const Color(0xFFB45309))
                          : (isGrace ? const Color(0xFFD97706) : theme.colorScheme.onSurfaceVariant)),
                  fontSize: 12,
                  fontWeight: isExpired || isGrace || hasPendingChange ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
              if (!isExpired && !isGrace && !hasPendingChange)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'Pin Drop Silence 🟢',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Color(0xFF059669)),
                  ),
                ),
            ],
          ),
        ),
        trailing: OutlinedButton.icon(
          icon: Icon(
            isExpired
                ? Icons.refresh_rounded
                : (hasPendingChange
                    ? Icons.hourglass_top_rounded
                    : (hasSeat ? Icons.swap_horiz_rounded : Icons.event_seat_outlined)),
            size: 15,
          ),
          label: Text(
            isExpired
                ? (l10n?.renewLabel ?? 'Renew')
                : (hasPendingChange
                    ? 'View Request'
                    : (hasSeat ? (l10n?.changeDeskLabel ?? 'Change Desk') : 'Select Seat')),
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
          style: OutlinedButton.styleFrom(
            visualDensity: VisualDensity.compact,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            foregroundColor: isExpired
                ? const Color(0xFFDC2626)
                : (hasPendingChange ? const Color(0xFFD97706) : null),
            side: hasPendingChange ? const BorderSide(color: Color(0xFFF59E0B), width: 1.2) : null,
          ),
          onPressed: () {
            HapticFeedback.lightImpact();
            if (isExpired) {
              context.push(Routes.studentRenew);
            } else {
              context.push(Routes.studentSeatMap);
            }
          },
        ),
      ),
    ),
  );
}

  Widget _buildQuickServicesDock(
    BuildContext context,
    ThemeData theme,
    dynamic library, {
    StudentModel? student,
    String? seatLabel,
    String? libraryId,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isVerySmall = screenWidth < 360;
    final isDark = theme.brightness == Brightness.dark;

    final l10n = AppLocalizations.of(context);
    final primaryActions = [
      _CompactQuickAction(
        icon: Icons.badge_rounded,
        label: l10n?.idPassLabel ?? 'ID Pass',
        color: const Color(0xFF2563EB),
        onTap: () => context.push(Routes.studentIdCard),
      ),
      _CompactQuickAction(
        icon: (student?.membershipStatus == MembershipStatus.inactive && student?.planEndDate == null)
            ? Icons.verified_user_rounded
            : Icons.autorenew_rounded,
        label: (student?.membershipStatus == MembershipStatus.inactive && student?.planEndDate == null)
            ? 'Activate'
            : (l10n?.renewLabel ?? 'Renew'),
        color: (student?.membershipStatus == MembershipStatus.inactive && student?.planEndDate == null)
            ? const Color(0xFF2563EB)
            : const Color(0xFFEA580C),
        onTap: () => context.push(Routes.studentRenew),
      ),
      _CompactQuickAction(
        icon: Icons.receipt_long_rounded,
        label: l10n?.navReceipts ?? 'Receipts',
        color: const Color(0xFF059669),
        onTap: () => context.push(Routes.studentReceipts),
      ),
      _CompactQuickAction(
        icon: Icons.history_rounded,
        label: l10n?.historyLabel ?? 'History',
        color: const Color(0xFF0284C7),
        onTap: () => context.push(Routes.studentPaymentHistory),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(l10n?.quickServicesTitle ?? 'Quick Services', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            Text(
              '8 Services',
              style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (isVerySmall) ...[
          // 2x2 adaptive grid on extra small screens
          Row(
            children: [
              Expanded(child: primaryActions[0]),
              const SizedBox(width: 10),
              Expanded(child: primaryActions[1]),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: primaryActions[2]),
              const SizedBox(width: 10),
              Expanded(child: primaryActions[3]),
            ],
          ),
        ] else ...[
          // Primary 4-column compact dock on standard screens
          Row(
            children: [
              Expanded(child: primaryActions[0]),
              const SizedBox(width: 10),
              Expanded(child: primaryActions[1]),
              const SizedBox(width: 10),
              Expanded(child: primaryActions[2]),
              const SizedBox(width: 10),
              Expanded(child: primaryActions[3]),
            ],
          ),
        ],
        const SizedBox(height: 10),

        // Phase 4: Silent Reception Help & Quiet Study Environment Card
        InkWell(
          onTap: () {
            SilentReceptionHelpSheet.show(
              context,
              libraryId: libraryId ?? '',
              student: student,
              deskLabel: seatLabel,
            );
          },
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [const Color(0xFF132E2B), const Color(0xFF0F172A)]
                    : [const Color(0xFFF0FDFA), const Color(0xFFF8FAFC)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFF14B8A6).withValues(alpha: isDark ? 0.45 : 0.35),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0D9488).withValues(alpha: isDark ? 0.12 : 0.06),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                const Cozy3DIconBadge(
                  icon: Icons.volume_off_rounded,
                  color: Color(0xFF0D9488),
                  size: 38,
                  iconSize: 19,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            l10n?.quietDeskAssistance ?? 'Quiet Desk Assistance',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              letterSpacing: -0.2,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0D9488).withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'Discrete',
                              style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.bold, color: Color(0xFF0D9488)),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '1-Tap silent alert to Reception • ${[
                          if (library?.hasSilentZone ?? true) 'Noise',
                          if (library?.hasAirConditioning ?? false) 'AC',
                          if (library?.hasWifi ?? false) 'Wi-Fi',
                          'Water or Desk help',
                        ].join(', ')}',
                        style: TextStyle(
                          fontSize: 11,
                          color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 13,
                  color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),

        // Secondary Action: Dedicated Notice Board & Circulars Hub
        _SecondaryQuickAction(
          icon: Icons.campaign_rounded,
          label: l10n?.noticeBoardCirculars ?? 'Notice Board & Circulars',
          color: const Color(0xFF2563EB),
          badgeCount: ref.watch(unreadAnnouncementsCountProvider(student?.id ?? '')),
          onTap: () => context.push(Routes.studentAnnouncements),
        ),
        const SizedBox(height: 10),
        // Secondary 2-column slim row
        Row(
          children: [
            Expanded(
              child: _SecondaryQuickAction(
                icon: Icons.explore_rounded,
                label: l10n?.facilitiesAndRules ?? 'Facilities & Rules',
                color: const Color(0xFF7C3AED),
                onTap: () => FacilityTourSheet.show(context, force: true),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _SecondaryQuickAction(
                icon: Icons.rate_review_rounded,
                label: l10n?.feedbackAndSupport ?? 'Feedback & Support',
                color: const Color(0xFFD97706),
                onTap: () => context.push(Routes.studentFeedback),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCompactContactCard(BuildContext context, ThemeData theme, dynamic library, String libraryName) {
    if (library?.contact == null || (library!.contact as String).isEmpty) return const SizedBox.shrink();
    final contactStr = library.contact as String;
    final adminNameStr = (library.adminName as String?) ?? '';
    final adminPhotoUrlStr = (library.adminPhotoUrl as String?) ?? '';
    final addressStr = (library.address as String?) ?? '';
    final whatsappStr = (library.whatsappNumber as String?) ?? '';
    final socialLinks = (library.socialLinks as Map<String, dynamic>?) ?? {};

    final personnel = (library is LibraryModel) ? library.populatedPersonnel : <Map<String, String>>[];
    final isMultiPersonnel = personnel.length > 1;

    return Card(
      color: theme.colorScheme.surfaceContainerLow,
      elevation: 0.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: theme.colorScheme.primaryContainer,
                  backgroundImage: adminPhotoUrlStr.isNotEmpty
                      ? ImageService.getImageProvider(adminPhotoUrlStr)
                      : null,
                  child: adminPhotoUrlStr.isEmpty
                      ? Icon(Icons.support_agent_rounded, color: theme.colorScheme.primary)
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isMultiPersonnel
                            ? 'Need Help? Key Personnel & Contacts'
                            : (AppLocalizations.of(context)?.needHelpContactAdmin ?? 'Need Help? Contact Admin'),
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      if (!isMultiPersonnel && personnel.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Icon(Icons.person_outline_rounded, size: 13, color: theme.colorScheme.primary),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                '${personnel.first['role']}: ${personnel.first['name']}',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: theme.colorScheme.primary,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                      if (!isMultiPersonnel) ...[
                        const SizedBox(height: 2),
                        Text(contactStr, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                      ],
                      if (addressStr.isNotEmpty)
                        Text(
                          addressStr,
                          style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
                if (!isMultiPersonnel)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton.filledTonal(
                        icon: const Icon(Icons.phone_rounded, color: Colors.green, size: 18),
                        tooltip: 'Call Support',
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.green.withValues(alpha: 0.15),
                          visualDensity: VisualDensity.compact,
                        ),
                        onPressed: () async {
                          final uri = Uri.parse('tel:$contactStr');
                          if (await canLaunchUrl(uri)) await launchUrl(uri);
                        },
                      ),
                      const SizedBox(width: 6),
                      IconButton.filledTonal(
                        icon: const Icon(Icons.chat_bubble_rounded, color: Color(0xFF25D366), size: 18),
                        tooltip: 'WhatsApp Admin',
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFF25D366).withValues(alpha: 0.15),
                          visualDensity: VisualDensity.compact,
                        ),
                        onPressed: () async {
                          final rawPhone = whatsappStr.isNotEmpty
                              ? whatsappStr
                              : contactStr;
                          final clean = rawPhone.replaceAll(RegExp(r'\D'), '');
                          final withCode = clean.startsWith('91') || clean.length > 10
                              ? clean
                              : '91$clean';
                          final adminGreeting = adminNameStr.isNotEmpty ? 'Hello $adminNameStr, ' : 'Hello Admin, ';
                          final msg = Uri.encodeComponent(
                              '${adminGreeting}I need help with my membership at $libraryName.');
                          final uri = Uri.parse('https://wa.me/$withCode?text=$msg');
                          if (await canLaunchUrl(uri)) {
                            await launchUrl(uri, mode: LaunchMode.externalApplication);
                          }
                        },
                      ),
                    ],
                  ),
              ],
            ),
            if (isMultiPersonnel) ...[
              const SizedBox(height: 12),
              ...personnel.map((p) {
                final role = p['role'] ?? 'Staff';
                final name = p['name'] ?? '';
                final phone = p['contact'] ?? contactStr;
                final clean = phone.replaceAll(RegExp(r'\D'), '');
                final withCode = clean.startsWith('91') || clean.length > 10 ? clean : '91$clean';
                final msg = Uri.encodeComponent('Hello $name ($role), I need assistance with my library membership at $libraryName.');

                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4)),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        role.toLowerCase().contains('owner')
                            ? Icons.person_pin_rounded
                            : (role.toLowerCase().contains('admin')
                                ? Icons.admin_panel_settings_rounded
                                : Icons.support_agent_rounded),
                        size: 18,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '$role: $name',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(phone, style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant)),
                          ],
                        ),
                      ),
                      IconButton.filledTonal(
                        icon: const Icon(Icons.phone_rounded, color: Colors.green, size: 16),
                        tooltip: 'Call $role',
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.green.withValues(alpha: 0.15),
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.all(6),
                        ),
                        onPressed: () async {
                          final uri = Uri.parse('tel:$phone');
                          if (await canLaunchUrl(uri)) await launchUrl(uri);
                        },
                      ),
                      const SizedBox(width: 4),
                      IconButton.filledTonal(
                        icon: const Icon(Icons.chat_bubble_rounded, color: Color(0xFF25D366), size: 16),
                        tooltip: 'WhatsApp $role',
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFF25D366).withValues(alpha: 0.15),
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.all(6),
                        ),
                        onPressed: () async {
                          final uri = Uri.parse('https://wa.me/$withCode?text=$msg');
                          if (await canLaunchUrl(uri)) {
                            await launchUrl(uri, mode: LaunchMode.externalApplication);
                          }
                        },
                      ),
                    ],
                  ),
                );
              }),
            ],
            if (socialLinks.values.any((v) => v != null && v.toString().trim().isNotEmpty && v is! bool)) ...[
              const SizedBox(height: 12),
              const Divider(height: 1),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: socialLinks.entries
                    .where((e) => e.value != null && e.value is! bool && e.value.toString().trim().isNotEmpty)
                    .map((e) {
                      final key = e.key.toLowerCase().trim();
                      final url = e.value.toString().trim();
                      IconData icon = Icons.language;
                      String label = key;
                      Color iconColor = theme.colorScheme.primary;

                      if (key.contains('instagram')) {
                        icon = Icons.camera_alt_outlined;
                        label = 'Instagram';
                        iconColor = const Color(0xFFE1306C);
                      } else if (key.contains('facebook')) {
                        icon = Icons.facebook;
                        label = 'Facebook';
                        iconColor = const Color(0xFF1877F2);
                      } else if (key.contains('youtube')) {
                        icon = Icons.smart_display_outlined;
                        label = 'YouTube';
                        iconColor = const Color(0xFFFF0000);
                      } else if (key.contains('website') || key.contains('web')) {
                        icon = Icons.language;
                        label = 'Website';
                        iconColor = theme.colorScheme.primary;
                      }

                      return ActionChip(
                        avatar: Icon(icon, size: 14, color: iconColor),
                        label: Text(label, style: const TextStyle(fontSize: 11)),
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        visualDensity: VisualDensity.compact,
                        onPressed: () async {
                          final uri = Uri.parse(url.startsWith('http') ? url : 'https://$url');
                          if (await canLaunchUrl(uri)) {
                            await launchUrl(uri, mode: LaunchMode.externalApplication);
                          }
                        },
                      );
                    }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHolidayNoticeBanner(BuildContext context, WidgetRef ref) {
    final today = DateTime.now();
    final todayKey = DateTime(today.year, today.month, today.day);
    final holidaysAsync = ref.watch(holidaysStreamProvider);

    return holidaysAsync.when(
      data: (holidays) {
        final todayHoliday = holidays.where((h) {
          final d = DateTime(h.date.year, h.date.month, h.date.day);
          return d == todayKey && h.isFullDay;
        }).firstOrNull;

        final upcomingHoliday = todayHoliday == null
            ? holidays.where((h) {
                final d = DateTime(h.date.year, h.date.month, h.date.day);
                final diff = d.difference(todayKey).inDays;
                return diff > 0 && diff <= 3 && h.isFullDay;
              }).firstOrNull
            : null;

        if (todayHoliday == null && upcomingHoliday == null) return const SizedBox.shrink();

        final isToday = todayHoliday != null;
        final holiday = todayHoliday ?? upcomingHoliday!;
        final daysUntil = DateTime(holiday.date.year, holiday.date.month, holiday.date.day).difference(todayKey).inDays;

        final bgCol = isToday ? const Color(0xFFFEF2F2) : const Color(0xFFFFFBEB);
        final borderCol = isToday ? const Color(0xFFFCA5A5) : const Color(0xFFFCD34D);
        final iconBg = isToday ? const Color(0xFFEF4444) : const Color(0xFFF59E0B);
        final titleCol = isToday ? const Color(0xFF991B1B) : const Color(0xFF92400E);
        final subCol = isToday ? const Color(0xFFB91C1C) : const Color(0xFFB45309);

        final titleText = isToday
            ? '🔒 Library Closed Today'
            : '📅 Upcoming Holiday: ${daysUntil == 1 ? "Tomorrow" : "in $daysUntil days"} (${DateFormat("dd MMM").format(holiday.date)})';

        return Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: bgCol,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderCol, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: (isToday ? Colors.red : Colors.amber).withValues(alpha: 0.08),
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
                  color: iconBg,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isToday ? Icons.event_busy_rounded : Icons.calendar_month_rounded,
                  size: 20,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      titleText,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: titleCol,
                      ),
                    ),
                    if (holiday.reason.trim().isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        holiday.reason,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: subCol,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (_, _) => const SizedBox.shrink(),
    );
  }

  Widget _buildPinResetNoticeBanner(BuildContext context, WidgetRef ref, StudentModel student) {
    if (!student.pinResetByAdmin) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isDark ? Colors.orange.shade900.withValues(alpha: 0.3) : Colors.orange.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.orange.shade700 : Colors.orange.shade300,
          width: 1.2,
        ),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isDark ? Colors.orange.shade800 : Colors.orange.shade100,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.lock_reset_rounded,
                  color: Colors.orange,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'App Lock Was Reset by Admin',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.orange.shade200 : Colors.orange.shade900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Your security PIN was reset by your library admin. Protect your profile by creating a new 4-digit PIN.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isDark ? Colors.white70 : Colors.black87,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () async {
                  final libId = ref.read(currentLibraryIdProvider);
                  if (libId != null && libId.isNotEmpty) {
                    await BiometricService.clearAdminPinResetFlag(
                      libraryId: libId,
                      studentId: student.id,
                    );
                    ref.invalidate(currentStudentProvider);
                  }
                },
                child: const Text('Dismiss', style: TextStyle(color: Colors.grey)),
              ),
              const SizedBox(width: 8),
              FilledButton.tonalIcon(
                icon: const Icon(Icons.pin_rounded, size: 16),
                label: const Text('Set New PIN'),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.orange.shade800,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                ),
                onPressed: () {
                  SecuritySettingsDialog.show(
                    context,
                    isStudent: true,
                    studentId: student.id,
                    authUid: student.userId ?? FirebaseAuth.instance.currentUser?.uid,
                    libraryId: ref.read(currentLibraryIdProvider),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBirthdayBanner(BuildContext context, ThemeData theme, StudentModel student, String libraryName) {
    final firstName = student.name.trim().split(' ').first;
    final course = student.course.trim();

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF92400E), Color(0xFFD97706), Color(0xFFF59E0B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFD97706).withValues(alpha: 0.35),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        children: [
          const Positioned(
            right: 12,
            bottom: -6,
            child: Opacity(
              opacity: 0.18,
              child: Text(
                '🎉',
                style: TextStyle(fontSize: 84),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.22),
                        shape: BoxShape.circle,
                      ),
                      child: const Text('🎂', style: TextStyle(fontSize: 22)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.25),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'SPECIAL CELEBRATION',
                              style: TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.6,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Happy Birthday, $firstName! 🎉',
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: -0.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded, color: Colors.white70, size: 20),
                      tooltip: 'Dismiss for today',
                      visualDensity: VisualDensity.compact,
                      onPressed: () => _dismissBirthdayBanner(student.id),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'The entire team at $libraryName wishes you a joyful birthday filled with wisdom, good health, and glorious success in your ${course.isNotEmpty ? course : 'competitive studies'}! Keep shining bright! ✨',
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.35,
                    color: Colors.white.withValues(alpha: 0.95),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.star_rounded, size: 14, color: Colors.amberAccent),
                          SizedBox(width: 4),
                          Text(
                            'VIP Study Day',
                            style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Colors.white54),
                            visualDensity: VisualDensity.compact,
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          onPressed: () => _showBirthdayGreetingCardDialog(context, student, libraryName),
                          child: const Text('View Card 🎁', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold)),
                        ),
                        FilledButton.tonal(
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF92400E),
                            visualDensity: VisualDensity.compact,
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          onPressed: () => _dismissBirthdayBanner(student.id),
                          child: const Text('Thank You! ❤️', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompactBirthdayPill(BuildContext context, StudentModel student, String libraryName) {
    final firstName = student.name.trim().split(RegExp(r'\s+')).firstOrNull ?? student.name;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => _showBirthdayGreetingCardDialog(context, student, libraryName),
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFF59E0B), Color(0xFFEA580C)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              const Text('🎂', style: TextStyle(fontSize: 18)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Happy Birthday, $firstName! Tap to open your card',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12.5),
                ),
              ),
              const Icon(Icons.card_giftcard_rounded, color: Colors.white, size: 18),
            ],
          ),
        ),
      ),
    );
  }

  void _showBirthdayGreetingCardDialog(BuildContext context, StudentModel student, String libraryName) {
    final firstName = student.name.trim().split(RegExp(r'\s+')).firstOrNull ?? student.name;
    final deskLabel = (student.seatId != null && student.seatId!.isNotEmpty)
        ? SeatHelper.formatDeskLabel(seatId: student.seatId)
        : 'Library Scholar';
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF92400E), Color(0xFFD97706), Color(0xFFEA580C)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFFDE68A).withValues(alpha: 0.7), width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFF59E0B).withValues(alpha: 0.35),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('🎂✨🎉', style: TextStyle(fontSize: 36)),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    deskLabel.toUpperCase(),
                    style: const TextStyle(
                      color: Color(0xFFFEF3C7),
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Happy Birthday,\n$firstName!',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'May this new year bring you sharp focus, great health, and remarkable success in ${student.course.isNotEmpty ? student.course : 'all your studies'}. Keep shining bright!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.45,
                    color: Colors.white.withValues(alpha: 0.95),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'With warm wishes,\n$libraryName',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFFEF3C7),
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF92400E),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  ),
                  child: const Text('Close Card', style: TextStyle(fontWeight: FontWeight.w800)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWifiCard(BuildContext context, ThemeData theme, dynamic library) {
    final ssid = (library is LibraryModel) ? library.effectiveWifiSsid : '';
    final password = (library is LibraryModel) ? library.effectiveWifiPassword : '';
    if (ssid.trim().isEmpty && password.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    return CozyPressable(
      onTap: () => _copyWifiPassword(context, ssid, password),
      pressScale: 0.98,
      child: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF0284C7).withValues(alpha: 0.25)),
          boxShadow: AppDecorations.softShadows(context, elevation: 0.8),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0284C7), Color(0xFF0369A1)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0284C7).withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(Icons.wifi_rounded, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          ssid,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0284C7).withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text('High-Speed 5G', style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.bold, color: Color(0xFF0284C7))),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${AppLocalizations.of(context)?.tapToCopyPassword ?? "Tap card to copy password:"} $password',
                      style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              FilledButton.tonalIcon(
                style: FilledButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  backgroundColor: const Color(0xFF0284C7).withValues(alpha: 0.1),
                  foregroundColor: const Color(0xFF0284C7),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () => _copyWifiPassword(context, ssid, password),
                icon: const Icon(Icons.copy_rounded, size: 14),
                label: Text(AppLocalizations.of(context)?.copyLabel ?? 'Copy', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOperatingHoursBanner(BuildContext context, ThemeData theme, dynamic library) {
    if (library is! LibraryModel || library.operatingHours.trim().isEmpty) {
      return const SizedBox.shrink();
    }
    final isDark = theme.brightness == Brightness.dark;
    final hours = library.operatingHours.trim();

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF0D9488).withValues(alpha: 0.25)),
        boxShadow: AppDecorations.softShadows(context, elevation: 0.8),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0D9488).withValues(alpha: 0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(Icons.schedule_rounded, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppLocalizations.of(context)?.readingHallHours ?? 'Reading Hall Hours',
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF0D9488), letterSpacing: 0.4),
                ),
                const SizedBox(height: 2),
                Text(
                  hours,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : theme.colorScheme.onSurface,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (library.googleMapsUrl.trim().isNotEmpty) ...[
            const SizedBox(width: 6),
            FilledButton.tonalIcon(
              style: FilledButton.styleFrom(
                visualDensity: VisualDensity.compact,
                backgroundColor: const Color(0xFF0D9488).withValues(alpha: 0.12),
                foregroundColor: const Color(0xFF0D9488),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () async {
                final uri = Uri.tryParse(library.googleMapsUrl);
                if (uri != null && await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                }
              },
              icon: const Icon(Icons.directions_rounded, size: 14),
              label: const Text('Map', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            ),
          ],
        ],
      ),
    );
  }

  void _copyWifiPassword(BuildContext context, String ssid, String password) {
    HapticFeedback.mediumImpact();
    Clipboard.setData(ClipboardData(text: password));
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.wifi_rounded, color: Colors.white, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text('✅ Wi-Fi password copied! Network: "$ssid"'),
            ),
          ],
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'DONE',
          textColor: Colors.amberAccent,
          onPressed: () {},
        ),
      ),
    );
  }

  static const List<String> _studyQuotes = [
    'Quiet hours at your desk today become proud moments tomorrow.',
    'Consistency beats motivation every single day. Keep showing up!',
    'The seat you occupy today is building the rank you celebrate tomorrow.',
    'Focus on the daily process; the extraordinary result will follow.',
    'Small daily disciplines compound into life-changing triumphs.',
    'Discipline is choosing between what you want now and what you want most.',
    'Silence in the study hall, absolute strength in your exam score.',
  ];

  String _getDailyStudyQuote() {
    final now = DateTime.now();
    final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays;
    return _studyQuotes[dayOfYear % _studyQuotes.length];
  }

  Widget _buildPinnedAnnouncementsBanner(
    BuildContext context,
    ThemeData theme,
    StudentModel student,
    String libraryId,
  ) {
    final announcementsAsync = ref.watch(announcementsStreamProvider);
    final announcements = announcementsAsync.value ?? const [];
    final pinned = announcements
        .where(
          (a) =>
              a.isActive &&
              !a.isExpired &&
              a.isPinned &&
              !a.acknowledgedBy.contains(student.id),
        )
        .toList();
    if (pinned.isEmpty) return const SizedBox.shrink();

    final top = pinned.first;
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF78350F).withValues(alpha: 0.35) : const Color(0xFFFFFBEB),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFF59E0B).withValues(alpha: 0.5)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.push_pin_rounded, color: Color(0xFFD97706), size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    top.title,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.bold,
                      color: isDark ? const Color(0xFFFDE68A) : const Color(0xFF92400E),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    top.message,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? const Color(0xFFE2E8F0) : const Color(0xFF475569),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            FilledButton.tonal(
              style: FilledButton.styleFrom(
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              ),
              onPressed: () async {
                if (libraryId.isEmpty) return;
                try {
                  await FirebaseFirestore.instance
                      .collection('libraries')
                      .doc(libraryId)
                      .collection('announcements')
                      .doc(top.id)
                      .update({
                    'acknowledgedBy': FieldValue.arrayUnion([student.id]),
                    'readBy': FieldValue.arrayUnion([student.id]),
                  });
                } catch (_) {}
              },
              child: const Text('Got it ✓', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExamCountdownWidget(
    BuildContext context,
    ThemeData theme,
    StudentModel student,
    String libraryId,
  ) {
    final targetDate = student.effectiveTargetExamDate;
    final examName = student.effectiveTargetExamName;
    final daysLeft = student.daysUntilExam;
    final isDark = theme.brightness == Brightness.dark;

    if (targetDate == null) {
      // Prompt banner to set target exam
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFF6366F1).withValues(alpha: 0.3)),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6366F1).withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFF6366F1).withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.track_changes_rounded, color: Color(0xFF6366F1), size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Target Exam Countdown',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Track days left for UPSC, NEET, CA, GATE or your custom degree.',
                    style: TextStyle(fontSize: 11.5, color: theme.colorScheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            FilledButton.tonal(
              style: FilledButton.styleFrom(
                visualDensity: VisualDensity.compact,
                backgroundColor: const Color(0xFF6366F1).withValues(alpha: 0.12),
                foregroundColor: const Color(0xFF6366F1),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () => _showEditTargetExamDialog(context, student, libraryId),
              child: const Text('Set Goal 🎯', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      );
    }

    // Active Countdown Card
    final formattedDate = DateFormat('dd MMM yyyy').format(targetDate);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [const Color(0xFF1E1B4B), const Color(0xFF312E81)]
              : [const Color(0xFFEEF2FF), const Color(0xFFE0E7FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFF6366F1).withValues(alpha: isDark ? 0.35 : 0.4),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6366F1).withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => _showEditTargetExamDialog(context, student, libraryId),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF6366F1).withValues(alpha: isDark ? 0.3 : 0.15),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.track_changes_rounded, size: 16, color: Color(0xFF6366F1)),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          examName.toUpperCase(),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.6,
                            color: isDark ? Colors.white : const Color(0xFF3730A3),
                          ),
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: () => _showEditTargetExamDialog(context, student, libraryId),
                      borderRadius: BorderRadius.circular(6),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        child: Row(
                          children: [
                            Icon(Icons.edit_calendar_rounded, size: 14, color: isDark ? Colors.indigo.shade200 : const Color(0xFF4338CA)),
                            const SizedBox(width: 4),
                            Text(
                              'Edit',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: isDark ? Colors.indigo.shade200 : const Color(0xFF4338CA),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      '$daysLeft',
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -1,
                        color: isDark ? Colors.white : const Color(0xFF1E1B4B),
                        height: 1.0,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'DAYS REMAINING',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.8,
                            color: isDark ? Colors.amberAccent : const Color(0xFFB45309),
                          ),
                        ),
                        Text(
                          'Target: $formattedDate',
                          style: TextStyle(
                            fontSize: 11,
                            color: isDark ? Colors.white70 : const Color(0xFF4B5563),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.black.withValues(alpha: 0.25)
                        : Colors.white.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const Text('💬', style: TextStyle(fontSize: 12)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _getDailyStudyQuote(),
                          style: TextStyle(
                            fontSize: 11,
                            fontStyle: FontStyle.italic,
                            color: isDark ? Colors.white.withValues(alpha: 0.85) : const Color(0xFF374151),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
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
    );
  }

  Future<void> _showEditTargetExamDialog(
    BuildContext context,
    StudentModel student,
    String libraryId,
  ) async {
    final nameController = TextEditingController(text: student.effectiveTargetExamName);
    DateTime selectedDate = student.effectiveTargetExamDate ?? DateTime.now().add(const Duration(days: 90));

    await showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            final theme = Theme.of(ctx);
            return Container(
              padding: EdgeInsets.fromLTRB(20, 16, 20, MediaQuery.of(ctx).viewInsets.bottom + 20),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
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
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Row(
                    children: [
                      Icon(Icons.track_changes_rounded, color: Color(0xFF6366F1), size: 24),
                      SizedBox(width: 8),
                      Text(
                        'Set Exam Countdown 🎯',
                        style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Track exact days left to stay focused during your study shifts.',
                    style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      labelText: 'Exam or Goal Name',
                      hintText: 'e.g. UPSC Prelims, NEET UG, CA Final',
                      prefixIcon: const Icon(Icons.school_rounded),
                      filled: true,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                  const SizedBox(height: 14),
                  InkWell(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: selectedDate.isBefore(DateTime.now())
                            ? DateTime.now().add(const Duration(days: 30))
                            : selectedDate,
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
                      );
                      if (picked != null) {
                        setSheetState(() => selectedDate = picked);
                      }
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: theme.colorScheme.outlineVariant),
                        borderRadius: BorderRadius.circular(12),
                        color: theme.colorScheme.surfaceContainerLowest,
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_today_rounded, size: 20, color: Color(0xFF6366F1)),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Target Exam Date', style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant)),
                                Text(
                                  DateFormat('EEEE, dd MMMM yyyy').format(selectedDate),
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF6366F1),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      icon: const Icon(Icons.check_circle_rounded),
                      label: const Text('Save & Start Countdown', style: TextStyle(fontWeight: FontWeight.bold)),
                      onPressed: () async {
                        final examName = nameController.text.trim().isNotEmpty
                            ? nameController.text.trim()
                            : student.effectiveTargetExamName;

                        Navigator.pop(sheetCtx);
                        HapticFeedback.mediumImpact();

                        try {
                          await FirebaseFirestore.instance
                              .collection('libraries')
                              .doc(libraryId)
                              .collection('students')
                              .doc(student.id)
                              .set({
                            'targetExamName': examName,
                            'targetExamDate': selectedDate.toIso8601String(),
                            'course': examName,
                            'updatedAt': FieldValue.serverTimestamp(),
                          }, SetOptions(merge: true));

                          ref.invalidate(currentStudentProvider);

                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('🎯 Target countdown set for "$examName"! Keep going!'),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          }
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Could not save exam target: $e'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        }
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
  }
}

class _CompactQuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _CompactQuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return CozyPressable(
      onTap: onTap,
      pressScale: 0.95,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: isDark ? 0.16 : 0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withValues(alpha: isDark ? 0.32 : 0.18),
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: isDark ? 0.12 : 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 19,
              backgroundColor: color.withValues(alpha: isDark ? 0.32 : 0.16),
              child: Icon(icon, size: 19, color: color),
            ),
            const SizedBox(height: 7),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 11.5,
                color: isDark ? Colors.white : color,
                letterSpacing: -0.1,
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

class _SecondaryQuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  final int? badgeCount;

  const _SecondaryQuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
    this.badgeCount,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return CozyPressable(
      onTap: onTap,
      pressScale: 0.97,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.2 : 0.4),
            width: 1.0,
          ),
          boxShadow: AppDecorations.softShadows(context, elevation: 0.5),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withValues(alpha: isDark ? 0.2 : 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 17, color: color),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12.5),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (badgeCount != null && badgeCount! > 0) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFDC2626),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  badgeCount! > 9 ? '9+' : '$badgeCount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 6),
            ],
            Icon(
              Icons.chevron_right_rounded,
              size: 16,
              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildPendingApprovalView(BuildContext context, ThemeData theme, StudentModel student) {
  return Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 88, height: 88,
            decoration: BoxDecoration(
              color: Colors.amber.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.pending_actions_rounded, size: 48, color: Colors.amber.shade700),
          ),
          const SizedBox(height: 24),
          Text(
            'Application Under Review',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: Colors.amber.shade50,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.amber.shade300),
            ),
            child: Text('⏳ Pending Admin Approval', style: TextStyle(color: Colors.amber.shade800, fontWeight: FontWeight.w600, fontSize: 13)),
          ),
          const SizedBox(height: 20),
          Text(
            'Hello ${student.name.split(' ').first}! 👋\n\nYour registration is currently being reviewed by the library administrator. You will receive a notification once your membership is confirmed.\n\nThis usually takes less than 24 hours.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant, height: 1.6),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ),
  );
}

/// Shown when student has a pending request doc but no student record yet.
/// Reacts in real-time: auto-transitions to full home when admin approves.
Widget _buildRealTimePendingView(BuildContext context, ThemeData theme, Map<String, dynamic> request) {
  final studentName = (request['studentName'] as String? ?? 'Student').split(' ').first;
  final requestId = request['id'] as String? ?? '';
  return Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 88, height: 88,
            decoration: BoxDecoration(color: Colors.amber.shade100, shape: BoxShape.circle),
            child: Icon(Icons.pending_actions_rounded, size: 48, color: Colors.amber.shade700),
          ),
          const SizedBox(height: 24),
          Text(
            'Application Under Review',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: Colors.amber.shade50,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.amber.shade300),
            ),
            child: Text('⏳ Pending Admin Approval',
                style: TextStyle(color: Colors.amber.shade800, fontWeight: FontWeight.w600, fontSize: 13)),
          ),
          const SizedBox(height: 20),
          Text(
            'Hello $studentName! 👋\n\nYour registration is being reviewed by the library administrator. You will be notified once your membership is confirmed.\n\nThis usually takes less than 24 hours.',
            style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant, height: 1.6),
            textAlign: TextAlign.center,
          ),
          if (requestId.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text('Reference: #${requestId.substring(0, 8).toUpperCase()}',
                style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant, fontFamily: 'monospace')),
          ],
          const SizedBox(height: 8),
          Text('🔄 This screen will update automatically when approved.',
              style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant)),
        ],
      ),
    ),
  );
}

/// Consolidated swipeable notice carousel for active library announcements.
/// Prevents vertical banner stacking on mobile viewports.
class _NoticeCarouselBanner extends StatefulWidget {
  final List<dynamic> announcements;
  final void Function(dynamic announcement) onTapAnnouncement;

  const _NoticeCarouselBanner({
    required this.announcements,
    required this.onTapAnnouncement,
  });

  @override
  State<_NoticeCarouselBanner> createState() => _NoticeCarouselBannerState();
}

class _NoticeCarouselBannerState extends State<_NoticeCarouselBanner> {
  late final PageController _pageController;
  int _currentPage = 0;
  Timer? _expiryTimer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _scheduleNextExpiryTimer();
  }

  @override
  void didUpdateWidget(covariant _NoticeCarouselBanner oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.announcements != widget.announcements) {
      _scheduleNextExpiryTimer();
    }
  }

  void _scheduleNextExpiryTimer() {
    _expiryTimer?.cancel();
    _expiryTimer = null;
    final now = DateTime.now();
    DateTime? earliest;
    for (final a in widget.announcements) {
      final exp = a.expiresAt as DateTime?;
      if (exp != null && exp.isAfter(now)) {
        if (earliest == null || exp.isBefore(earliest)) {
          earliest = exp;
        }
      }
    }
    if (earliest == null) return;
    final wait = earliest.difference(now) + const Duration(milliseconds: 500);
    if (wait <= const Duration(days: 1)) {
      _expiryTimer = Timer(wait, () {
        if (!mounted) return;
        setState(() {
          _currentPage = 0;
        });
        _scheduleNextExpiryTimer();
      });
    }
  }

  @override
  void dispose() {
    _expiryTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final items = widget.announcements
        .where((a) => a.isActive == true && a.isExpired != true)
        .toList();
    if (items.isEmpty) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: theme.colorScheme.tertiaryContainer.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.tertiary.withValues(alpha: 0.3)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 92,
            child: PageView.builder(
              controller: _pageController,
              itemCount: items.length,
              onPageChanged: (index) {
                if (mounted) setState(() => _currentPage = index);
              },
              itemBuilder: (context, index) {
                final item = items[index];
                return InkWell(
                  onTap: () => widget.onTapAnnouncement(item),
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.campaign_rounded, color: theme.colorScheme.tertiary, size: 26),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      item.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14.5,
                                        color: theme.colorScheme.onTertiaryContainer,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    size: 13,
                                    color: theme.colorScheme.onTertiaryContainer.withValues(alpha: 0.6),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item.message,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  color: theme.colorScheme.onTertiaryContainer.withValues(alpha: 0.85),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          if (items.length > 1)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  items.length,
                  (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: _currentPage == i ? 14 : 6,
                    height: 5,
                    decoration: BoxDecoration(
                      color: _currentPage == i
                          ? theme.colorScheme.tertiary
                          : theme.colorScheme.tertiary.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Lightweight Timer-driven live clock badge for the Smart Access Pass.
/// Replaces inline `StreamBuilder(stream: Stream.periodic(...))` so rebuilds
/// never allocate or re-subscribe single-subscription streams.
class _LivePassClockBadge extends StatefulWidget {
  final Color borderColor;
  final Color dotColor;
  final Color textColor;
  final double fontSize;
  final bool showDot;

  const _LivePassClockBadge({
    required this.borderColor,
    required this.dotColor,
    required this.textColor,
    required this.fontSize,
    required this.showDot,
  });

  @override
  State<_LivePassClockBadge> createState() => _LivePassClockBadgeState();
}

class _LivePassClockBadgeState extends State<_LivePassClockBadge> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final timeStr = DateFormat('HH:mm:ss').format(DateTime.now());
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: widget.showDot ? 0.35 : 0.3),
        borderRadius: BorderRadius.circular(widget.showDot ? 5 : 4),
        border: Border.all(
          color: widget.borderColor,
          width: widget.showDot ? 0.7 : 0.6,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.showDot) ...[
            Container(
              width: 4.5,
              height: 4.5,
              decoration: BoxDecoration(
                color: widget.dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 3),
          ],
          Text(
            'LIVE $timeStr',
            style: TextStyle(
              color: widget.textColor,
              fontSize: widget.fontSize,
              fontFamily: 'monospace',
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}


import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/core/services/runtime_tenant_resolver.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/features/auth/services/admin_whitelist_service.dart';
import 'package:study_library/features/auth/services/auth_role_service.dart';
import 'package:study_library/services/biometric_service.dart';
import 'package:study_library/services/image_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/core/security/device_security_check.dart';
import 'package:study_library/services/force_update_service.dart';
import 'package:study_library/services/membership_automation_service.dart';
import 'package:study_library/services/remote_config_service.dart';
import 'package:study_library/core/utils/secure_screen_mixin.dart';
import 'package:study_library/features/registration/presentation/providers/registration_provider.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final AnimationController _pulseController;
  late final AnimationController _orbitController;
  late final AnimationController _rippleController;

  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;
  late final Animation<Offset> _textSlide;
  late final Animation<double> _textFade;
  late final Animation<double> _pulseAnimation;

  Timer? _statusTimer;
  Timer? _watchdogTimer;
  bool _hasNavigated = false;
  int _statusIndex = 0;
  static const List<String> _loadingSteps = [
    'Securing your session...',
    'Syncing your study space...',
    'Preparing your desk...',
  ];

  // Cached Brand Identity (Loaded instantly from local storage on Frame 1)
  String _libraryName = 'Study Library';
  String? _logoUrl;
  Color? _accentColor = const Color(0xFFFFB74D);
  String _tagline = 'Smart Study Space & Library Management';
  final bool _hasCustomBranding = true; // set once — load from Firebase on initState

  @override
  void initState() {
    super.initState();

    // ── 1. Choreograph Material 3 Motion Suite ─────────────────────────────
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();

    _rippleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();

    _statusTimer = Timer.periodic(const Duration(milliseconds: 1100), (_) {
      if (mounted) {
        setState(() {
          _statusIndex = (_statusIndex + 1) % _loadingSteps.length;
        });
      }
    });

    // Spring entrance for logo badge (0.7 -> 1.0 with subtle overshoot)
    _logoScale = Tween<double>(begin: 0.72, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.0, 0.75, curve: Curves.easeOutBack),
      ),
    );

    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.0, 0.45, curve: Curves.easeIn),
      ),
    );

    // Staggered upward slide & fade for typography
    _textSlide = Tween<Offset>(
      begin: const Offset(0.0, 0.35),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.3, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    _textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.35, 0.95, curve: Curves.easeIn),
      ),
    );

    // Breathing ambient glow pulse
    _pulseAnimation = Tween<double>(begin: 0.96, end: 1.06).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _entranceController.forward();

    // ── 2. Load Local Brand Identity from Cache (Frame 1 Instant Display) ──
    _loadCachedBranding();

    // ── 3. Start Responsive Auth Check in Parallel + 5s Hard Watchdog ─────
    _watchdogTimer = Timer(const Duration(seconds: 5), () {
      if (!mounted || _hasNavigated) return;
      _hasNavigated = true;
      final prefs = ref.read(sharedPreferencesProvider);
      final cachedRole = prefs.getString('persisted_role');
      final cachedUid = prefs.getString('persisted_uid');
      final cachedLibId = prefs.getString('persisted_library_id') ?? CurrentLibraryNotifier.defaultLibraryId;
      final curUser = FirebaseAuth.instance.currentUser;
      if (curUser != null && cachedUid == curUser.uid && (cachedRole == 'admin' || cachedRole == 'student')) {
        final isAdmin = cachedRole == 'admin';
        ref.read(currentLibraryIdProvider.notifier).set(cachedLibId);
        ref.read(userRoleProvider.notifier).setRole(isAdmin ? AppUserRole.admin : AppUserRole.student);
        context.go(isAdmin ? Routes.adminHome : Routes.studentHome);
      } else {
        context.go(Routes.login);
      }
    });
    _checkAuth();
  }

  void _loadCachedBranding() {
    try {
      final prefs = ref.read(sharedPreferencesProvider);
      final cachedLibId = prefs.getString('cached_branding_lib_id');
      final activeLibId = ref.read(currentLibraryIdProvider) ?? CurrentLibraryNotifier.defaultLibraryId;
      if (cachedLibId != null && cachedLibId.isNotEmpty && cachedLibId != activeLibId) {
        _libraryName = RuntimeTenantResolver.effectiveAppName;
        return;
      }
      final cachedName = prefs.getString('cached_library_name');
      final cachedLogo = prefs.getString('cached_library_logo_url');
      final cachedColor = prefs.getInt('cached_library_accent_color');
      final cachedTagline = prefs.getString('cached_library_tagline');

      _libraryName = (cachedName != null && cachedName.isNotEmpty)
          ? cachedName
          : RuntimeTenantResolver.effectiveAppName;
      if (cachedLogo != null && cachedLogo.isNotEmpty) {
        _logoUrl = cachedLogo;
      }
      if (cachedColor != null && cachedColor != 0) {
        _accentColor = Color(cachedColor);
      }
      if (cachedTagline != null && cachedTagline.isNotEmpty) {
        _tagline = cachedTagline;
      }
    } catch (_) { /* intentionally silent */ }
  }

  Future<void> _checkAuth() async {
    final startTime = DateTime.now();

    // Non-blocking root/jailbreak check (runs in background without delaying startup)
    DeviceSecurityCheck.isDeviceCompromised().then((isCompromised) {
      if (isCompromised && mounted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => AlertDialog(
            title: Text(AppLocalizations.of(context)?.securityWarningTitle ?? 'Security Warning'),
            content: const Text(
              'This device appears to be rooted or jailbroken. '
              'For security of your personal data, some features may be restricted.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('I Understand'),
              ),
            ],
          ),
        );
      }
    }).ignore();

    // Allow direct public receipt verification links on Web without forcing onboarding consent
    if (kIsWeb) {
      final basePath = Uri.base.path;
      if (basePath == '/verify/receipt' || basePath == '/app/verify/receipt') {
        if (!mounted) return;
        final query = Uri.base.hasQuery ? '?${Uri.base.query}' : '';
        context.go('${Routes.verifyReceipt}$query');
        return;
      }
    }

    final prefs = ref.read(sharedPreferencesProvider);
    final termsAccepted = prefs.getBool('terms_accepted') ?? false;
    if (!termsAccepted) {
      if (!mounted) return;
      context.go(Routes.consent);
      return;
    }

    // Check maintenance mode
    if (RemoteConfigService.maintenanceMode) {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => Scaffold(
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.build_circle_rounded, size: 72, color: Colors.orange),
                      const SizedBox(height: 16),
                      const Text('Under Maintenance', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      const Text(
                        'We are making improvements. Please check back in a few minutes.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }
      return;
    }

    // Check for forced app update asynchronously without blocking launch navigation
    ref.read(updateServiceProvider.notifier).checkForUpdate().ignore();

    // Check if returning from a Google Sign-In redirect on Web
    User? user;
    if (kIsWeb) {
      try {
        final redirectResult = await FirebaseAuth.instance.getRedirectResult();
        if (redirectResult.user != null) {
          user = redirectResult.user;
        }
      } catch (e) {
        if (kDebugMode) debugPrint('Redirect result on splash: $e');
      }
    }

    // Wait for Firebase Auth to restore session from local device storage
    user ??= FirebaseAuth.instance.currentUser;
    if (user == null) {
      try {
        user = await FirebaseAuth.instance
            .authStateChanges()
            .first
            .timeout(const Duration(milliseconds: 2500));
      } catch (_) {
        user = FirebaseAuth.instance.currentUser;
      }
    }

    if (user == null) {
      await _ensureMinAnimationDuration(startTime);
      if (mounted) context.go(Routes.login);
      return;
    }

    try {
      // ── Fast Path: Cache-First Instant Boot for Returning Users (< 250ms) ──
      final cachedUid = prefs.getString('persisted_uid');
      final cachedRole = prefs.getString('persisted_role');
      final cachedLibId = prefs.getString('persisted_library_id') ?? CurrentLibraryNotifier.defaultLibraryId;
      if (cachedUid == user.uid && (cachedRole == 'admin' || cachedRole == 'student')) {
        final isAdmin = cachedRole == 'admin';
        ref.read(currentLibraryIdProvider.notifier).set(cachedLibId);
        ref.read(userRoleProvider.notifier).setRole(isAdmin ? AppUserRole.admin : AppUserRole.student);
        if (!isAdmin) {
          loadScreenshotProtectionFromFirestore(cachedLibId).ignore();
        }
        final isLocked = await BiometricService.isLockEnabled(
          authUid: user.uid,
          libraryId: cachedLibId,
          candidateIds: [user.uid],
          isAdmin: isAdmin,
        ).timeout(const Duration(milliseconds: 600), onTimeout: () => false);
        // Background verification & cloud sync (never blocks initial frame/navigation)
        unawaited(_backgroundVerifySession(user: user, cachedRole: cachedRole!, libId: cachedLibId));
        _runDailyAutomation().ignore();
        if (!mounted || _hasNavigated) return;
        _hasNavigated = true;
        _watchdogTimer?.cancel();
        context.go(
          isLocked
              ? Routes.biometricLock
              : (isAdmin ? Routes.adminHome : Routes.studentHome),
        );
        return;
      }

      // ── Step 0: Priority Master Admin / Whitelist check ───────────────
      // If user's email is an authorized admin, always guarantee admin access
      final isWhitelisted = await AdminWhitelistService.isEmailWhitelisted(user.email);
      if (isWhitelisted) {
        final libId = CurrentLibraryNotifier.defaultLibraryId;
        ref.read(currentLibraryIdProvider.notifier).set(libId);
        ref.read(userRoleProvider.notifier).setRole(AppUserRole.admin);
        await persistUserRole(
          uid: user.uid,
          email: user.email ?? '',
          displayName: user.displayName ?? '',
          role: AppUserRole.admin,
          libraryId: libId,
        );
        // Restore cloud security settings (PIN, timeout) in case of fresh install
        await BiometricService.restoreSecuritySettingsFromFirestore(libId);
        final isLocked = await BiometricService.isLockEnabled(isAdmin: true, libraryId: libId);
        await _ensureMinAnimationDuration(startTime);
        if (!mounted) return;
        context.go(isLocked ? Routes.biometricLock : Routes.adminHome);
        return;
      }

      // ── Step 0b: Enrolled Student Precedence & Auto-Healing ─────────────
      // In professional SaaS apps (e.g. Mindbody, ClassPass), enrolled student
      // identity always takes strict precedence over orphan test workspaces.
      final wasStudentHealed = await AuthRoleService.healEnrolledStudentRole(
        ref,
        navigate: false,
      );
      if (wasStudentHealed) {
        final libId = ref.read(currentLibraryIdProvider) ?? CurrentLibraryNotifier.defaultLibraryId;
        final isLocked = await BiometricService.isLockEnabled(
          authUid: user.uid,
          libraryId: libId,
          candidateIds: [user.uid],
          isAdmin: false,
        );
        await _ensureMinAnimationDuration(startTime);
        if (!mounted) return;
        context.go(isLocked ? Routes.biometricLock : Routes.studentHome);
        return;
      }

      // ── Step 1: Try persisted role from local storage / Firestore ─────────
      final persisted = await readPersistedUserRole(user.uid);
      if (!mounted) return;

      if (persisted != null && persisted['role'] != null) {
        final roleStr = persisted['role'] as String;
        final libId = (persisted['libraryId'] ?? CurrentLibraryNotifier.defaultLibraryId) as String;

        if (roleStr == 'admin') {
          // Strictly verify staff membership before granting admin access
          final isStaff = await FirebaseFirestore.instance
              .collection('libraries').doc(libId)
              .collection('staff').doc(user.uid).get()
              .then((d) => d.exists && (d.data()?['isActive'] ?? true) == true, onError: (_) => false);

          if (isStaff || isWhitelisted) {
            ref.read(currentLibraryIdProvider.notifier).set(libId);
            ref.read(userRoleProvider.notifier).setRole(AppUserRole.admin);
            await persistUserRole(
              uid: user.uid,
              email: user.email ?? '',
              displayName: user.displayName ?? '',
              role: AppUserRole.admin,
              libraryId: libId,
            );
            await BiometricService.restoreSecuritySettingsFromFirestore(libId);
            final isLocked = await BiometricService.isLockEnabled(isAdmin: true, libraryId: libId);
            await _ensureMinAnimationDuration(startTime);
            if (!mounted) return;
            context.go(isLocked ? Routes.biometricLock : Routes.adminHome);
            return;
          } else {
            // Not staff or whitelisted — purge illegitimate admin role
            ref.read(userRoleProvider.notifier).clear();
            final p = await SharedPreferences.getInstance();
            await p.remove('cached_current_user_role');
            await p.remove('persisted_role');
            await p.remove('persisted_uid');
          }
        }

        if (roleStr == 'student') {
          // Verify that this user actually has an enrolled student record or active admission request
          final studentDoc = await AuthRoleService.findStudentDocumentForUser(user, libId);
          bool hasActiveRequest = false;
          if (studentDoc == null) {
            try {
              final rawEmail = user.email?.trim() ?? '';
              final email = rawEmail.toLowerCase();
              final rSnap = await FirebaseFirestore.instance
                  .collection('libraries').doc(libId)
                  .collection('requests')
                  .where('studentId', isEqualTo: user.uid)
                  .limit(1).get();
              if (rSnap.docs.isNotEmpty) {
                hasActiveRequest = true;
              } else if (email.isNotEmpty) {
                final rSnapEmail = await FirebaseFirestore.instance
                    .collection('libraries').doc(libId)
                    .collection('requests')
                    .where('email', isEqualTo: email)
                    .limit(1).get();
                hasActiveRequest = rSnapEmail.docs.isNotEmpty;
                if (!hasActiveRequest && rawEmail != email) {
                  final rSnapRawEmail = await FirebaseFirestore.instance
                      .collection('libraries').doc(libId)
                      .collection('requests')
                      .where('email', isEqualTo: rawEmail)
                      .limit(1).get();
                  hasActiveRequest = rSnapRawEmail.docs.isNotEmpty;
                }
              }
            } catch (_) {}
          }

          if (studentDoc != null || hasActiveRequest) {
            ref.read(currentLibraryIdProvider.notifier).set(libId);
            ref.read(userRoleProvider.notifier).setRole(AppUserRole.student);
            await persistUserRole(
              uid: user.uid,
              email: user.email ?? '',
              displayName: user.displayName ?? '',
              role: AppUserRole.student,
              libraryId: libId,
            );
            loadScreenshotProtectionFromFirestore(libId).ignore();
            final isLocked = await BiometricService.isLockEnabled(
              userId: studentDoc?.id,
              authUid: user.uid,
              libraryId: libId,
              candidateIds: [if (studentDoc?.id != null) studentDoc!.id, user.uid],
              isAdmin: false,
            );
            await _ensureMinAnimationDuration(startTime);
            if (!mounted) return;
            context.go(isLocked ? Routes.biometricLock : Routes.studentHome);
            return;
          } else {
            // Stale or ghost role — purge cached role and proceed to full discovery
            ref.read(userRoleProvider.notifier).clear();
            final p = await SharedPreferences.getInstance();
            await p.remove('cached_current_user_role');
            await p.remove('persisted_role');
            await p.remove('persisted_uid');
          }
        }
      }

      // ── Step 2: Full Firestore Check (First launch after install) ─────────

      // 2a. Owner lookup (Strictly restricted to official default library)
      final library =
          await ref.read(libraryRepositoryProvider).getLibraryByOwnerId(user.uid);
      if (!mounted) return;

      if (library != null && library.id == CurrentLibraryNotifier.defaultLibraryId) {
        ref.read(currentLibraryIdProvider.notifier).set(library.id);
        ref.read(userRoleProvider.notifier).setRole(AppUserRole.admin);
        await persistUserRole(
          uid: user.uid,
          email: user.email ?? '',
          displayName: user.displayName ?? '',
          role: AppUserRole.admin,
          libraryId: library.id,
        );
        final isLocked = await BiometricService.isLockEnabled(isAdmin: true, libraryId: library.id);
        await _ensureMinAnimationDuration(startTime);
        if (!mounted) return;
        context.go(isLocked ? Routes.biometricLock : Routes.adminHome);
        return;
      }

      // 2b. Staff lookup
      if (user.email != null && user.email!.isNotEmpty) {
        final staffDocs = await FirebaseFirestore.instance
            .collectionGroup('staff')
            .where('email', isEqualTo: user.email!.toLowerCase())
            .limit(1)
            .get();
        if (!mounted) return;

        if (staffDocs.docs.isNotEmpty) {
          final staffDoc = staffDocs.docs.first;
          final libId = staffDoc.reference.parent.parent?.id;
          if (libId != null) {
            ref.read(currentLibraryIdProvider.notifier).set(libId);
            ref.read(userRoleProvider.notifier).setRole(AppUserRole.admin);
            await persistUserRole(
              uid: user.uid,
              email: user.email ?? '',
              displayName: user.displayName ?? '',
              role: AppUserRole.admin,
              libraryId: libId,
            );
            if ((staffDoc.data()['userId'] ?? '').toString().isEmpty) {
              await staffDoc.reference.update({'userId': user.uid});
            }
            await _ensureMinAnimationDuration(startTime);
            if (!mounted) return;
            context.go(Routes.adminHome);
            return;
          }
        }
      }

      // 2c. Enrolled student lookup (UID, Email, Phone variants)
      final defaultLibId = CurrentLibraryNotifier.defaultLibraryId;
      final studentDoc = await AuthRoleService.findStudentDocumentForUser(user, defaultLibId);
      if (studentDoc != null) {
        final libId = studentDoc.reference.parent.parent?.id ?? defaultLibId;
        ref.read(currentLibraryIdProvider.notifier).set(libId);
        ref.read(userRoleProvider.notifier).setRole(AppUserRole.student);
        await persistUserRole(
          uid: user.uid,
          email: user.email ?? '',
          displayName: user.displayName ?? '',
          role: AppUserRole.student,
          libraryId: libId,
        );
        loadScreenshotProtectionFromFirestore(libId).ignore();
        final isLocked = await BiometricService.isLockEnabled(
          userId: studentDoc.id,
          authUid: user.uid,
          libraryId: libId,
          candidateIds: [studentDoc.id, user.uid],
          isAdmin: false,
        );
        await _ensureMinAnimationDuration(startTime);
        if (!mounted) return;
        context.go(isLocked ? Routes.biometricLock : Routes.studentHome);
        return;
      }

      // 2d. Check Admission Requests in default library (pending, approved, payment pending)
      final rawEmail = user.email?.trim() ?? '';
      final normalizedEmail = rawEmail.toLowerCase();
      QuerySnapshot? reqByUid;
      try {
        reqByUid = await FirebaseFirestore.instance
            .collection('libraries').doc(defaultLibId)
            .collection('requests').where('studentId', isEqualTo: user.uid)
            .limit(1).get();
      } catch (_) {}

      QuerySnapshot? reqByEmail;
      if ((reqByUid == null || reqByUid.docs.isEmpty) && normalizedEmail.isNotEmpty) {
        try {
          reqByEmail = await FirebaseFirestore.instance
              .collection('libraries').doc(defaultLibId)
              .collection('requests').where('email', isEqualTo: normalizedEmail)
              .limit(1).get();
        } catch (_) {}
      }

      QuerySnapshot? reqByRawEmail;
      if ((reqByUid == null || reqByUid.docs.isEmpty) &&
          (reqByEmail == null || reqByEmail.docs.isEmpty) &&
          rawEmail.isNotEmpty &&
          rawEmail != normalizedEmail) {
        try {
          reqByRawEmail = await FirebaseFirestore.instance
              .collection('libraries').doc(defaultLibId)
              .collection('requests').where('email', isEqualTo: rawEmail)
              .limit(1).get();
        } catch (_) {}
      }

      final matchedReq = (reqByUid?.docs.isNotEmpty == true)
          ? reqByUid!.docs.first
          : ((reqByEmail?.docs.isNotEmpty == true)
              ? reqByEmail!.docs.first
              : (reqByRawEmail?.docs.isNotEmpty == true ? reqByRawEmail!.docs.first : null));

      if (matchedReq != null) {
        ref.read(currentLibraryIdProvider.notifier).set(defaultLibId);
        ref.read(userRoleProvider.notifier).setRole(AppUserRole.student);
        await persistUserRole(
          uid: user.uid,
          email: user.email ?? '',
          displayName: user.displayName ?? '',
          role: AppUserRole.student,
          libraryId: defaultLibId,
        );
        final isLocked = await BiometricService.isLockEnabled(
          authUid: user.uid,
          libraryId: defaultLibId,
          candidateIds: [user.uid],
          isAdmin: false,
        );
        await _ensureMinAnimationDuration(startTime);
        if (!mounted) return;
        context.go(isLocked ? Routes.biometricLock : Routes.studentHome);
        return;
      }

      // 2e. If returning from a Google Sign-In redirect during an active admission wizard draft,
      // return directly to /student/register with the draft intact rather than bouncing to Login.
      if (await RegistrationDraftStorage.hasPendingRedirectDraft()) {
        await _ensureMinAnimationDuration(startTime);
        if (!mounted) return;
        context.go(Routes.studentRegister);
        return;
      }

      // 2f. No existing profile or admission request found.
      // Route to login where LoginScreen provides the interactive
      // "Account Not Found / Apply for Admission" option without abruptly exiting the app.
      ref.read(userRoleProvider.notifier).clear();
      final p = await SharedPreferences.getInstance();
      await p.remove('cached_current_user_role');
      await p.remove('persisted_role');
      await p.remove('persisted_uid');
      await _ensureMinAnimationDuration(startTime);
      if (!mounted) return;
      context.go(Routes.login);
    } catch (e) {
      await _ensureMinAnimationDuration(startTime);
      if (mounted) context.go(Routes.login);
    }
  }

  Future<void> _runDailyAutomation() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final lastRun = prefs.getString('lastAutomationRun');
      final today = DateTime.now().toIso8601String().substring(0, 10); // YYYY-MM-DD
      if (lastRun != today) {
        final libId = ref.read(currentLibraryIdProvider);
        if (libId != null && libId.isNotEmpty) {
          await MembershipAutomationService.runDailyMaintenance(libId);
          await prefs.setString('lastAutomationRun', today);
        }
      }
    } catch (_) { /* intentionally silent */ }
  }

  /// Silently verifies cached role & syncs security settings after instant navigation.
  Future<void> _backgroundVerifySession({
    required User user,
    required String cachedRole,
    required String libId,
  }) async {
    try {
      if (cachedRole == 'admin') {
        await BiometricService.restoreSecuritySettingsFromFirestore(libId);
      } else {
        await AuthRoleService.healEnrolledStudentRole(ref, navigate: false);
      }
    } catch (_) {}
  }

  /// Schedules background daily automation without blocking navigation, and ensures
  /// snappy splash transition (100ms on web, 200ms on native).
  Future<void> _ensureMinAnimationDuration(DateTime startTime) async {
    _runDailyAutomation().ignore();
    const minDurationMs = kIsWeb ? 100 : 200;
    final elapsedMs = DateTime.now().difference(startTime).inMilliseconds;
    if (elapsedMs < minDurationMs) {
      await Future.delayed(Duration(milliseconds: minDurationMs - elapsedMs));
    }
  }

  @override
  void dispose() {
    _watchdogTimer?.cancel();
    _statusTimer?.cancel();
    _entranceController.dispose();
    _pulseController.dispose();
    _orbitController.dispose();
    _rippleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = _accentColor ?? theme.colorScheme.primary;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: Stack(
        children: [
          // Subtle Ambient Radial Gradient Background
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, -0.15),
                  radius: 1.1,
                  colors: [
                    primaryColor.withValues(alpha: 0.10),
                    theme.colorScheme.surface,
                  ],
                ),
              ),
            ),
          ),

          // Central Choreographed Brand Hero
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 1. Logo Badge with Spring Entrance, Soft Ripple & Orbital Gradient Halo
                  ScaleTransition(
                    scale: _logoScale,
                    child: FadeTransition(
                      opacity: _logoFade,
                      child: SizedBox(
                        width: 156,
                        height: 156,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Soft Expanding Ripple Rings
                            AnimatedBuilder(
                              animation: _rippleController,
                              builder: (context, _) {
                                final t = _rippleController.value;
                                final t2 = (t + 0.5) % 1.0;
                                return Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    _buildRippleRing(t, primaryColor),
                                    _buildRippleRing(t2, primaryColor),
                                  ],
                                );
                              },
                            ),
                            // Dual Counter-Rotating Orbital Gradient Arcs
                            AnimatedBuilder(
                              animation: _orbitController,
                              builder: (context, _) {
                                return CustomPaint(
                                  size: const Size(134, 134),
                                  painter: _OrbitalHaloPainter(
                                    progress: _orbitController.value,
                                    color: primaryColor,
                                  ),
                                );
                              },
                            ),
                            // Breathing Logo Container
                            AnimatedBuilder(
                              animation: _pulseAnimation,
                              builder: (context, child) {
                                return Transform.scale(
                                  scale: 0.96 + (0.04 * (_pulseAnimation.value - 0.96) / 0.10),
                                  child: Container(
                                    width: 104,
                                    height: 104,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: primaryColor.withValues(
                                            alpha: 0.22 * _pulseAnimation.value,
                                          ),
                                          blurRadius: 28 * _pulseAnimation.value,
                                          spreadRadius: 4 * _pulseAnimation.value,
                                        ),
                                      ],
                                    ),
                                    child: child,
                                  ),
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: primaryColor.withValues(alpha: 0.28),
                                    width: 3,
                                  ),
                                ),
                                child: ClipOval(
                                  child: _logoUrl != null && _logoUrl!.isNotEmpty
                                      ? ImageService.buildImageWidget(
                                          _logoUrl!,
                                          fit: BoxFit.cover,
                                          width: 104,
                                          height: 104,
                                        )
                                      : Container(
                                          color: primaryColor.withValues(alpha: 0.08),
                                          child: Center(
                                            child: Icon(
                                              Icons.local_library_rounded,
                                              size: 52,
                                              color: primaryColor,
                                            ),
                                          ),
                                        ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // 2. Staggered Organization Name & Welcome Tagline
                  SlideTransition(
                    position: _textSlide,
                    child: FadeTransition(
                      opacity: _textFade,
                      child: Column(
                        children: [
                          Text(
                            _libraryName,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.3,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _tagline,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.outline,
                              letterSpacing: 0.2,
                            ),
                          ),
                          if (_hasCustomBranding) ...[
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: primaryColor.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'OFFICIAL STUDY PORTAL',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: primaryColor,
                                  letterSpacing: 1.0,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 3. Bottom Smart Step Bar (Sliding Gradient Shimmer + Dynamic Micro-Status)
          Positioned(
            left: 24,
            right: 24,
            bottom: 44,
            child: FadeTransition(
              opacity: _textFade,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Text(
                      _loadingSteps[_statusIndex],
                      key: ValueKey(_statusIndex),
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: primaryColor.withValues(alpha: 0.9),
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: SizedBox(
                      width: 180,
                      height: 5,
                      child: AnimatedBuilder(
                        animation: _orbitController,
                        builder: (context, _) {
                          final slide = (_orbitController.value * 2.0) - 0.5; // -0.5 -> 1.5
                          return Stack(
                            children: [
                              Container(
                                color: primaryColor.withValues(alpha: 0.16),
                              ),
                              FractionallySizedBox(
                                widthFactor: 0.45,
                                alignment: Alignment(
                                  (slide * 2.0 - 1.0).clamp(-1.8, 1.8),
                                  0,
                                ),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(99),
                                    gradient: LinearGradient(
                                      colors: [
                                        primaryColor.withValues(alpha: 0.2),
                                        primaryColor,
                                        primaryColor.withValues(alpha: 0.2),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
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

  Widget _buildRippleRing(double t, Color color) {
    final size = 104.0 + (50.0 * t);
    final opacity = (1.0 - t).clamp(0.0, 1.0) * 0.28;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: color.withValues(alpha: opacity),
          width: 1.8,
        ),
      ),
    );
  }
}

class _OrbitalHaloPainter extends CustomPainter {
  final double progress;
  final Color color;

  const _OrbitalHaloPainter({
    required this.progress,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = (size.width / 2) - 3;
    final innerRadius = outerRadius - 7;
    final angle = progress * 2 * math.pi;

    // Outer primary orbital arc
    final outerPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        startAngle: 0,
        endAngle: 2 * math.pi,
        transform: GradientRotation(angle),
        colors: [
          color.withValues(alpha: 0.0),
          color.withValues(alpha: 0.85),
          color.withValues(alpha: 0.15),
          color.withValues(alpha: 0.0),
        ],
        stops: const [0.0, 0.35, 0.7, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: outerRadius));

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: outerRadius),
      angle,
      math.pi * 1.15,
      false,
      outerPaint,
    );

    // Inner counter-rotating orbital arc
    final innerPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..color = color.withValues(alpha: 0.45);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: innerRadius),
      -angle * 1.3,
      math.pi * 0.75,
      false,
      innerPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _OrbitalHaloPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}
